---
title: "Frank Media Generation: Fiz um mini-Nano Banana self-hosted"
date: '2026-12-09T18:00:00-03:00'
slug: frank-media-generation-fiz-um-mini-nano-banana-self-hosted
translationKey: frank-media-generation-fiz-um-mini-nano-banana-self-hosted
description: "Criei o Frank Media Generation em Rust e Topcoat para usar o ComfyUI como um mini-Nano Banana no Strix Halo: comparei o MiniMax H3 33B contra o Google (32,5s em 2K quente, zero custo de API)."
tags:
- frank
- midia-generativa
- rust
- homelab
draft: false
---

Fazia um bom tempo que eu não lançava um novo projeto da família **"Frank"**, aquele selo que coloco nos meus experimentos pessoais, feitos sob medida para resolver uma dor minha e rodando 100% *self-hosted* na minha rede (desde o [FrankMD](/2026/02/01/vibe-code-fiz-um-editor-de-markdown-do-zero-com-claude-code-frankmd-part-1/) lá em fevereiro até o [Frank GO](/2026/07/06/frank-go-brincando-de-go-com-ia/) em julho).

Quem acompanha o ecossistema de IA generativa local provavelmente conhece o youtuber [**Aitrepreneur**](https://www.youtube.com/@Aitrepreneur). Eu sou fã do canal dele há bastante tempo e assino inclusive o [Patreon dele](https://www.patreon.com/c/aitrepreneur/home): toda semana ele testa os lançamentos abertos de imagem, vídeo e áudio, descobre exatamente quais revisões de dependências funcionam juntas e monta instaladores de um clique junto com os melhores pacotes de *custom nodes* e workflows para o **ComfyUI**.

Inspirado por esse trabalho, eu já mantinha um repositório aberto chamado [**aitrepreneur-docker**](https://github.com/akitaonrails/aitrepreneur-docker) para traduzir as receitas dele em containers Docker reprodutíveis e isolados no Linux com ROCm (sem incluir os arquivos pagos do Patreon dele, claro; se você quiser os JSONs originais da interface visual, assine lá para apoiar o cara).

## ComfyUI para designers vs a simplicidade do Nano Banana 3

Se você trabalha profissionalmente com design gráfico, ilustração ou direção de arte, eu acho obrigatório aprender os detalhes do **ComfyUI** a fundo. Ter acesso direto a cada sampler, máscara, LoRA e passe de controle é o que permite extrair o máximo absoluto dos modelos abertos.

Para o meu perfil, porém, como programador que passa longe de ser designer profissional, abrir um grafo espaguete de 600 nós cheio de cabos cruzados e grupos de *bypass* só para gerar uma imagem esporádica dá canseira. Na grande maioria das vezes eu quero apenas uma caixa limpa de texto para digitar um prompt, colar uma referência e iterar rápido.

Entre as ferramentas comerciais, o meu gerador favorito disparado é o **Nano Banana**, do Google, que acabou de lançar o [**Nano Banana 3**](https://blog.google/innovation-and-ai/models-and-research/gemini-models/nano-banana-3/) hoje mesmo. Essa versão nova consolidou exatamente o fluxo conversacional que eu gosto: você edita a cena passo a passo em vários turnos mantendo a consistência dos personagens, isola qualquer objeto com um toque ou prompt sem estragar o resto da composição, fatia uma imagem chapada em camadas separadas (fundo, objetos e texto reconstruindo o que estava escondido atrás), exporta PNG com fundo transparente nativo, faz *upscale* até 8K e ainda gera SVG com texto editável pela API.

Eu queria uma interface limpa e conversacional naquela linha rodando dentro de casa. Assim nasceu o [**frank-media-generation**](https://github.com/akitaonrails/frank-media-generation) (*Frank Media Studio*): deixar os containers ComfyUI do `aitrepreneur-docker` escondidos no fundo apenas como *endpoints* headless de API, colocar uma web UI enxuta em **Rust + [Topcoat](https://github.com/tokio-rs/topcoat)** na frente e instalar tudo no meu [home server com AMD Strix Halo](/2026/03/31/review-minisforum-ms-s1-max-amd-ai-max-395/) rodando [openSUSE MicroOS](/2026/03/31/migrando-meu-home-server-com-claude-code/).

![Tela inicial do Frank Media Studio mostrando a barra lateral de sessões, sugestões de modos 2K, Turbo, Multi-Referência e Vídeo+Áudio, e a caixa única de prompt](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/01-studio-welcome.png)

## Como o Frank Media Studio funciona por dentro

A ideia central da arquitetura foi separar completamente a experiência de uso da complexidade pesada de Python, PyTorch e ROCm dos motores de difusão. O servidor web em si compila num binário Rust único de **~18 MB** (mais ~108 KB de CSS/JS estáticos com hash), consome **menos de 30 MB de RAM** em repouso, guarda sessões e histórico num banco **SQLite** embutido (`rusqlite`) e dispensa Node.js ou WASM no navegador.

![Diagrama de arquitetura do Frank Media Studio no Strix Halo mostrando o servidor Rust + Topcoat orquestrando os três containers ROCm headless do ComfyUI e o armazenamento no NAS](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/frank-media-arch-pt.png)

Para entregar a sensação fluida de chat sem montar uma SPA pesada em JavaScript, usei o recurso `live!` do [**Topcoat `0.12.1`**](https://github.com/tokio-rs/topcoat) (o framework web SSR criado pelo time do Tokio). Cada pedido entra numa fila inteligente no Tokio com **afinidade de stack quente** (priorizando pedidos que usam o container de ~50 GB já carregado na VRAM para evitar trocas caras) e transmite tudo em tempo real por um único WebSocket por aba: telemetria limpa de `curl` no primeiro download, carregamento da VRAM unificada, **miniaturas `taeh3` / `latent2rgb` da imagem se formando passo a passo** e botão **Cancel** instantâneo (`POST /interrupt`) caso você queira abortar uma composição ruim já no terceiro passo.

![Miniatura ao vivo do sampler passo a passo via WebSocket no Frank Media Studio com botão Cancel instantâneo e barra inferior com Polish e quatro modos simples](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/05-live-preview-and-cancel.png)

### Zero-Node AI Director e iteração com até 16 referências

Em vez de obrigar o usuário a escolher arquivos JSON de workflow ou decorar múltiplos de pixels, o módulo `director.rs` roteia cada mensagem automaticamente entre **7 pipelines headless validados no ROCm 7.2 / PyTorch 2.9**:

* **MiniMax H3 Image 33B (`comfyui-minimax-image` na `:8189`):** o modo padrão para fotorrealismo e alta definição em 2K nativo (`2048x1152`, `1536x1536` ou `1152x2048`), combinando o DiT de 33B com o encoder `Qwen3-VL-32B` em INT8 em 10 passos LCM. Quando você arrasta, faz upload ou cola com `Ctrl+V` de **1 a 16 imagens de referência**, ele monta dinamicamente os nós `LoadImage` e converte atalhos humanos (`@1`, `@2`, `image 2`) nas tags `<Picture 1>..<Picture 16>` exigidas pelo modelo.
* **Continuação natural na conversa:** gerou uma cena e quer mexer nela? Basta clicar em **Edit / Iterate** ou simplesmente digitar *"agora adicione uma aurora boreal verde e violeta no céu"* na mesma sessão; o diretor detecta a intenção iterativa, anexa a última imagem gerada como `<Picture 1>` e preserva a proporção automaticamente.
* **MOSS Image Ultra 5B (`comfyui-moss-image` na `:8188`):** modo **Fast Turbo** em 8 passos com LoRA DMD2 (~18,5 GB de VRAM usando atenção INT8 nativa via `comfy-kitchen` no ROCm), ótimo para rascunhos rápidos e ilustrações estilizadas, além de um pipeline dedicado de controle estrutural de profundidade com **DepthAnythingV2**.

![Edição iterativa no Frank Media Studio vinculando a imagem anterior como Picture 1 na bandeja do compositor para adicionar aurora boreal mantendo a cena](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/03-reference-iteration.png)

Além de imagens estáticas, qualquer foto gerada traz o botão **Animate** (ou você pode escolher o modo **Video**). O servidor aciona o `comfyui-minimax` (`:8190`) com **MiniMax H3 Video+Audio** em 8 passos Turbo V4 num perfil padrão balanceado em **`540p` (`960x544`)** ajustado para o Strix Halo (**~3,2x mais rápido** na atenção 3D espaço-temporal; basta escrever `"720p"` ou `"hd video"` para subir a `1344x768`), devolvendo um MP4 H.264 a 24 fps com áudio sincronizado, botão **Extend +5s** que captura o último frame automaticamente para continuar a cena e suporte a transições **Start Frame para End Frame** ao anexar dois quadros.

![Player de vídeo MP4 24fps com áudio sincronizado gerado a partir da imagem anterior, painel expansível do AI Director e pílula de VRAM UMA no topo com botão Free GPU](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/04-video-and-pipeline-details.png)

### Rascunho rápido com Upgrade to HD, Polish, Mark area e Galeria

Para deixar o fluxo realmente próximo do que eu gosto no Nano Banana sem expor nenhum nó de ComfyUI, adicionei quatro ferramentas diretas de estúdio na interface:

* **`Fast Draft` com `Upgrade to HD` e `Polish` (+ `Undo`):** na barra de prompt, o botão **Polish** expande ideias curtas com descritores fotográficos (ou usa um LLM local via `llama-swap` quando a GPU está livre) mantendo o botão **Undo** ao lado para voltar ao texto original em um clique. Você pode testar composições rápido no modo **Fast Draft** (`MOSS` em 8 passos) e promover apenas as melhores para 2K no `MiniMax H3` clicando em **Upgrade to HD**.

![Fluxo Fast Draft no Frank Media Studio mostrando o botão Upgrade to HD abaixo do rascunho aprovado e os botões Polish e Undo na caixa de prompt](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/06-fast-draft-upgrade-and-polish.png)

* **Pincel `Mark area` sem máscaras alfa manuais:** quer alterar só uma placa, camisa ou cúpula específica numa foto cheia de detalhes? Clique em **Mark area** no chip `<Picture 1>` e pinte por cima da região desejada; o Frank Media envia nos bastidores tanto a foto limpa original quanto o guia visual destacado para o `Qwen3-VL-32B`, mantendo um único chip limpo na bandeja.

![Modal Highlight Area to Change do Frank Media Studio permitindo pintar rapidamente sobre o objeto que deve ser alterado sem criar máscaras alfa manuais](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/07-highlight-region-marker.png)

* **Galeria unificada e Favoritos (`★`):** o seletor no topo da barra lateral alterna entre **Studio** e **Gallery**, onde você marca criações favoritas com estrela, filtra por `All / Favorites / Images / Videos`, busca por texto de prompt em todas as sessões antigas e reabre a conversa original em um clique.

![Galeria de mídia cruzando todas as sessões do Frank Media Studio com filtro de favoritos, busca por prompt e player integrado de vídeo e imagem](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/08-media-gallery-and-favorites.png)

### Gerenciamento `media-swap` para a memória unificada do Strix Halo

O **AMD Ryzen AI Max+ 395** (*Strix Halo* / `gfx1151`) casou feito uma luva com esse projeto porque stacks gigantes como a `minimax-image` (que passa fácil dos 50 GB somando o modelo de difusão e o `Qwen3-VL-32B`, mesmo já enxugando os 8,8 GB do `Qwen3.5-9B` opcional nos templates de API) cabem inteiras dentro da VRAM unificada sem gargalo de PCIe, desde que **apenas um container pesado ocupe a GPU por vez**.

> Num home server com memória unificada compartilhando quase 50 serviços, subir três containers gigantes de ComfyUI ao mesmo tempo é receita certa para estourar a máquina; o segredo é ligar sob demanda e devolver a VRAM assim que terminar.

O orquestrador `media-swap` (`orchestrator.rs` + `docker_ctl.rs`) automatiza esse ciclo inteiro:

* **Troca limpa e integração com `llama-swap`:** ao mudar de imagem para vídeo (ou se você configurar `LLAMA_SWAP_URL` apontando para o seu [**llama-swap**](https://github.com/mostlygeek/llama-swap) de LLMs locais), o Frank Media manda `POST /free` e `/unload` antes de parar o container antigo e subir o novo.
* **Socket do Docker travado por tipo e otimizado para NFS:** no `docker_ctl.rs`, todas as chamadas ao socket Unix aceitam exclusivamente o `enum StackKind`, tornando impossível tocar em qualquer container fora dos três permitidos (`comfyui-moss-image`, `comfyui-minimax-image` e `comfyui-minimax`), além de recriá-los sozinho após um `docker system prune` já injetando `--disable-mmap --preview-method auto` para evitar engasgos de cache `mmap` via NFS dentro do limite cgroup de 32 GB.
* **Telemetria real, timeout inteligente e desligamento por inatividade:** a barra superior lê o uso real da VRAM direto de `/sys/class/drm`, reseta o watchdog de `GENERATION_TIMEOUT_SECS` (`3600s`) sempre que os passos do sampler ou o uso da GPU AMD avançam, mantém o stack aquecido por `IDLE_TTL_SECS` (30 minutos por padrão) e oferece o botão **Free GPU** para zerar o consumo na hora.

## Colocando à prova: MiniMax H3 self-hosted vs Google Nano Banana

Depois de subir o stack real no meu Strix Halo com 64 GB alocados para VRAM unificada, fiz alguns testes práticos comparando o **MiniMax H3 Image 33B** rodando localmente dentro do Frank Media Studio contra o **Nano Banana** comercial do Google usando exatamente os mesmos prompts em inglês.

![Screenshot real do Frank Media Studio rodando no Strix Halo de 64 GB UMA editando uma selfie minha para trocar a camiseta por uma jaqueta preta e liberando a VRAM ao final](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/05-minimax-real-edit-ui.png)

No primeiro teste, subi uma selfie minha como `<Picture 1>` e pedi para manter a pose idêntica trocando apenas a camiseta estampada por uma jaqueta preta mais arrumada (*"keep the person in the photo exactly in the same pose, but change his t-shirt for a nicer black jacket"*). Os dois modelos preservaram rosto, armação e reflexo dos óculos, cachos grisalhos, sofá de couro e plantas ao fundo com fidelidade bem alta: o MiniMax H3 vestiu um blazer preto estruturado sobre camiseta preta, enquanto o Nano Banana escolheu uma jaqueta bomber com zíper sobre camisa polo escura e reteve um pouco mais da microtextura original da pele capturada pelo celular.

![Comparação lado a lado da edição da selfie original entre o MiniMax H3 Image 33B rodando no Strix Halo e o Nano Banana comercial do Google](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/compare-selfie-edit-pt.png)

No segundo teste, fui para geração pura de texto para imagem em 16:9 pedindo uma barraca de lámen cyberpunk sob chuva num beco estreito de Tóquio à meia-noite, com um letreiro em neon escrito `'FRANK STUDIO'` (*"A cozy rain-soaked cyberpunk ramen stall in a narrow Tokyo alley at midnight, warm glowing paper lanterns reflecting on wet cobblestones, steam rising from a ceramic bowl on a wooden counter, a neon sign above reading 'FRANK STUDIO', cinematic 35mm photography, shallow depth of field"*). Ambos acertaram a grafia exata de `FRANK STUDIO` de primeira: o MiniMax H3 montou um enquadramento simétrico e atmosférico em `2048x1152` com fileiras de lanternas dos dois lados, já o Nano Banana preencheu o cenário com bem mais elementos de rua (toldo gasto, porta-hashis, potes de tempero, cabos elétricos cruzando o alto e um pedestre de guarda-chuva lá no fundo).

![Comparação lado a lado do prompt da barraca de lámen em Tóquio com letreiro neon FRANK STUDIO entre o MiniMax H3 Image 33B em 2K e o Nano Banana](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/compare-prompt1-ramen-pt.png)

No terceiro teste, pedi uma ilustração estilo anime de um engenheiro de software brasileiro de óculos e cabelo cacheado grisalho cercado por monitores CRT antigos e um mini-PC preto brilhando em âmbar (*"Detailed anime-style illustration of a Brazilian software engineer with glasses and curly salt-and-pepper hair sitting at a dark desk surrounded by retro CRT monitors and a compact black mini-PC glowing amber, holding a steaming mug of coffee, warm studio lighting, clean cel-shaded linework"*). Aqui a diferença de repertório visual apareceu com clareza: o MiniMax H3 acertou o traço *cel-shaded*, o personagem, a caneca fumegante e o mini-PC âmbar, porém deixou todas as telas CRT brancas vazias e desenhou dois cabos soltos saindo para lugar nenhum. O Nano Banana desenhou janelas de código e terminal dentro de cada CRT, colocou consoles retrô na estante, *trackball* na mesa, prédios iluminados pela janela e até encaixou um cartãozinho com a bandeira do Brasil no canto.

![Comparação lado a lado da ilustração anime do engenheiro cercado por monitores CRT entre o MiniMax H3 Image 33B em 32,48s quente e o Nano Banana](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/compare-prompt2-anime-pt.png)

### Expectativa realista de velocidade no Strix Halo

Vale alinhar bem as expectativas de performance: sim, os 64 GB de VRAM unificada do Strix Halo permitem rodar localmente um pipeline pesado de **~47 GB** (`25,9 GB` do `Qwen3-VL-32B` + `20,0 GB` do `MiniMax H3 33B` + `1,1 GB` do VAE, todos com `full load: True`) que estouraria uma GPU doméstica de 24 GB ou 32 GB sem *offload* agressivo, mas uma APU integrada (`gfx1151`) continua bem distante da velocidade bruta das TPUs do Google na nuvem ou de uma RTX 5090 dedicada.

Repare que no meu screenshot real ali em cima aparece o badge **`3011.8s`** (~50 minutos): aquilo aconteceu porque era o primeiríssimo prompt daquele container, incluindo o download automático de mais de 50 GB de pesos `.safetensors` do HuggingFace para o meu NAS antes de iniciar a inferência. Descontando downloads únicos e filas, os tempos reais medidos direto nos logs do ComfyUI no Strix Halo ficaram assim:

| Cenário no Strix Halo (`gfx1151`, 64 GB UMA) | Tempo total | Tempo puro de GPU (sampler) | O que domina a espera |
| --- | --- | --- | --- |
| **1º uso inédito de uma stack** | ~50 min (`3011,8s`) | ~64s | Download automático de ~50+ GB do HuggingFace + leitura via rede |
| **Container frio lendo pesos do NAS (NFS 1 GbE)** | **24m13s a 25m04s** | 30,5s a 63,9s | `mmap()` do Python `safetensors` paginando ~47 GB pela rede (`fast_disk=False`) |
| **Imagem 2K `2048x1152` com container quente na RAM** | **32,48s** | 29,2s (`2,92s/passo`, 10 passos) | Apenas os 10 passos LCM via AOTriton + decodificação do VAE |
| **Edição com foto `<Picture 1>` (`1024x1600`, quente)** | **~75s a 90s** | 63,9s (`6,39s/passo`, 10 passos) | Codificação visual da referência no `Qwen3-VL-32B` + 10 passos LCM |
| **Vídeo + Áudio HD (`768x1344`, 124 frames / 5,2s, 8 passos)** | **~23 a 25 min** (quente) | ~23m20s (`~175s/passo`) | Atenção 3D em 720p (o novo padrão balanceado `540p` reduz esse custo em **~3,2x**) |

Esses números medidos nos primeiros testes guiaram diretamente várias otimizações que já entraram no repositório. Ao descobrir que o `mmap()` padrão do `safetensors` levava ~23 minutos paginando 47 GB via NFS (e fazia vídeos HD frios esbarrarem no antigo timeout estático de `1800s`), adicionei `--disable-mmap` na recriação dos containers, subi `IDLE_TTL_SECS` para 30 minutos com fila por afinidade de stack quente, troquei o corte fixo pelo watchdog de atividade `GENERATION_TIMEOUT_SECS=3600` e adotei `540p` como padrão para vídeo rápido (deixando os ~114 GB num NVMe interno do Strix Halo, até o boot frio cai para poucos segundos).

> Para trabalho comercial em volume ou cenas cheias de microdetalhes, o Nano Banana 3 na nuvem entrega em 5 a 10 segundos um repertório difícil de bater; para uso pessoal esporádico, gerar e editar fotos 2K em meio minuto a um minuto no container quente, com privacidade total na LAN e custo zero por imagem, resolve o meu problema com folga.

## Como testar ou instalar rapidamente

Existem três jeitos de rodar o projeto (todos os detalhes de variáveis, grupos `video`/`render` e notas de SELinux para openSUSE MicroOS e Fedora estão no [README do GitHub](https://github.com/akitaonrails/frank-media-generation)):

**1. Testar a interface em qualquer máquina sem GPU (`Mock Mode`):** se você quiser apenas explorar a UI ou contribuir com código num notebook comum (com Rust `1.99+` e `ffmpeg` opcional), o modo simulado gera imagens e vídeos procedurais com streaming real de etapas:

```bash
cargo install topcoat-cli --version 0.12.1 --locked
git clone https://github.com/akitaonrails/frank-media-generation.git
cd frank-media-generation
topcoat asset bundle --release --bin frank-media-generation
BACKEND_MODE=mock HOST=127.0.0.1 PORT=3110 ./target/release/frank-media-generation
```

**2. Deploy completo no Strix Halo / ROCm com Docker Compose:** primeiro prepare as três imagens base no host GPU usando o repositório companheiro [`aitrepreneur-docker`](https://github.com/akitaonrails/aitrepreneur-docker) e deixe os containers parados (os ~114 GB de pesos `.safetensors` ficam numa pasta compartilhada no disco ou NAS e são baixados automaticamente no primeiro prompt de cada stack):

```bash
# 1. Construa as imagens ROCm dos 3 backends ComfyUI (deixe-os parados)
git clone https://github.com/akitaonrails/aitrepreneur-docker.git /var/opt/docker/ai/comfyui
cd /var/opt/docker/ai/comfyui && cp .env.example .env
# Ajuste HOST_BIND, VIDEO_GID, RENDER_GID e pastas do NAS no .env
./comfy build && ./comfy gpu-check

# 2. Suba o Frank Media Studio apontando para os mesmos diretórios no .env
git clone https://github.com/akitaonrails/frank-media-generation.git
cd frank-media-generation && cp .env.example .env
# Edite HOST_BIND, COMFY_*_URL e COMFYUI_*_HOST_DIR no .env
docker compose up -d --build
```

**3. Binário nativo contra servidores ComfyUI que você já tenha:** se você já roda ComfyUI em outra máquina (inclusive com GPU NVIDIA), basta passar `DOCKER_MANAGE_CONTAINERS=false` e apontar `COMFY_MOSS_URL`, `COMFY_MINIMAX_IMAGE_URL` e `COMFY_MINIMAX_VIDEO_URL` para os seus endpoints existentes.

## Alpha bem inicial: feedbacks e PRs são bem-vindos

Vale deixar o aviso claro de expectativa: o **Frank Media Generation** está num estágio **alpha super inicial (`v0.1.0`)**. Construí essa primeira versão para resolver exatamente o meu uso caseiro no Strix Halo, tirando a fricção do ComfyUI da frente quando preciso criar ou editar uma imagem em 2K ou animar um clipe curto pela rede local.

Tanto o [**frank-media-generation**](https://github.com/akitaonrails/frank-media-generation) quanto o [**aitrepreneur-docker**](https://github.com/akitaonrails/aitrepreneur-docker) estão abertos no GitHub sob licença **MIT**. Se você tem um servidor com Strix Halo / ROCm, ou quiser experimentar adaptando outros workflows de ComfyUI por trás da mesma interface conversacional, fique à vontade para testar, abrir *issues* com feedback e mandar *pull requests*!
