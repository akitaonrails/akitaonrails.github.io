---
title: "Muse Glimmer 1.5: o novo topo dos Open Weight locais"
date: '2026-12-19T15:00:00-03:00'
slug: muse-glimmer-1-5-o-novo-topo-dos-open-weight-locais
translationKey: muse-glimmer-1-5-o-novo-topo-dos-open-weight-locais
description: "Testei o Muse Glimmer 1.5 30B (Apache 2.0) da Meta no Basalt v0.10 na RTX 5090: cravou 100,0/100 no benchmark-v3 em 30,7 min (2x mais rápido que o Qwen 4, 61% menos tokens e 9,5 GiB de VRAM livres)."
tags:
- benchmarks-de-llm
- modelos-locais
- llms
- hardware
draft: false
---

Nas últimas semanas, toda a minha bateria de testes de LLMs *open-weight* girou em torno de um filtro bem prático: modelos que rodem com folga e velocidade real dentro da minha **RTX 5090** de 32 GB, sem transformar o PC numa carroça paginando dezenas de gigabytes na RAM do sistema. Dentro desse recorte, o [**Inkling 2 Mini**](/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/) da Thinking Machines Lab tinha garantido um ótimo segundo lugar (`94,3` no `benchmark-v3` em `34,1 min`, voando entre `250 e 346 tok/s` com zero offload em RAM) e seguia como uma das escolhas mais seguras para placas menores, como GPUs de 16 GB ou uma RTX 3090.

Logo depois, no começo de dezembro, o [**Qwen4-35B-A3B** assumiu a liderança isolada](/2026/12/04/llm-open-source-benchmark-qwen-4-35b-o-novo-campeao/) batendo **`99,9 / 100`** nas nossas 18 tarefas multi-linguagem a `~204 tok/s` no `llama.cpp`. Quando levamos o Qwen 4 para o mundo real, porém, tanto na [tentativa de portar *Streets of Rage 3* por 48 horas com REA](/2026/12/07/tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea/) quanto no [experimento A/B híbrido nos tickets do `ai-memory`](/2026/12/15/orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena/), ficou evidente o teto dele: o código isolado empata com o Opus, só que o modelo se perde em sessões longas e depende de um modelo *frontier* segurando sua mão.

Essa liderança do Qwen 4 na minha máquina durou exatos quinze dias. Depois de analisar dois grandes lançamentos ocidentais desta semana, coloquei o recém-lançado **Muse Glimmer 1.5** da Meta na bancada, e ele acaba de tomar o posto de LLM local titular da minha RTX 5090.

## Antes dele: o Mistral 5 Nano e por que decidi esperar

