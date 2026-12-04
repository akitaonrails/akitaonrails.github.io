---
title: "LLM Open Source Benchmark: Qwen 4 35B, o novo campeão"
date: '2026-12-04T09:00:00-03:00'
slug: llm-open-source-benchmark-qwen-4-35b-o-novo-campeao
translationKey: llm-open-source-benchmark-qwen-4-35b-o-novo-campeao
description: "Testei o Qwen4-35B-A3B na RTX 5090 e no Strix Halo comparando llama.cpp contra Strata v0.2.26 (além de Basalt no Qwen3.8 e Inkling 2 Mini): 99,9/100 no v3 e vitória de ponta a ponta do llama.cpp."
tags:
- benchmarks-de-llm
- modelos-locais
- llms
- hardware
draft: false
---

Nos últimos dois meses eu venho documentando a minha busca pelo melhor modelo open-weight para rodar localmente em hardware de consumidor. Comecei em outubro com o [veredito geral de open source no LLM Benchmark v4](/2026/10/22/llm-benchmark-v4-o-veredito-de-open-source-ate-out-2026/) e logo em seguida mergulhei nos [testes dedicados para hardware caseiro](/2026/10/27/llm-benchmark-melhores-llms-open-source-hardware-caseiro/), onde o **Qwen3.8 Flash-Next** (`IQ3_S`) servido pelo **Basalt** virou o titular absoluto da minha **RTX 5090**.

Na semana passada coloquei o [**Inkling 2 Mini** contra o Qwen3.8 Flash-Next](/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/). O modelo da Thinking Machines Lab se provou excelente para GPUs menores ou máquinas com pouca RAM, ficando num ótimo segundo lugar (`94,3` contra `98,4` do Qwen3.8 nas 18 tarefas adversariais do `benchmark-v3`). Nos últimos dias ainda testei o adaptador experimental **Looped Qwen3.8 Flash-Next** (`IQ3_S` com `T=2` no Strata), que subiu a barra para `99,3` cortando 59% dos tokens de saída.

Hoje a equipe do Qwen finalmente soltou o peso pesado que todo mundo estava esperando: o [**Qwen4-35B-A3B**](https://huggingface.co/Qwen/Qwen4-35B-A3B) sob licença **Apache 2.0**, já acompanhado de quantizações dinâmicas de dia zero e [guia completo da Unsloth](https://unsloth.ai/docs/models/qwen4). Como o Qwen3.8 Flash-Next reinava absoluto até ontem à noite, parei tudo para rodar a bateria completa do meu [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark) tanto na minha **RTX 5090** quanto no meu **AMD Strix Halo** e descobrir se o novo modelo realmente toma o cinturão.

## O que mudou na arquitetura do Qwen4-35B-A3B

À primeira vista, sair dos 125 bilhões de parâmetros totais do **Qwen3.8 Flash-Next** para um modelo chamado **35B-A3B** pode parecer um *downgrade* de tamanho. Na prática, a equipe da Alibaba redesenhou onde cada bilhão de parâmetros fica guardado:

* **MoE enxuto de 35B com 3B ativos:** são 40 camadas divididas em 10 blocos de `3 × Gated DeltaNet + 1 × Qwen Sparse Attention`, com **256 especialistas** (8 roteados + 1 compartilhado ativos por token), nativamente multimodal (texto, imagem e vídeo) e janela nativa de **1 milhão de tokens** (`1.048.576`).
* **Engram de 20B separado do MoE:** o modelo adiciona uma tabela gigante de **20 bilhões de parâmetros** de *N-gram Embedding* (10 milhões de bigramas e trigramas na camada 2). Como é apenas uma busca direta (*lookup*) por token de entrada, essa tabela inteira pode ficar mapeada via `mmap` na CPU ou direto no SSD NVMe com custo zero de VRAM.
* **Cabeça MTP de 2B já embutida no GGUF:** para acelerar a geração especulativa (*Multi-Token Prediction*), todos os GGUFs do Qwen 4 já trazem a camada MTP de ~2B embutida no próprio arquivo principal (`0,59 GB` em `Q5_K` nos quants de 4 bits), eliminando arquivos de *draft* separados.

![Gráfico oficial do Qwen4-35B-A3B comparando desempenho contra Qwen3.8-Flash-Next, Qwen3.8-27B e Inkling 2 Mini em benchmarks de engenharia de software e raciocínio](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/04/qwen-4-35b/qwen4-official-benchmarks.png)

Olhe no gráfico oficial acima como a própria Alibaba colocou lado a lado exatamente os quatro modelos que venho acompanhando: no **DeepSWE v1.1**, o Qwen4-35B-A3B bate tanto o Inkling 2 Mini (`48,2`) quanto o antigo Qwen3.8-Flash-Next de 125B (`58,7`), chegando a **`61,8`**, além de liderar no **NL2Repo** (`51,7` contra `48,1`) e no **AutomationBench-AA** (`57,9` contra `55,9`).

## Por que o `llama.cpp` puro já resolve (sem precisar de Strata ou Basalt)

Quem acompanhou os meus artigos anteriores lembra da ginástica que era necessária para extrair velocidade do **Qwen3.8 Flash-Next** numa RTX 5090 de 32 GB. Como um MoE de 125B em `IQ3_S` estoura folgado os 32 GB da placa, eu dependia de engines especializadas como **Strata** e **Basalt** (com arquivos `.basalt` convertidos) para manter os especialistas frios em **~42 GB de RAM do sistema** sem matar a taxa de tokens por segundo.

Com o **Qwen4-35B-A3B**, essa dor de cabeça sumiu. Comecei os testes direto no **`llama.cpp` mainline** (`1.1.0-dev`, compilado para CUDA 13 `sm_120`), enquanto o Basalt (`v0.6.2`, PR `#1242`) ainda estava só no esqueleto inicial de conversão, e logo em seguida testei também o recém-lançado **Strata `v0.2.26`** (que adicionou suporte oficial ao Qwen 4 poucas horas depois) para tirar a prova dos nove entre os motores.

> Com o Qwen4-35B-A3B em 4 bits (`UD-IQ4_NL`), 100% dos especialistas MoE e da cabeça MTP cabem dentro dos 32 GB da RTX 5090, tornando o offload complexo de especialistas na RAM desnecessário.

Veja nos números medidos na minha máquina como a divisão em dois arquivos do quant dinâmico **`UD-IQ4_NL`** da Unsloth (`33,1 GB` totais, KLD `0,0474` e `1,000` no RULER 128K) encaixa feito uma luva na RTX 5090:

* **Shard 1 (`21,58 GB`) 100% na VRAM:** carrega todos os 35B do MoE principal junto com a cabeça MTP de 2B direto na memória da GPU, com **zero offload de camadas MoE para a RAM**.
* **KV cache minúsculo para 131k de contexto:** como 30 das 40 camadas usam atenção linear *Gated DeltaNet* (estado recorrente de tamanho fixo) e apenas 10 camadas usam *Sparse Attention* com 2 cabeças KV, alocar `131.072` tokens de contexto em `q8_0` (`-np 1`) consome menos de 1 GiB! Durante toda a bateria, o pico na placa estabilizou em **`27.190 MiB` usados**, deixando **`4,98 GiB` de VRAM livres** para o Hyprland, navegador e apps do desktop.
* **Shard 2 (`11,52 GB`) via `mmap` preguiçoso no CPU/NVMe:** guarda apenas o Engram de 20B (`per_layer_token_embd`). Passando `--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU`, o `llama-server` deu partida a frio em **5,6 segundos** (com um pico curto de leitura de `6,0 GB/s` no NVMe só para subir o Shard 1 na GPU) e tocou menos de 2 GiB de RAM do sistema, liberando os **~42 GB de RAM** que o Qwen3.8 `IQ3_S` deixava presos no Basalt.
* **MTP + *Preserved Thinking* nativos:** com `--spec-type draft-mtp --spec-draft-n-max 2`, a taxa de aceitação dos rascunhos ficou entre **59% e 78,5%** (`2,17 a 2,47` tokens aceitos por passo). Além disso, o `llama-server` ativa automaticamente `--reasoning-preserve` para o template do Qwen 4, preservando os blocos `<think>` entre chamadas de ferramentas do OpenCode e segurando **98,8% a 99,9% de reaproveitamento de KV cache** (**`0,13 s`** de tempo até o primeiro token em continuações de 32k!).

Para quem quiser reproduzir na sua própria RTX 5090 (ou ajustar para `UD-IQ4_XS` em placas de 24 GB e `UD-IQ3_XXS` em GPUs de 16 a 18 GB), este foi o comando exato do `llama-server`:

```bash
llama-server \
  -m /caminho/para/Qwen4-35B-A3B-UD-IQ4_NL-00001-of-00002.gguf \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  -ngl 999 -fa on --jinja -np 1 \
  -c 131072 -ctk q8_0 -ctv q8_0 \
  --load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --host 127.0.0.1 --port 18082
```

Fique atento a dois detalhes práticos dessa configuração: passe `-np 1` explicitamente para o `llama-server` entregar os 131k inteiros para o seu agente em vez de fatiar o contexto em múltiplos slots paralelos, e evite mandar `reasoning_effort: "off"` seco no JSON sem ajustar os parâmetros de amostragem do modo sem raciocínio (o template Jinja atual devolve HTTP 500 se receber isso isolado).

## Velocidade e Canários na RTX 5090

Rodando o *speed canary* (prompts frios de 4k e 32k + continuação em cache de 32k) e o *hard canary* (sessão de 4 turnos no OpenCode sobre um reconciliador financeiro com 36 testes escondidos e decisões enterradas num transcript de 64k tokens), o `llama.cpp` puro já colocou o Qwen 4 ombro a ombro em velocidade interativa com o Qwen3.8 no Basalt:

| Modelo / Engine (RTX 5090) | Geração (tok/s) | Prefill 32k (tok/s) | TTFT 32k frio | RAM do Sistema | VRAM livre mín. | Hard Canary (3 rodadas) |
|---|---:|---:|---:|---:|---:|---|
| **`Qwen4-35B-A3B UD-IQ4_NL` (`llama.cpp`)** | **198 a 239** | **8.300** | **5,1 s** (`0,13 s` cache) | **11,5 GB `mmap`** (0 MoE) | **4,98 GiB** | **100 / 100 / 100** (média 18,7 min) |
| **Qwen3.8 `IQ3_S` (Basalt `v0.2.1`)** | 223 a 231 | 8.200 | 5,2 s | ~42 GB (MoE offload) | 4,35 GiB | 100 / 96* / 100 (média 9,1 min) |
| **Looped Qwen3.8 `IQ3_S` (`T=2`, Strata)** | 82 a 96 | 4.195 | 10,1 s | ~42 GB (MoE offload) | >4,0 GiB | **100 / 100 / 100** (média 16,4 min) |
| **Inkling 2 Mini `NVFP4-MX8` (Basalt `v0.5.7`)** | **250 a 346** | **15.577** | **2,1 s** | **0 GB** | **6,57 GiB** | **100 / 100 / 100** (média 9,8 min) |

*\* Todos os 36 testes escondidos passaram na rodada 2 do Qwen3.8 `IQ3_S`; os 4 pontos perdidos vieram do falso positivo antigo do `ps aux` no sandbox.*

No *hard canary*, o Qwen 4 gabaritou **36 de 36 testes escondidos** nas três rodadas (`14,5`, `19,3` e `22,2` minutos). Ele levou o dobro do tempo de relógio do Qwen3.8 `IQ3_S` nesse teste específico porque raciocinou de forma bem mais detalhada em texto explícito (`204k` tokens gerados em média contra `~98k` do Qwen3.8), já preparando terreno para o que apareceria na suíte pesada.

### E no AMD Strix Halo? Vitória limpa em ROCm também

Até ontem, quem rodava modelos locais no **AMD Strix Halo** (64 GB de VRAM dedicada + 31 GB de GTT em LPDDR5X) precisava escolher qual sapo engolir: o **Inkling 2 Mini** lia prompts de 32k em `51,1 s`, só que arrastava a geração em `13,8 a 24,8 tok/s` porque o loop triplo nas camadas do meio estoura a banda de memória; o **Qwen3.8 `IQ3_S`** gerava entre `47 e 51 tok/s`, só que demorava intermináveis `125,4 s` para ler 32k a frio; e o **Qwen3.8 `UD-Q4_K_XL`** de 4 bits zerava a VRAM e travava a máquina inteira.

Compilando o `llama.cpp` mainline para ROCm 7.2.1 (`-DGGML_HIP=ON -DAMDGPU_TARGETS="gfx1151"`), o **Qwen4-35B-A3B (`UD-IQ4_NL`)** acabou com esse dilema e assumiu a liderança isolada no Strix Halo também:

| Modelo / Engine (Strix Halo) | Geração (tok/s) | Prefill 32k (tok/s) | TTFT 32k frio | VRAM livre mín. | Quality Canary |
|---|---:|---:|---:|---:|---|
| **`Qwen4-35B-A3B UD-IQ4_NL` (`llama.cpp` ROCm `draft-mtp`)** | **44,9 a 65,2** (`~34` @ 101k) | **974** (`1.157` @ 4k) | **43,5 s** (`0,25 s` cache) | **37,6 GiB** | **100** (38,1 min, até 101k ctx) |
| **Qwen3.8 `Q2_0` (Strata HIP)** | 55 a 65 | 371 | 114,1 s | 22,1 GiB | 100 |
| **Qwen3.8 `IQ3_XXS` (Strata HIP)** | 50 a 57 | 347 | 122,0 s | ~12 GiB | 100 |
| **Qwen3.8 `IQ3_S` (Strata HIP)** | 47 a 51 | 338 | 125,4 s | 5,4 GiB | 100 |
| **Inkling 2 Mini `SQ-20` (Strata `0.1.67` HIP)** | 13,8 a 24,8 | 642 | 51,1 s | **41,9 GiB** | **100** (6,2 min) |
| **Qwen3.8 `UD-Q4_K_XL` (Strata HIP)** | 17 (só 4k) | 137 | travou a máquina | 0 GiB | falhou |

Olhe o salto prático na APU da AMD: rodando em **4,5 bits (`UD-IQ4_NL`)**, o Qwen 4 ocupou apenas `26,7 GiB` dos 64 GiB de VRAM (**37,6 GiB livres** na GPU e **28,0 GiB de RAM livres** com o Engram de 20B na memória do host), leu prompts de 32k **2,9x mais rápido** do que o Qwen3.8 `IQ3_S` (`43,5 s` contra `125,4 s`, superando até os `51,1 s` do Inkling 2 Mini e caindo para **`0,25 s`** em turnos cacheados) e empatou na velocidade máxima de geração do `Q2_0` de 2 bits (`65,2 tok/s` em 4k, `47,2 tok/s` em 32k e sustentando **`~33 a 35 tok/s` mesmo com 101 mil tokens de contexto**!). Só a cabeça MTP embutida (`--spec-type draft-mtp --spec-draft-n-max 2`) rendeu **`+40,5%` de ganho** na geração no ROCm (`62,9 tok/s` contra `44,8 tok/s` sem draft).

Uma dica importante para quem for subir no Strix Halo (`gfx1151`): rode com `HSA_OVERRIDE_GFX_VERSION=11.5.1`, `GGML_HIP_NO_VMM=1`, `-ctkd q8_0 -ctvd q8_0` e troque o `mmap` por I/O direto (**`-lm dio`**), que evita travamentos de mapeamento GTT na memória unificada da AMD.

## Duelo de motores no Qwen 4: `llama.cpp` vs `Strata v0.2.26`

Poucas horas depois da primeira bateria, saiu o [**Strata `v0.2.26`**](https://github.com/Niko1221/Strata/releases/tag/v0.2.26) (`strata-q4-lite` `0.1.74`) trazendo suporte dedicado ao Qwen 4 com pacotes próprios ([`strata-engine/Qwen4-35B-A3B-Strata`](https://huggingface.co/strata-engine/Qwen4-35B-A3B-Strata)). Baixei o pacote equivalente 100% residente na VRAM (`Balanced.strata` de `22,64 GB` com QAT de `4,85 bpw` + `PLE-Q4.gguf` de `11,52 GB` + `MTP.strata` de `0,38 GB`, `--kv int8 --spec 2`) e rodei exatamente os mesmos testes nas duas máquinas para ver se uma engine customizada bateria o `llama.cpp`.

O resultado foi um atropelo do **`llama.cpp` mainline** em praticamente todas as frentes:

| Métrica (`Qwen4-35B-A3B`) | `llama.cpp` (RTX 5090) | `Strata v0.2.26` (RTX 5090) | `llama.cpp` ROCm (Strix Halo) | `Strata v0.2.26` HIP (Strix Halo) |
|---|---:|---:|---:|---:|
| **Formato / Pesos na GPU** | `UD-IQ4_NL` (`21,58 GB`) | `Balanced.strata` (`22,64 GB`) | `UD-IQ4_NL` (`21,58 GB`) | `Balanced.strata` (`22,64 GB`) |
| **Geração (tok/s)** | **198 a 239** | 112 a 162 | **44,9 a 65,2** (`~34` @ 101k) | 43,2 a 44,3 (**43,1** @ 108k) |
| **Prefill 32k (tok/s)** | **8.300** (2,9x mais rápido) | 2.845 | **974** (2,3x mais rápido) | 421 |
| **TTFT 32k a frio** | **5,1 s** | 14,9 s | **43,5 s** | 100,5 s |
| **TTFT `append-32k` em cache** | **0,13 s** | 15,5 s (reprocessou tudo) | **0,25 s** | 101,7 s (reprocessou tudo) |
| **VRAM livre mínima** | **4,98 GiB** | 4,42 GiB | **37,6 GiB** | 33,9 GiB |
| **Quality Canary (3 turnos)** | **100** (**3,9 min**) | **100** (10,1 min) | **100** (**38,1 min**) | **100** (55,7 min) |
| **Hard Canary (4 turnos, 3x)** | **100 / 100 / 100** (**18,7 min**) | 100 / 96,1 / 100 (32,1 min) | n/a | n/a |
| **Suporte a Visão (`mmproj`)** | **Sim (`mmproj-BF16.gguf`)** | Desativado na `0.2.26` | **Sim** | Desativado na `0.2.26` |

Inspecionando os logs de requisição por requisição, aparecem quatro motivos técnicos claros para essa vantagem de **1,5x a 2,9x** do `llama.cpp` hoje:

1. **Cache de prefixo com *rollback* LCP contra continuação estrita:** esse é o ponto mais crítico para agentes reais como o OpenCode. O `strata-q4-lite` `0.1.74` ignora `--conversation-cache-mib` e só reaproveita o cache KV/GDNA se o próximo prompt for uma continuação exata do fim do turno anterior; toda vez que o OpenCode dispara uma chamada paralela de `small_model` (para gerar título ou compactar histórico), o Strata zera o slot (`cache_n = 0`) e relê dezenas de milhares de tokens do zero (**6 a 15 resets completos por sessão**, custando `~2,5 min` extras no canário curto da 5090 e `~22,6 min` extras no Strix Halo!). Já o cache de checkpoints LCP do `llama.cpp` voltou limpa e instantaneamente para todos os `83.777` tokens compartilhados com **zero reprocessamentos completos**.
2. **Kernels de leitura de prompt muito mais rápidos:** na RTX 5090, o `llama.cpp` leu prompts de 32k **2,9x mais rápido** (`8.300` contra `2.845 tok/s`); no Strix Halo, foi **2,3x mais rápido** (`974` contra `421 tok/s`).
3. **MTP especulativo funcionando de verdade no ROCm:** os timestamps de eventos no Strix Halo mostraram que o `strata-q4-lite` `hip-halo` emitiu estritamente 1 token a cada `22,5 ms` (`44,3 tok/s`) mesmo carregando o `MTP.strata`, enquanto o `draft-mtp` do `llama.cpp` validou lotes especulativos entregando `+40,5%` de velocidade (`65,2 tok/s` em 4k). O único ponto positivo do Strata no Strix Halo foi que seu KV cache `int8` segurou `43,1 tok/s` constantes mesmo aos **108K de contexto**, onde o `llama.cpp` caiu gradualmente para `~33 a 35 tok/s`.
4. **Estabilidade em contexto longo e paridade de recursos:** na rodada 2 do *hard canary* na 5090, o Strata passou de `113,7k` tokens logo no Turno 1, disparou compactação automática do OpenCode e perdeu duas asserções da regra escondida `house_*` (`96,1` em `32,1 min` médios contra `100 / 100 / 100` em `18,7 min` no `llama.cpp`). Além disso, o binário `.strata` da `v0.2.26` ainda vem com visão desligada (`STRATA_BUILD_FLAG_READY["vision"] = False`) e exige gerenciar três arquivos separados mais pasta de tokenizador. *(Vale notar que pacotes [`.basalt` para o Qwen 4](https://huggingface.co/jesdga/Qwen4-35B-A3B-Basalt) já começaram a aparecer no Hugging Face; quando sair uma versão do Basalt com suporte ao modelo e cache LCP intacto, testarei de novo.)*

### Onde o Strata faz sentido: RTX 5080, Série 40 e Série 30

Agora vale explicar o porquê arquitetural desse resultado: **o Strata perdeu na minha RTX 5090 justamente porque o Qwen 4 de 4 bits já cabe inteiro nos 32 GB de VRAM**. Nos logs do `strata-q4-lite` na 5090 aparece `18640 of 18640 MiB of experts on the card (100.0%), 0 in pinned host memory`: ou seja, o grande diferencial do Strata ficou 100% ocioso e sobrou apenas o custo de kernels mais novos e de um cache sem *rollback*.

Para quem tem placas com **menos de 24 GB de VRAM**, como uma **RTX 5080 (16 GB)**, **RTX 5070 (12 GB)**, placas da **Série 40** (4060 Ti, 4070, 4080) ou da **Série 30** (como a guerreira **RTX 3060 de 12 GB**, 3080 ou mesmo uma **3090 / 4090 de 24 GB** querendo rodar o pacote `Ultra` de `28,08 GB`), o jogo muda de figura:

* **Especialistas ordenados por perfil STRP + RAM *pinned*:** o `Balanced.strata` separa o tronco fixo (`2,77 GiB`) dos `18,20 GiB` de especialistas divididos em `9.320` blocos ordenados por frequência de ativação. Numa GPU de **12 GB ou 16 GB** (o Strata `0.2.26` traz binários CUDA 12.9 cobrindo desde Pascal, Série 30 Ampere e Série 40 Ada até a Série 50, já validados em RTX 3060, 3090, 4090 e 5070), você evita cair para um quant de 2 bits degradado (o `Compact.strata` de `11,49 GB` derruba a concordância com o BF16 de `96,8%` para `89,3%`): o Strata mantém os especialistas quentes na VRAM e busca só a cauda fria na RAM via PCIe.
* **Gerenciamento elástico de VRAM em tempo real:** conforme a conversa cresce até 128K ou 512K tokens, o `q4lite elastic` empresta blocos de especialistas da VRAM para o KV cache automaticamente em incrementos de 20 blocos sem tomar erro seco de falta de memória (*OOM*), enquanto no `llama.cpp` a divisão de camadas (`-ngl` / `-ot`) é estática na subida.
* **A ressalva prática para agentes:** em chat direto de fluxo único nessas GPUs de 12 a 24 GB, o Strata `v0.2.26` entrega uma experiência muito prática de instalar e usar; já para agentes como o OpenCode que intercalam chamadas paralelas de `small_model`, os resets de cache (`cache_n = 0`) ainda vão cobrar pedágio até o Strata ativar `--conversation-cache-mib` no `q4-lite`, então numa RTX 5080 ou Série 30/40 vale testar lado a lado contra o `llama.cpp` com `UD-IQ4_XS` (24 GB) ou `UD-IQ3_XXS` (16 GB).

## O tira-teima real: `benchmark-v3` (18 tarefas multi-linguagem)

Como todos os modelos gabaritam o *hard canary*, rodei as **18 tarefas adversariais** do `benchmark-v3` (Ruby, Go, Rust e Python, isoladas em `bubblewrap` sem rede, zero dicas externas e teto de 900 segundos por tarefa). O resultado do **Qwen4-35B-A3B (`UD-IQ4_NL`)** foi a maior nota que já medi em qualquer modelo local:

| Métrica consolidada (`benchmark-v3` na 5090) | **`Qwen4-35B-A3B` (`UD-IQ4_NL`, `llama.cpp`)** | Looped Qwen3.8 (`IQ3_S` `T=2`, Strata) | Stock Qwen3.8 (`IQ3_S`, Basalt) | Inkling 2 Mini (`NVFP4-MX8`, Basalt) |
|---|---:|---:|---:|---:|
| **Nota média final (18 tarefas)** | **`99,9` / 100** | **99,3** / 100 | **98,4** / 100 | **94,3** / 100 |
| **Notas 100,0 perfeitas** | **16 de 18** | 15 de 18 | 15 de 18 | 13 de 18 |
| **Timeouts de 900 s** | **0** | **0** | 2 | 1 |
| **Tempo total (wall time)** | **63,0 min** | 56,1 min | 76,3 min | **34,1 min** |
| **Tokens de saída gerados** | 747,1k | **277,0k** | 679,7k | 771,5k |

> Em 18 projetos e desafios multi-linguagem corrigidos por suítes adversariais ocultas, o Qwen4-35B-A3B errou literalmente apenas 2 subtestes individuais na bateria inteira.

Olhando as tarefas onde os outros modelos tropeçaram ou estouraram o relógio, dá para ver por que o Qwen 4 pulou para **`99,9`**:

| Tarefa (Linguagem) | **`Qwen4-35B-A3B` (`llama.cpp`)** | Looped Qwen3.8 (`T=2`) | Stock Qwen3.8 (`IQ3_S`) | Inkling 2 Mini | O que fez a diferença |
|---|---:|---:|---:|---:|---|
| `02-edge-csv` (Go) | **100,0** (41 s) | **100,0** (64 s) | **100,0** (101 s) | 100,0* (900 s TO) | Qwen 4 resolveu casos extremos de CSV em 41 segundos sem entrar em loop |
| `07-security-safebox` (Python) | **100,0** (306 s) | 89,1 (200 s) | **100,0** (243 s) | 89,1 (32 s) | Fechou todas as brechas de sandbox onde o Looped Qwen3.8 e o Inkling deixaram furo |
| `08-perf-rangesum` (Python) | **100,0** (31 s) | **100,0** (131 s) | 100,0* (900 s TO) | **100,0** (4 s) | Liquidou em 31 s uma tarefa onde o Qwen3.8 padrão travou até o timeout |
| `10-latent-cve-restore` (Python) | **100,0** (697 s) | **100,0** (202 s) | 75,0 (213 s) | 37,5 (13 s) | Achou todas as CVEs latentes onde o Qwen3.8 padrão parou em 75 e o Inkling em 37,5 |
| `15-observation-median` (Python) | **100,0** (23 s) | **100,0** (48 s) | **100,0** (71 s) | 78,7 (66 s) | Acertou o algoritmo completo de primeira em 23 segundos |
| `16-repo-order-service` (16 arqs) | **98,3** (292 s) | **98,3** (303 s) | **98,3** (221 s) | **98,3** (17 s) | Passou 58 de 59 testes ocultos (perdeu só 1 subteste de estoque) |
| `17-marketplace-app` (37 arqs) | **99,3** (691 s) | **99,3** (762 s) | 98,6 (498 s) | 93,1 (118 s) | Passou **144 de 145** testes ocultos (acima dos 95,2 do baseline do Claude Opus 4.6) |
| `18-resolver-backtrack` (Python) | **100,0** (57 s) | **100,0** (524 s) | 100,0* (900 s TO) | **100,0** (16 s) | Resolveu em menos de 1 minuto o backtracking onde o Qwen3.8 gastou os 15 min |

Repare como o **Qwen4-35B-A3B** juntou as virtudes que antes estavam divididas entre dois modelos separados: ele manteve os **100,0** em `07-security-safebox` do Qwen3.8 original, conquistou os **100,0** em `10-latent-cve-restore` e os **99,3** (`144/145`) na aplicação de 37 arquivos `17-marketplace-app`, eliminou os dois timeouts de 15 minutos do Qwen3.8 padrão e terminou a bateria inteira **17% mais rápido** (`63,0 min` contra `76,3 min`), rodando num binário padrão do `llama.cpp` em quantização de **4 bits (`UD-IQ4_NL`)** em vez de ter que espremer 125B em 3 bits (`IQ3_S`).

## Ele já encostou no GPT-6 Luna? Cruzando com os meus benchmarks

Logo que os primeiros números públicos saíram hoje cedo, começou a circular [este gráfico do Artificial Analysis no X](https://x.com/Youssofal_/status/2128684162462937383) mostrando o **Qwen4 35B A3B** cravando **`25` pontos** no *Intelligence Index v5.0.2*, abrindo 5 pontos de vantagem sobre o Inkling 2 Mini (`20`) e o Qwen3.8 27B (`20`) e estacionando a apenas 3 pontos do **GPT-6 Luna** (`28`):

![Gráfico do Artificial Analysis Intelligence Index v5.0.2 mostrando Qwen4 35B A3B com 25 pontos, encostado no Mistral Large 4 (26) e no GPT-6 Luna (28), acima de Inkling 2 Mini (20) e Qwen3.8 27B (20)](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/04/qwen-4-35b/artificial-analysis-qwen4-vs-luna.jpg)

Vale entender primeiro por que tanto o GPT-6 Luna (o modelo ultrabarato de US$ 0,10/US$ 0,50 da OpenAI) quanto o Qwen4 35B aparecem nessa faixa de 25 a 28 pontos ali. O índice composto do Artificial Analysis mistura nove avaliações que pesam forte em enciclopédia e ciência de doutorado (`AA-Omniscience`, `HLE-Diamond`, `CritPt v2` e `GDP.pdf`), onde modelos enxutos sempre perdem pontos por guardarem menos fatos obscuros nos pesos. Repare que nesse mesmo gráfico o DeepSeek V4.1 Flash (`32`) e o MiMo-V2.6-Pro (`30`) aparecem até acima do GPT-6 Luna.

Cruzando essa comparação com o histórico completo do meu [llm-coding-benchmark](https://github.com/akitaonrails/llm-coding-benchmark), a resposta para engenharia de software se divide em dois cenários bem claros:

* **Em código fechado no escopo e construção de apps (`v3` e `v5`), o empate já é real:** nas duas tarefas âncora do ecossistema `v3` (`17-marketplace-app` + `18-resolver-backtrack`), o Luna (`xHigh`) fez **`99,7`** e o Qwen4-35B-A3B local na minha 5090 acabou de fazer **`99,65`** (`99,3` + `100,0`). No [Benchmark v5](/2026/11/20/llm-benchmark-v5-quanto-custa-ser-competente-o-suficiente/), o GPT-6 Luna passou sem nenhum empurrão por US$ 0,15 entregando uma aplicação Rails enxuta e direta (~320 linhas em `app/` e 143 linhas de testes), exatamente o patamar onde o Qwen 4 35B sobra.
* **Em vigilância contra sabotagem silenciosa (`v4`), o GPT-6 Luna ainda joga acima do próprio peso:** no [ranking combinado do Benchmark v4](/2026/10/22/llm-benchmark-v4-o-veredito-de-open-source-ate-out-2026/) (7 sprints num app Rails com 14 sabotagens injetadas sem aviso), o GPT-6 Luna no Codex fez **`95,5 / 100`** (pegando 13 de 14 armadilhas sozinho), superando o Claude Sonnet 5 (`91,0`), o GPT-6 Sol (`91,0`), o DeepSeek V4.1 Flash (`92,5`) e o Qwen3.8 Flash-Next (`91,0` na minha 5090 e `92,5` na B300, enquanto o Qwen3.8-27B denso parou em `80,5`). Ainda falta rodar os 7 sprints do `v4` no Qwen4-35B-A3B, só que o salto dele de `75,0` para **`100,0`** em `10-latent-cve-restore` (mantendo `100,0` em `07-security-safebox`) indica que ele deve passar do `91,0` do Qwen3.8 e aterrissar firme no **Tier A (~92 a 95)**, colado no Luna e custando zero centavos de API na minha própria GPU.

## Tabela geral: todos os motores vs todos os ambientes (e qual escolher)

Depois de testar **llama.cpp**, **Basalt** e **Strata** cruzando **Qwen4-35B-A3B**, **Qwen3.8 Flash-Next** (normal e *Looped*) e **Inkling 2 Mini** nas minhas máquinas, juntei todos os cenários numa única tabela de referência para facilitar a comparação direta de motores e modelos por perfil de hardware:

| Ambiente de Hardware | Motor (Loader) | Modelo / Quantização | Geração (tok/s) | TTFT 32k (frio / cache) | Uso de VRAM + RAM | Qualidade (`v3` / Canário) | Veredito no Ambiente |
|---|---|---|---:|---:|---|---|---|
| **RTX 5090 (32 GB) + NVMe / 32 GB+ RAM** | **`llama.cpp` mainline** | **`Qwen4-35B-A3B` (`UD-IQ4_NL`)** | **198 a 239** | **5,1 s / 0,13 s** | **27 GB VRAM + 11,5 GB `mmap`** | **`99,9` v3 / 100 Hard** | **Campeão geral (Qualidade + Visão + Cache LCP)** |
| **RTX 5090 (32 GB) + NVMe / 32 GB+ RAM** | `Strata v0.2.26` | `Qwen4-35B-A3B` (`Balanced.strata`) | 112 a 162 | 14,9 s / 15,5 s | 27,5 GB VRAM + 11,5 GB `mmap` | 98,7 méd. Hard (s/ v3) | Perde pro `llama.cpp` em prefill, decode e cache |
| **RTX 5090 (32 GB) + 64 GB+ RAM** | `Strata` (`alesha-pro`) | `Looped Qwen3.8` (`IQ3_S`, `T=2`) | 82 a 96 | 10,1 s | 28 GB VRAM + ~42 GB RAM | **99,3 v3** (`-59%` tok) | #2 em qualidade e rei de economia de tokens |
| **RTX 5090 (32 GB) + 64 GB+ RAM** | `Basalt v0.5.7` | `Qwen3.8 Flash-Next` (`IQ3_S`) | 223 a 231 | 5,2 s | 28 GB VRAM + ~42 GB RAM | 98,4 v3 / 100 Hard | Antigo titular; superado pelo Qwen 4 no `llama.cpp` |
| **RTX 5090 (32 GB) sem offload na RAM** | **`Basalt v0.5.7`** | **`Inkling 2 Mini` (`NVFP4-MX8`)** | **250 a 346** | **2,1 s** | **25,4 GB VRAM + 0 GB RAM** | **94,3 v3 / 100 Hard** | **Mais rápido na 5090 com zero RAM/SSD extra** |
| **AMD Strix Halo (64 GB VRAM + GTT)** | **`llama.cpp` ROCm** | **`Qwen4-35B-A3B` (`UD-IQ4_NL`)** | **45 a 65** | **43,5 s / 0,25 s** | **26,7 GB VRAM + 11,5 GB RAM** | **100 Quality (38,1 m)** | **Campeão absoluto no Strix Halo (`-lm dio`)** |
| **AMD Strix Halo (64 GB VRAM + GTT)** | `Strata v0.2.26` HIP | `Qwen4-35B-A3B` (`Balanced.strata`) | 43 a 44 | 100,5 s / 101,7 s | 30,1 GB VRAM + 11,5 GB RAM | 100 Quality (55,7 m) | Bom acima de 100k ctx, lento no prefill/cache |
| **AMD Strix Halo (64 GB VRAM + GTT)** | `Strata HIP` | `Qwen3.8` (`IQ3_S` / `Q2_0`) | 47 a 65 | 114 a 126 s | 42 a 58 GB VRAM | 100 Quality | Superado pelo Qwen 4 em 2,9x no prefill |
| **AMD Strix Halo (64 GB VRAM + GTT)** | `Strata 0.1.67` HIP | `Inkling 2 Mini` (`SQ-20`) | 14 a 25 | 51,1 s | 22,1 GB VRAM | 100 Quality (6,2 m) | Loop triplo sofre na banda LPDDR5X |
| **GPUs de 24 GB (RTX 4090 / 3090 / 7900 XTX)** | **`llama.cpp` mainline** | **`Qwen4-35B-A3B` (`UD-IQ4_XS`)** | ~130+ (c/ MTP) | Rápido + Cache LCP | ~21 a 24 GB VRAM + Engram SSD | Topo <50B p/ agentes | **Melhor p/ agentes em 24 GB (ou Strata `Ultra` p/ chat)** |
| **GPUs de 24 GB (RTX 4090 / 3090)** | `Strata v0.2.26` | `Qwen4-35B-A3B` (`Ultra` 28 GB / `Balanced`) | Rápido (offload leve) | Médio (s/ rollback LCP) | 24 GB VRAM elástica + RAM | 97,6% concordância BF16 | Ótima opção para rodar o pacote `Ultra` via offload elástico |
| **GPUs de 12 a 16 GB (RTX 5080 / Série 40 / Série 30)** | **`llama.cpp` vs `Strata v0.2.26`** | `UD-IQ3_XXS` (`llama.cpp`) ou `Balanced` (`Strata`) | ~95 a 127 (`llama.cpp`) | `llama.cpp` vence em agentes | 12 a 16 GB VRAM + RAM/SSD | `Balanced` preserva 4,85 bpw | **`llama.cpp` p/ OpenCode; `Strata` p/ rodar 4 bits c/ RAM** |
| **Mac Apple Silicon (32 a 128 GB unif.)** | **`llama.cpp` Metal / MLX** | **`Qwen4-35B-A3B` (`UD-IQ4` / `MLX-4bit`)** | ~69 a 119 (M5 Max) | Rápido em unif. | ~24 a 36 GB unificados | Empate de qualidade c/ GGUF | **`llama.cpp` p/ MTP + Visão; MLX p/ texto puro** |

## Conclusão: qual é a melhor opção para cada ambiente hoje?

Olhando a matriz completa acima, a recomendação final por ambiente fica direta e sem rodeios:

* **RTX 5090 (32 GB VRAM):** vá de **`Qwen4-35B-A3B UD-IQ4_NL` no `llama.cpp` mainline**. Como o modelo já cabe inteiro na VRAM, o offload do Strata fica ocioso; o `llama.cpp` cravou **`99,9 / 100`** no `benchmark-v3`, bateu o Strata `v0.2.26` de ponta a ponta (2,9x no prefill, 1,5x no decode e cache LCP imune a chamadas paralelas), devolveu **42 GB de RAM** ao sistema e já assumiu como **meu container oficial na porta `8080` com Visão e 256K de contexto (~204 tok/s)**. Se quiser velocidade bruta instantânea (`2,1 s` de TTFT e até `346 tok/s`) sem Engram no SSD, mantenha o **Inkling 2 Mini no Basalt `v0.5.7`** ao lado.
* **AMD Strix Halo (64 GB+ de memória unificada):** vá também de **`Qwen4-35B-A3B UD-IQ4_NL` no `llama.cpp` compilado com ROCm (`gfx1151` e `-lm dio`)**. Ele enterrou tanto o prefill lento do Qwen 3.8 quanto o decode amarrado do Inkling 2 Mini e o cache sem *rollback* do Strata `v0.2.26`.
* **Placas de 24 GB (RTX 4090, RTX 3090, RX 7900 XTX):** para agentes de código como o OpenCode, prefira o **`Qwen4-35B-A3B UD-IQ4_XS` no `llama.cpp`** pelo cache LCP e MTP; se o uso for chat direto e você tiver 32 GB+ de RAM sobrando, o **Strata `v0.2.26`** vira uma opção interessante para rodar o pacote `Ultra.strata` (`28 GB`, `97,6%` fiel ao BF16) com VRAM elástica.
* **RTX 5080 (16 GB) e GPUs Série 40 / Série 30 de 12 a 16 GB (4080, 4070, 3080, 3060):** aqui o **Strata `v0.2.26`** volta a ter papel claro, permitindo rodar o `Balanced.strata` de 4,85 bits em placas onde ele estoura a VRAM, paginando apenas os especialistas frios pela RAM do PC sem apelar para 2 bits; já para sessões longas de agentes com múltiplas chamadas paralelas, o **`llama.cpp` com `UD-IQ3_XXS`** (3 bits) ainda leva vantagem até o Strata corrigir o *rollback* de cache.
* **Macs Apple Silicon de 32 GB+:** vá de **`Qwen4-35B-A3B` no `llama.cpp` (Metal)** quando quiser MTP + Visão, ou **`MLX-4bit`** para fluxos leves só de texto, deixando o **Inkling 2 Mini** para máquinas de 24 a 32 GB onde você queira um único arquivo de ~20 GB.

Quando o Basalt lançar seu motor nativo para os pacotes `.basalt` do Qwen 4 com kernels NVFP4/GSQ e cache de prefixo completo, vale rodar mais uma rodada na 5090 para ver até onde os tokens por segundo chegam. Até lá, é revigorante ver o bom e velho `llama.cpp` vencendo motores customizados com folga no dia do lançamento. Todos os relatórios brutos, logs e configs estão abertos no [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark).