Ontem a europeia Mistral AI, em parceria com a Nemotron Coalition da NVIDIA, soltou os pesos abertos da família [**Mistral 5**](https://mistral.ai/news/mistral-5), estreando com o **Mistral 5 Nano Preview** ([`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)) ao lado do irmão maior `Mistral 5 Flash` (`422B-A24B`). No papel, a ficha técnica do Nano impressiona: um MoE híbrido de **95,2 bilhões de parâmetros totais com 6,7B ativos** (72 subcamadas misturando recorrência linear *Gated Delta Product* e *Dynamic Sparse Attention*, 512 especialistas MXFP4 por camada, visão Pixtral embutida, drafter MTP próprio e 1 milhão de tokens de contexto).

Nos benchmarks publicados, ele aparece na frente do Qwen 4 no AA Intelligence Index v5 (`35,7` contra `24,7`), no Terminal-Bench 4.1 (`32,8` contra `21,2`) e principalmente em segurança cibernética (`64,4` no AA Cyber Index). Antes de baixar quase 60 GB para rodar a suíte completa, fiz as contas frias de engenharia no repositório de benchmark e decidi segurar o teste na RTX 5090 por três motivos concretos:

* **Estoura com força os 32 GB de VRAM:** mesmo em `MXFP4` nativo (ou `47,6 GB` em `Q3_K_M`), o conjunto completo com camadas densas, MTP e visão pesa de **54 a 59 GiB**. Rodar isso numa única 5090 traz de volta o *tiering* pesado na memória do host, prendendo **35 a 40 GiB de RAM DDR5** com apenas ~30% dos especialistas residentes na placa.
* **Portes de dia zero ainda crus nos motores locais:** o melhor caminho para a 5090 será o Basalt ([PR `#3023`](https://github.com/jesdga95/basalt/pull/3023)), cujo pacote oficial em [`jesdga/Mistral-5-Nano-Preview-Basalt`](https://huggingface.co/jesdga/Mistral-5-Nano-Preview-Basalt) ainda está marcado como *"Coming soon"*. Nas medições preliminares desse PR aberto numa 5090 em 256K, a geração ficou entre **`75 e 100 tok/s`** (metade do Qwen 4) e o prefill caiu para **`1.000 a 1.450 tok/s`** (`~23 a 32 s` até o primeiro token em 32k, contra `5,1 s` do Qwen 4) por causa do tráfego PCIe dos especialistas na RAM, enquanto o suporte recém-mergeado no [`llama.cpp` PR `#35028`](https://github.com/ggml-org/llama.cpp/pull/35028) ainda carece de *hot-swap* adaptativo na VRAM.

Compilar *forks* em movimento hoje só para baixar tudo de novo semana que vem seria desperdício de tempo. Assim que o pacote `.basalt` oficial estabilizar o prefill, volto nele para testar como cérebro intermediário.

## Entra o Muse Glimmer 1.5 da Meta: 30B densos sob Apache 2.0

Poucas horas depois, a Meta liberou o [**Muse Glimmer 1.5**](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-NVFP4) sob licença **Apache 2.0** limpa (deixando de lado aquelas licenças customizadas cheias de asteriscos das gerações antigas do Llama). Enquanto quase todo o mercado correu para MoEs gigantes com fatias ativas minúsculas de 3B, a Meta apostou na direção oposta para workstations locais: um **Transformer multimodal denso de 29,6 bilhões de parâmetros (`30B`)** treinado com *Quantization-Aware Training* (QAT) nativo para **`NVFP4`**.

Quatro decisões arquiteturais desse lançamento atacam em cheio as dores de quem roda agentes locais em GPU única:

* **30B ativos em todo santo token + KV cache minúsculo para 1M de contexto:** todos os 30B participam de cada passo de raciocínio (**10x mais pesos ativos** por token do que os 3B do Qwen 4). Para o contexto nativo de **1 milhão de tokens** caber na VRAM sem apelar para compressão recorrente nas camadas globais, 39 das 52 camadas usam janela deslizante RoPE de `2.048` tokens (um anel fixo de apenas `156 MiB`) e **13 camadas globais NoPE** (`16:1` GQA, 2 cabeças KV) guardam o histórico inteiro gastando só **`6,9 KiB/token` em `int8`** (`6,5 KiB/token` em `fp8`).
* **Especulação em bloco paralelo `DFlash-2` de 16 tokens:** junto com o modelo principal, a Meta publicou o drafter oficial [`Muse-Glimmer-1.5-30B-NVFP4-assistant`](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-NVFP4-assistant), uma rede paralela de 5 camadas que propõe **16 tokens de uma vez** (`--spec 16`), alcançando média de `~6,2` tokens aceitos por verificação nos Tensor Cores Blackwell (`sm_120`).
* **Visão nativa de imagem e vídeo + tokenizador BPE de 202k:** inclui um encoder `ViT-G/14` de 50 camadas (`1,8B`) capaz de processar screenshots e gravações de vídeo, somado a um vocabulário BPE de 202 mil tokens que codifica os mesmos prompts e arquivos de código usando **26,7% menos tokens** do que o Qwen 4 (`31.039` contra `42.370` tokens no nosso prompt padrão de 32k).
* **Cabe 100% na VRAM em arquivo único:** o pacote sem perdas [`jesdga/Muse-Glimmer-1.5-Basalt`](https://huggingface.co/jesdga/Muse-Glimmer-1.5-Basalt) junta os pesos `NVFP4`, o drafter `DFlash-2` e a torre de visão/vídeo em **`17,98 GiB`** no disco, ocupando meros **`16,3 GiB` de VRAM** carregado (**zero offload na RAM do host** e zero tabela Engram via `mmap`).

Nos benchmarks oficiais da própria Meta (`xhigh`), ele já aparecia saltando para **`74,1%` no DeepSWE v1.1** (contra `63,0%` do Qwen 4 e `48,2%` do Inkling 2 Mini) e **`34,9%` no Terminal-Bench 4.1** (batendo até os `32,8%` do Mistral 5 Nano de 95B) gastando metade dos tokens de raciocínio. Faltava ver se essa promessa sobreviveria ao nosso sandbox sem rede.

## Metodologia rápida e o atropelo nos números

Como já detalhei toda a engenharia do [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark) nos artigos anteriores, vale só o resumo de um parágrafo: cada modelo roda como agente real dentro do **OpenCode**, trancado num container `bubblewrap` (`bwrap --unshare-all`) sem acesso à internet e avaliado por suítes ocultas que só são montadas depois que o agente encerra. Passamos por quatro degraus: **Speed Canary** (prompts frios de 4k e 32k + continuação em cache), **Quality Canary** (3 turnos num analisador de logs), **Hard Canary** (3 rodadas de 4 turnos num reconciliador financeiro com decisões enterradas num histórico de 64k tokens e 36 testes ocultos) e o chefão **`benchmark-v3`** (18 projetos e desafios adversariais em Ruby, Go, Rust e Python, teto de 900s por tarefa e zero dicas humanas).

No **Basalt `v0.10-dev`** (compilado para CUDA 13.5 `sm_120` mantendo `4,5 GiB` reservados para o desktop), o **Muse Glimmer 1.5** quebrou todos os recordes que tínhamos registrado até hoje na RTX 5090:

| Modelo / Engine (RTX 5090, 131k ctx) | Geração (tok/s) | Prefill 32k (tok/s) | TTFT 32k frio (cache) | Offload RAM | VRAM livre mín. | Hard Canary (3x 64k) |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| **`Muse Glimmer 1.5 30B` (`NVFP4` + `DFlash-2`, Basalt `v0.10`)** | **297 a 343** (`437` pico) | **10.586** | **2,9 s** (`0,12 s`) | **0 GB** | **9,51 GiB** | **100 / 100 / 100** (**4,2 min**, `53,7k` tok) |
| **`Qwen4-35B-A3B` (`UD-IQ4_NL`, `llama.cpp` MTP)** | 198 a 239 | 8.300 | 5,1 s (`0,13 s`) | 11,5 GB `mmap` | 4,98 GiB | **100 / 100 / 100** (18,7 min, `204k` tok) |
| **Looped Qwen3.8 `IQ3_S` (`T=2`, Strata)** | 82 a 96 | 4.195 | 10,1 s | ~42 GB | >4,0 GiB | **100 / 100 / 100** (16,4 min, `69,9k` tok) |
| **Stock Qwen3.8 `IQ3_S` (Basalt `v0.5.7`)** | 223 a 231 | 8.200 | 5,2 s | ~42 GB | 4,35 GiB | 100 / 96* / 100 (9,1 min, `98k` tok) |
| **Inkling 2 Mini (`NVFP4-MX8`, Basalt `v0.5.7`)** | 250 a 346 | **15.577** | **2,1 s** | **0 GB** | 6,57 GiB | **100 / 100 / 100** (9,8 min, `162k` tok) |

Olhe o salto no *Hard Canary* de 64k tokens: o Glimmer 1.5 gabaritou as três rodadas (`4,1`, `4,5` e `4,1` minutos) numa média de **4,2 minutos**, terminando **4,4 vezes mais rápido** do que o Qwen 4 (`18,7 min`) e **2,3 vezes mais rápido** do que o próprio Inkling 2 Mini (`9,8 min`), enquanto deixava quase **10 GiB de VRAM sobrando** na placa!

Quando subimos para as **18 tarefas multi-linguagem do `benchmark-v3`**, o resultado foi ainda mais expressivo:

![Placar consolidado do benchmark-v3 na RTX 5090 comparando nota final, tempo total de execução e consumo de tokens entre Muse Glimmer 1.5, Qwen4-35B-A3B, Qwen3.8 e Inkling 2 Mini](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/19/muse-glimmer-15/glimmer-v3-scoreboard-pt.png)

> Nas 18 tarefas adversariais do `benchmark-v3`, o Muse Glimmer 1.5 atingiu média arredondada de **100,0 / 100** (`99,96` exatos, errando 1 único subteste na suíte inteira) na metade do tempo do Qwen 4 (`30,7 min` contra `63,0 min`) e com 61% menos tokens gerados.

Veja lado a lado as tarefas onde os modelos realmente se separam dentro da bateria de 18 problemas (os relatórios JSON completos estão em [`docs/results.md`](https://github.com/akitaonrails/llm-opensource-benchmark/blob/main/docs/results.md)):

| Tarefa do `benchmark-v3` (Escopo) | **`Muse Glimmer 1.5 30B` (Basalt)** | **`Qwen4-35B-A3B` (`llama.cpp`)** | **Inkling 2 Mini (Basalt)** | O que aconteceu na prática |
| --- | ---: | ---: | ---: | --- |
| `01-debug-paginator` (Ruby) | **100,0** (**17 s** / `4,0k` tok) | **100,0** (314 s / `30,9k` tok) | **100,0** (18 s / `7,0k` tok) | Glimmer achou o bug direto, 18x mais rápido que a cadeia longa do Qwen 4 |
| `02-edge-csv` (Go) | **100,0** (**20 s** / `4,8k` tok) | **100,0** (41 s / `9,7k` tok) | 100,0* (900 s TO / `377,5k` tok) | Raciocínio conciso + `--answer-room auto` do Basalt evitaram o loop do Inkling |
| `07-security-safebox` (Python) | **100,0** (**113 s** / `25,9k` tok) | **100,0** (306 s / `66,4k` tok) | 89,1 (32 s / `11,7k` tok) | Fechou todas as brechas de sandbox na metade do tempo do Qwen 4 |
| `10-latent-cve-restore` (Python) | **100,0** (**138 s** / `33,7k` tok) | **100,0** (697 s / `143,8k` tok) | 37,5 (13 s / `4,5k` tok) | Corrigiu todas as CVEs ocultas **5x mais rápido** que o Qwen 4 |
| `14-edge-semver` (Python) | **100,0** (**140 s** / `37,1k` tok) | **100,0** (626 s / `99,5k` tok) | **100,0** (796 s / `261,3k` tok) | Liquidou em 2,3 min o parser SemVer onde os outros levaram >10 min |
| `16-repo-order-service` (**16 arqs**) | **`100,0`** (**94 s** / `25,6k` tok) | 98,3 (292 s / `67,3k` tok) | 98,3 (17 s / `7,3k` tok) | **Primeiro modelo local a cravar 59/59** (`11/11` em estoque cruzado!) |
| `17-marketplace-app` (**37 arqs**) | **99,3** (**152 s** / `41,2k` tok) | **99,3** (691 s / `141,6k` tok) | 93,1 (118 s / `46,0k` tok) | `144/145` testes ocultos em **2,5 min** (**4,55x mais rápido** que os 11,5 min do Qwen 4) |
| **Média / Total (18 tarefas, 0 dicas)** | **`100,0` (`99,96`) em 30,7 min** (`292k` tok) | **99,9 (`99,87`) em 63,0 min** (`747k` tok) | **94,3 em 34,1 min** (`772k` tok) | **17 de 18 notas 100 perfeitas**, zero timeouts e menor tempo geral |

*(Nota de transparência: a única tarefa em que o Glimmer levou mais tempo de relógio que o Qwen 4 foi `08-perf-rangesum`, com `837 s` totais, porque o agente cismou de rodar scripts próprios de benchmark em Python dentro do sandbox por `698 s` antes de entregar os `100,0`; o tempo real de inferência da GPU nela foi de apenas `138,8 s`.)*

## E o problema do longo horizonte? O Glimmer 1.5 resolve a falha do Qwen 4?

Essa era a pergunta que mais me interessava responder. Nos dois últimos artigos sobre o Qwen 4, bati forte na tecla de que **nota alta em tarefa curta engana**: o Qwen 4 escreve ótimo código isolado, só que derrete quando precisa manter estado entre dezenas de arquivos, repriorizar tarefas ou sobreviver a sessões longas sem um modelo *frontier* fazendo a gestão. Onde exatamente o **Muse Glimmer 1.5** melhora esse cenário, e onde ele ainda esbarra no limite de um modelo de 30B?

![Comparação arquitetural de longo horizonte entre o Qwen4-35B-A3B e o Muse Glimmer 1.5 mostrando ganho de 3x a 4x na pista útil antes da compactação e a fronteira onde modelos comerciais ainda orquestram](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/19/muse-glimmer-15/glimmer-vs-qwen4-horizon-pt.png)

Analisando os logs de execução multi-arquivo, o Glimmer 1.5 dá um salto real de **3 a 4 vezes mais pista útil** antes de começar a derivar, por três razões mecânicas:

1. **Fim da hemorragia de tokens `<think>` + contexto efetivo muito maior:** o principal gatilho que fazia o Qwen 4 perder o rumo era sua própria prolixidade (`747k` tokens de saída no `v3`, contra **`292k` do Glimmer**, queda de **61%**, e **74% menos** no Hard Canary). Somando blocos de pensamento curtos, o tokenizador BPE **26,7% mais denso** e o nosso KV cache configurado em **`512K` tokens `int8`** (equivalente a **~715K tokens** na régua do Qwen 4, contra os `380K` em `q4_0` que tínhamos antes), a sessão demora quatro vezes mais para atingir o gatilho de auto-compactação do OpenCode. Na aplicação `17-marketplace-app` de 37 arquivos, o Glimmer resolveu tudo gastando `41,2k` tokens em 2 minutos e meio; o Qwen 4 queimou `141,6k` tokens em 11 minutos e meio.
2. **30B densos com atenção global exata vs. 3B ativos com estado recorrente:** o Qwen 4 ativa apenas 3B por token e espreme 30 das suas 40 camadas num estado recorrente fixo (*Gated DeltaNet*). O Glimmer aplica **30B de capacidade densa em cada token** e mantém **13 camadas completas de atenção global NoPE em `int8`** enxergando todas as `512K` posições sem compressão com perda. Foi exatamente essa diferença que permitiu ao Glimmer enxergar o invariante cruzado de estoque entre módulos no repositório de 16 arquivos `16-repo-order-service` e cravar o primeiro **`59/59` (`100,0`)** da história do nosso benchmark local.
3. **4 slots concorrentes (`max-running: 4`):** no Basalt `v0.10`, chamadas paralelas de resumo, título ou subagentes do OpenCode rodam juntas via *continuous batching* sem travar atrás de uma fila de slot único (`--parallel 1`).

Agora, sejamos realistas sobre o teto: **isso faz do Glimmer 1.5 um substituto completo de Claude Opus 5.5, GPT/Codex ou Gemini Pro para gerenciar projetos inteiros sozinho? Ainda não.**

Sozinho no OpenCode, o Glimmer 1.5 já aguenta tranquilo sessões de **médio horizonte** onde o Qwen 4 pedia arrego: refatorações de 15 a 40 arquivos, *features* completas com bateria de testes e sequências de 2 ou 3 tickets bem definidos. Já para varreduras abertas de manutenção com 10 a 20 tickets misturados (`pr-audit`, `iss-audit`, `security-audit`), revisão hostil contra *prompt injection* em PRs externos, repriorização ambígua de produto ou campanhas de vários dias como engenharia reversa de jogos inteiros, **o cérebro executivo continua sendo papel de modelo *frontier***.

A melhor notícia é o impacto direto na nossa [arquitetura híbrida com a skill `local-qwen`](/2026/12/15/orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena/): já migrei o worker padrão do `delegate_qwen.py` na porta `8080` para o **Muse Glimmer 1.5**. Aquela penalidade de `+3,5 minutos` de tempo de relógio que medimos com o Qwen 4 desaparece com um modelo que codifica de 2x a 4,5x mais rápido, e o Opus agora pode delegar ordens de serviço maiores, cobrindo múltiplos arquivos de uma vez só.

## Como configurei na minha RTX 5090 (e estimativa para 4090 / 3090)

Hoje mesmo aposentei o container `local/llamacpp:qwen4` do boot da minha workstation e subi o novo `local/basalt:muse-glimmer-1.5` (container Docker endurecido sem rota externa de rede, filesystem *read-only*, `cap_drop: [ALL]` e proxy `socat` em `127.0.0.1:8080`). No Basalt `v0.10-dev`, a opção `"lazy": true` agora convive perfeitamente com `"vision": "dynamic"` (imagens + vídeo via FFmpeg): o serviço sobe ocupando **0 MB de VRAM** no boot, acorda em ~3 a 6 segundos na primeira requisição e devolve toda a memória da GPU após 30 minutos ocioso (`idle-unload: 1800`):

```json
{
  "version": 2,
  "server": { "host": "0.0.0.0", "port": 8080, "lazy": true },
  "engine": {
    "vram-reserve-mib": 4608,
    "fit-max-tokens": true,
    "answer-room": "auto"
  },
  "models": [
    {
      "model": "/packs/Muse-Glimmer-1.5-30B-NVFP4.basalt",
      "alias": "muse-glimmer-1.5-30b-nvfp4",
      "gpu": "0",
      "max-context": 524288,
      "kv": "int8",
      "spec": 16,
      "max-running": 4,
      "vision": "dynamic",
      "media-cache": true,
      "idle-unload": 1800
    }
  ]
}
```

Mesmo carregado com **512K de contexto** (`~715K` equivalentes na tokenização do Qwen 4) e 4 slots ativos, essa configuração deixa **~9,1 a 9,7 GiB de VRAM livres** para o meu desktop Linux e zero consumo de offload na RAM.

![Guia prático de hardware comparando as configurações recomendadas do Muse Glimmer 1.5, Qwen 4 e Inkling 2 Mini para RTX 5090, RTX 4090/3090, GPUs de 16 GB e AMD Strix Halo](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/19/muse-glimmer-15/glimmer-gpu-tiers-pt.png)

Para quem tem outras placas em casa, como eu só tenho a 5090 e o Strix Halo aqui na bancada, vale deixar a **estimativa arquitetural** baseada no consumo exato de memória medido:

* **RTX 4090 e RTX 3090 (24 GB):** como os kernels W4A4 `NVFP4` do Basalt exigem Tensor Cores Blackwell da Série 50 (`sm_120`), o caminho limpo nas gerações Ada e Ampere é o **`llama.cpp` mainline** ([PR `#35153`](https://github.com/ggml-org/llama.cpp/pull/35153)) usando os GGUFs oficiais ([`meta-models/Muse-Glimmer-1.5-30B-GGUF`](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF) ou [`unsloth/Muse-Glimmer-1.5-30B-GGUF`](https://huggingface.co/unsloth/Muse-Glimmer-1.5-30B-GGUF)). O modelo em **`Q4_K` / `UD-IQ4_XS` (`~15,7 GB`)** somado ao drafter **`dflash` (`~1,9 GB`, `--spec-type draft-dflash --spec-draft-n-max 15`)** totaliza **`~17,6 GB`**, cabendo **100% dentro dos 24 GB de VRAM** sem offload em RAM e deixando `~6,4 GB` para rodar tranquilamente **`131K a 262K` de contexto** (deixe o `mmproj` de `1,7 GB` na CPU com `--no-mmproj-offload` se a placa também tocar seus monitores).
* **GPUs de 16 GB (RTX 5080, 4080, 4060 Ti) e AMD Strix Halo:** em placas de 16 GB, você precisará descer o Glimmer para um quant dinâmico de 3 bits (`~12 GB`) ou manter o **Inkling 2 Mini**, que continua excelente nessa faixa sem apertar a VRAM. Já no meu **AMD Strix Halo** (`gfx1151` ROCm), mantenho por enquanto o `Qwen4-35B-A3B UD-IQ4_NL` como titular testado (`45 a 65 tok/s`, `37,6 GiB` de VRAM livres) até testar com calma o suporte ROCm/HIP ao drafter `dflash` no `llama.cpp`.

## Conclusão: o fim do monopólio chinês nos Open Weights locais

Olhando o panorama maior, a melhor notícia desse resultado passa além dos tokens por segundo: **é saudável demais ver os modelos *open-weight* de ponta finalmente saindo do monopólio chinês**. Durante quase todo o último ano e meio, se você quisesse rodar código sério localmente com pesos abertos e licença permissiva, suas opções reais se resumiam a laboratórios da China (Qwen, DeepSeek, GLM, Kimi), enquanto o Ocidente ou trancava tudo atrás de APIs caras ou soltava modelos defasados com licenças restritivas.

Nas últimas semanas, esse jogo virou rápido em várias frentes ao mesmo tempo:

* A Amazon surpreendeu abrindo os pesos do [**Amazon Ergo-1.0**](https://huggingface.co/Amazon-FMR/Ergo) focado em engenharia de software (que ficou fora da nossa bancada local apenas porque a Amazon só lançou até agora a versão gigante de **1,1 trilhão de parâmetros** com 55B ativos, pesando de `626 GB` em `MXFP4` a `2,22 TB` em `BF16`, sem uma variante *Mini* ou *Nano* para workstation doméstica).
* Nos Estados Unidos, a Thinking Machines Lab entregou o **Inkling 2 Mini** voando baixo em GPUs menores.
* Na Europa, a Mistral mostrou fôlego técnico real com o **Mistral 5 Nano** (que entra na fila de testes assim que os *loaders* locais amadurecerem o *tiering* dele).
* E agora a **Meta** volta ao topo da cadeia alimentar local com o **Muse Glimmer 1.5**, sob **Apache 2.0**, provando que um modelo denso de 30B bem treinado com especulação em bloco de 16 tokens consegue bater os melhores MoEs chineses em precisão, velocidade e economia de memória ao mesmo tempo.

Mais laboratórios brigando ponto a ponto em continentes e arquiteturas diferentes significam ferramentas melhores, preços menores e zero dependência de um único ecossistema. Que essa tendência ganhe ainda mais tração ao longo de 2027!
