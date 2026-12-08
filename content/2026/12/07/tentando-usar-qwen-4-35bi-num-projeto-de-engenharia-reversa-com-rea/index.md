---
title: "Tentando usar Qwen 4 35Bi num projeto de engenharia reversa com REA"
date: '2026-12-07T14:00:00-03:00'
slug: tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea
translationKey: tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea
description: "Deixei o Qwen4-35B-A3B 48 horas portando Streets of Rage 3 pra Godot na RTX 5090. Ele não inventou nada, mas só entregou algo visível depois que o Opus montou uma fila de prioridades. Pequeno executa, frontier planeja."
tags:
- modelos-locais
- agentes-de-codigo
- retrocomputacao
draft: false
---

Na semana passada eu testei o [**Qwen4-35B-A3B** no meu benchmark de modelos open source](/2026/12/04/llm-open-source-benchmark-qwen-4-35b-o-novo-campeao/) e ele virou o novo titular da minha RTX 5090. Fez `99,9` de `100` no `benchmark-v3`, gabaritou os 36 testes escondidos do *hard canary* nas três rodadas e cabe inteiro nos 32 GB da placa com `llama.cpp` puro, sem precisar de Strata nem Basalt.

O tamanho chama atenção: são 35 bilhões de parâmetros no total e só **3 bilhões ativos por token**, contra os 125 bilhões do **Qwen3.8 Flash-Next** que reinava antes. E mesmo assim ele empatou ou passou o antecessor, e também ficou na frente do [**Inkling 2 Mini**](/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/) que eu tinha acabado de analisar.

Só que, como eu sempre repito, benchmark é simples demais. São tarefas de minutos, com começo, meio e fim bem definidos. O que eu queria saber é como esse modelo se comporta num projeto de verdade, que leva dias, onde ele precisa decidir sozinho o que fazer em seguida.

Então coloquei o Qwen 4 pra fazer engenharia reversa de um jogo de Mega Drive.

## O projeto: desdobrar um clássico numa Godot legível

Quem leu o meu artigo sobre [como fazer recomp de jogos com REA](/2026/12/01/como-fazer-recomp-de-jogos-com-rea/) já conhece o [rea-godot-streets-of-rage-2](https://github.com/akitaonrails/rea-godot-streets-of-rage-2).

A ideia é um pouco diferente de um recomp tradicional, que traduz um binário velho num binário novo. Eu queria **desdobrar** o jogo original num projeto Godot 4 simples e legível. Os gráficos, paletas, mapas e tabelas saem da ROM pra arquivos que qualquer um abre e edita (`.png`, `.json`, `.tres`). A lógica do jogo vira GDScript organizado em classes com nome de gente, em vez de um mar de registradores do Motorola 68000.

Eu vejo isso como material de estudo. Um estudante de game design abre o projeto no editor e enxerga como um clássico de 1992 funciona por dentro, com a estrutura exposta.

![Quatro telas do projeto rea-godot-streets-of-rage-2 rodando na Godot 4.7: tela título, seleção de personagens, Round 1 Downtown e Round 2 Bridge](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/sor2-godot-grid.png)

### Como o SoR2 ficou organizado

O SoR2 foi feito no **Antigravity**, com o **Gemini 4 Carbon** e o **Gemini 4 Neon** se revezando. Vale olhar o resultado, porque ele é o gabarito do que eu esperava do SoR3:

- `tools/`: extratores em Python que leem a ROM e geram os assets. Um deles reimplementa o descompressor original da ROM e converte as paletas do Mega Drive usando a curva real do conversor analógico do console.
- `assets/`: mais de 1.600 PNGs de sprites, paletas e fases, além de JSONs com velocidades, hitboxes e as tabelas de personalidade dos inimigos.
- `src/entities/player_fighter.gd`: os 4 heróis numa única máquina de estados (`IDLE`, `WALK`, `JUMP`, `GRAB_FRONT`, `THROW`, `KNOCKDOWN` e por aí vai), com o buffer de input que detecta o `→→B` do Blitz.
- `src/entities/ai/`: as 21 classes de inimigos e chefes espelhando a tabela de saltos da ROM, incluindo o gerador pseudoaleatório original de 7 instruções do 68000.
- `src/combat/combat_resolver.gd`: a resolução de golpes inteira em 93 linhas. Sobreposição nos 3 eixos, *hitstop*, knockdown em golpe aéreo, *friendly fire* de 25%.

> Pra quem quer aprender game design, ler 93 linhas de GDScript que reproduzem o combate de *Streets of Rage 2* rende mais do que ler mil páginas sobre "game feel".

Esse projeto também teve os seus problemas. Nas primeiras 33 horas o Antigravity **inventou** comportamento: resumiu a engine inteira em 14 KB de Markdown, programou em cima do resumo e escreveu testes que conferiam os próprios valores inventados. Eu contei essa história em detalhe no artigo do REA.

A correção veio com um conjunto de travas anti-drift: um **oráculo** (o emulador `genesis_plus_gx` rodando a ROM original e gravando a RAM frame a frame), um linter que proíbe física genérica da engine e RNG do host, e testes que só valem se compararem com o oráculo. Com isso no lugar, a reconstrução estrita do SoR2 saiu numa única tarde, em uns 6 commits.

## SoR3 com Qwen 4: a configuração

Depois de tudo que aprendi no SoR2, resolvi repetir o mesmo plano com o *Streets of Rage 3* (a versão DX, um ROM hack de 3 MB), só que rodando 100% local. Como o repositório é privado e fica no meu Gitea, vou chamar de SoR3 daqui pra frente.

A configuração:

- **Modelo**: `Qwen4-35B-A3B` em `UD-IQ4_NL`, servido pelo `llama.cpp` na RTX 5090, com a janela de contexto depois aumentada pra 360 mil tokens.
- **Harness**: OpenCode, rodando dentro do meu `ai-memory run` (o sistema de memória entre agentes que eu uso em todos os projetos).
- **Instruções**: o mesmo `AGENTS.md` anti-drift que nasceu do SoR2, com as mesmas regras de oráculo, extração literal e proibição de chute.
- **Supervisor**: o **Claude Opus 5.5**, rodando num repositório separado de pesquisa. Ele escreveu as instruções iniciais e mandou pro Qwen pela caixa de entrada do ai-memory.

O primeiro prompt que eu digitei no OpenCode foi só *"confira sua caixa de entrada do ai-memory, pegue as mensagens e siga elas, você deve ter 2 mensagens com instruções"*. O resto era com ele.

## Fase A: 24 horas de arqueologia

O Qwen 4 seguiu as regras anti-drift à risca. Não inventou constante nenhuma, não colou endereço da ROM em cima de código chutado, não escreveu teste que confere a si mesmo. Quando descobriu que uma afirmação dele estava errada, retirou em público no próprio registro em vez de apagar escondido.

O problema foi o que ele escolheu fazer com essa disciplina toda. Cada rotina que ele dissecava revelava outras chamadas, tabelas desconhecidas e "quebra-cabeças", e cada um deles virava o próximo item da lista. Depois de 24 horas ele estava mapeando:

- o código de boot e a sequência de menus e *attract mode*;
- os roteadores de transição entre fases;
- a fila de comandos de DMA do chip de vídeo;
- funções auxiliares de cópia de memória e um hash em `$FFFF00`.

Nada disso é necessário pra desenhar uma fase ou mover um personagem. O resultado depois de um dia inteiro: 16 commits, **0,6% dos bytes da ROM** catalogados e **nada na Godot**. Nem uma paleta, nem um tile, nem uma cena.

> O SoR2 com modelo frontier saiu do trilho **inventando**. O SoR3 com modelo pequeno obedeceu todas as regras e **não entregou nada**.

### Ele para sozinho

O segundo comportamento foi o que mais me irritou. Depois de praticamente todo commit, o Qwen 4 encerrava o turno com um resumo do tipo *"Sessão concluída... Próximos passos..."* e ficava esperando. O OpenCode não faz nada até um humano digitar alguma coisa, e uma dessas paradas durante a madrugada custou umas 8 horas.

As minhas mensagens nesse período mostram a escalada:

- *"siga em frente rumo ao objetivo 1:1 seguindo nossas instruções iniciais"*
- *"quero que você pare de pausar. Não quero interagir, a menos que seja uma pergunta difícil que só eu posso responder."*
- *"pare de perguntar, o jogo não está completo, então você está falhando. vá em frente até terminar sem me perguntar nada"*
- *"se você não terminou, continue"*

Os pedidos diminuíram as paradas sem acabar com elas. É como o modelo se comporta depois de um commit, e prompt nenhum muda isso por completo.

### Outros desvios

Tem mais coisa no relatório do Opus:

- **Abandonou o REA em 20 minutos.** Abriu a ROM com o endereço de entrada errado (`0x206` em vez de `0x0`, o que desloca a imagem inteira), concluiu que o REA não funcionava e escreveu o próprio disassembler em Python. Pra piorar, o `pacman` tinha atualizado o Ghidra pra 12.2 naquele mesmo dia, e o REA só aceita a 12.1.
- **Inchaço de contexto.** Foram 25 compactações nas primeiras 24 horas. Os arquivos de "memória" dele cresceram até um `STATUS.md` de 53 KB e um script Python de 96 KB com todo o registro como literal, editado mais de 200 vezes. Cada recomeço relia tudo isso e queimava o contexto que disparava a compactação seguinte.
- **Ferramenta pro lado.** Em vez de extrair assets, ele construiu um renderizador do chip de vídeo do Mega Drive, pixel a pixel, em Python e GDScript. Serve pra verificação, mas é código de emulador, e ele colocou em `src/` como se fosse a camada de apresentação do jogo.

## A intervenção: uma fila de tarefas

Na tarde do segundo dia eu pedi pro Opus auditar a sessão e montar uma correção de rota. Ele mandou duas mensagens pela caixa de entrada do ai-memory, e eu só disse pro Qwen: *"pegue as mensagens da sua caixa de entrada do ai-memory e use como instruções prioritárias pra continuar esse trabalho"*.

O núcleo da correção é uma **fila ordenada pelo dono**, montada como fatia vertical:

1. Paletas da fase 1.
2. Tiles da fase 1.
3. Mapas da fase 1.
4. Sprite do jogador 1.
5. Uma cena `main.tscn` visível.
6. Jogador andando em *lockstep* com o emulador.
7. Pulo, golpes, e depois a primeira onda de inimigos.

Junto vieram as regras de execução:

- **Sempre o item do topo.** Nunca reordenar. Itens novos só no fim, seguindo um padrão fixo de expansão.
- **Estacionamento.** Toda pista ou quebra-cabeça vira uma linha em `docs/PARKING.md` e só é trabalhado se bloquear o item atual.
- **Teste de relevância** antes de qualquer disassembly: *"qual item da fila isso desbloqueia?"* Se nenhum, vai pro estacionamento.
- **Timebox.** Três commits sem o gate andar: registra o desconhecido, deixa um teste falhando que nomeia o buraco e segue pro próximo.
- **Commit é checkpoint.** Nada de resumo no fim do turno. Perguntas que só o dono responde vão pra `docs/QUESTIONS.md`, e o trabalho continua.
- **Higiene de contexto.** `STATUS.md` com no máximo 120 linhas, registros longos em arquivos separados, e depois de compactar só reler o essencial.
- **Receita do REA** com o endereço de entrada certo, mais o que ele faz bem (navegação e referências cruzadas) e o que fica pro disassembler testado.

Pra resolver as paradas, entrou o `/goal` nativo do OpenCode. Quando um turno termina, um revisor decide se o objetivo foi cumprido e, se não foi, manda sozinho um *"continue trabalhando rumo ao objetivo ativo"*. A solução pro problema das paradas teve que vir do harness.

### O resultado imediato

Em poucas horas o Qwen 4 começou a fechar um item da fila por commit, cada um com um gate exato contra o emulador:

| Item | Tempo | Gate |
|---|---|---|
| Q0 faxina (`STATUS.md` de 488 pra 65 linhas) | ~10 min | regeneração idêntica byte a byte |
| Q1 paletas da fase 1 | ~20 min | 64/64 bytes iguais à CRAM do emulador |
| Q2 tiles da fase 1 | ~1 h | 12.000 bytes iguais à VRAM do emulador |
| Q3 mapas da fase 1 | ~2,5 h | 0 pixel de diferença em 5 frames |
| Q4 sprite do jogador 1 | ~1,2 h | comandos de sprite 1:1 em 4 frames |
| Q5 cena visível | ~0,5 h | cena igual ao emulador, menos os objetos excluídos |

Em seis horas ele saiu de zero pra uma cena na Godot com a fase 1 e o Axel parado no meio. Nas 24 horas anteriores, nada.

## Fase B: e ele desviou de novo

O item seguinte era o Q6, o primeiro de lógica de jogo de verdade: o jogador parado e andando nas 8 direções, frame a frame igual ao emulador.

Ele fez a primeira parte (gravar os traces) e comitou às 21h15. Aí, durante a noite, decidiu descobrir por que um inimigo acerta o jogador em alguns dos traces. Isso é escopo do Q8, a primeira onda de inimigos. Ele chegou a compilar um emulador instrumentado em `/tmp` pra rastrear o golpe.

O commit seguinte só veio às 11h01 da manhã, e era só documentação. No meio do caminho o `llama-server` ainda travou por umas 5 horas e precisou ser reiniciado. No fim o Qwen tomou a decisão certa (cortou os traces antes do golpe e estacionou a pergunta), mas a noite já tinha ido.

O timebox falhou por um motivo simples: **ele contava commits, e o agente parou de comitar**. Uma regra de "três commits sem progresso" nunca dispara se não sai commit nenhum.

### O segundo ajuste

O Opus mandou uma terceira mensagem, e eu disse pro Qwen *"confira sua caixa de entrada do ai-memory, tem instruções novas pra ajustar seu fluxo"*. Os ajustes:

- **Timebox conta tempo também**: 3 commits **ou** umas 3 horas sem commit, o que vier primeiro. E todo sub-passo que passa no teste ganha o próprio commit.
- **Direto pra GDScript.** No Q6 ele tinha escrito um modelo completo da lógica do jogador em Python (uns 100 KB) antes de portar pra GDScript, ou seja, escreveu a lógica do jogo duas vezes. Python fica só pra emulador e extratores.
- **Nome de arquivo por papel.** `q6b_wram.gd` vira `src/core/wram.gd`. Nome de item da fila não pertence a código de produção.
- **Emulador instrumentado dentro do repositório**, em vez de largado em `/tmp`.

Ele aplicou tudo em uns 40 minutos, fechou o Q6 e fez o pulo (Q7a) em umas 3 horas, de novo batendo frame a frame com o emulador. Foi aí que eu parei.

![Linha do tempo das 48 horas de commits do SoR3 no Qwen 4: fase A sem fila, com 16 commits de arqueologia e nada na Godot, e fase B com a fila do Opus, com itens Q0 a Q7a, um buraco noturno fora do escopo e o ajuste de rota](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/qwen-4-rea/sor3-timeline-pt.png)

## O que ficou pronto

Rodei todos os gates de novo na minha máquina antes de escrever isto:

- **Linter anti-drift**: 0 violações.
- **Suíte Godot**: 25 de 25 testes passando.
- **Lockstep contra o emulador**: 11 de 11 traces com 0 divergência, cada um conferindo 9 campos por frame (estado, posição, profundidade, altura, direção, animação).

O que está ali está certo, porque o Qwen 4 é preciso. Só falta o resto do jogo.

![Cena main.tscn do SoR3 renderizada pela Godot 4.7: fase 1 com o Axel parado, montada a partir dos tiles, paletas e sprite extraídos da ROM](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/qwen-4-rea/sor3-godot-stage1.png)

A cena acima é a `main.tscn` renderizada pela Godot. Tiles, paletas, mapa e sprite saíram da ROM por extratores e batem com o emulador. Só que o Axel é uma pose estática, e a câmera anda seguindo uma posição gravada do emulador. **Não tem como jogar.** Toda a verificação roda replays de input gravado a partir de snapshots da RAM do emulador, e nenhum item da fila pedia uma fatia jogável.

Os traces também são curtos: entre 2 e 7 segundos de jogo cada. Andar e pular estão provados. Golpe, agarrão, inimigo, chefe, som e menu ainda não existem.

### O editor reclama

Quando eu abri o projeto no editor da Godot pra tirar screenshot, apareceu isto:

![Editor da Godot 4.7 abrindo o main.tscn do SoR3 com avisos de nós com nomes duplicados (plane_a, camera, screen_space, plane_b, plane_b_priority) e a árvore de cena mostrando plane_a2 e camera2](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/qwen-4-rea/sor3-godot-editor.png)

O `main.tscn` instancia a cena da fase e depois **declara de novo** os nós que já existem dentro dela (`plane_a`, `camera`, `plane_b`), como nós novos com o mesmo nome. A Godot renomeia os duplicados pra `plane_a2` e `camera2`. A renderização headless sai certa porque os duplicados se sobrepõem, então nenhum teste pegou. Mas é exatamente o tipo de coisa que confunde o estudante que abre o projeto no editor, que era o objetivo do projeto inteiro.

O Qwen tentou usar o `godot-mcp` (o editor aberto, que eu deixei rodando pra ele), mas o servidor MCP estava com um bug de `asyncio`. Ele anotou isso em `QUESTIONS.md`, verificou tudo pela linha de comando e seguiu em frente. Atitude correta, mas o resultado é que ninguém olhou a cena no editor.

### Os números

| | SoR2 (Gemini 4, ~2 dias) | SoR3 (Qwen 4, 48 h) |
|---|---:|---:|
| GDScript em `src/` | 6.456 linhas | 3.767 linhas |
| Python em `tools/` | 3.722 linhas | 8.519 linhas |
| Fases jogáveis | 8 | 0 |
| Traces de lockstep contra o emulador | 6 | 11 |

O SoR3 tem mais traces, mas todos cobrem o jogador 1 parado, andando e pulando. Os 6 do SoR2 cobrem os 4 heróis, combate contra a primeira onda e a sequência de agarrão, salto sobre o ombro e arremesso.

O SoR3 também tem mais do que o dobro de ferramental do que de jogo. Parte disso é legítimo (oráculo, extratores, instrumentação do emulador), parte é o modelo Python duplicado do Q6 e o renderizador de vídeo que ele construiu na fase A.

### Por que eu cancelei

Medindo o ritmo da fase B, o Qwen 4 leva de 3 a 5 horas por mecânica do jogador quando fica no escopo. A projeção do Opus:

- moveset completo do jogador na fase 1: mais 1,5 a 2,5 dias;
- primeira onda e os primeiros tipos de inimigo: mais 1 a 2 dias;
- fase 1 completa com chefe: mais 2 a 4 dias;
- as 7 fases, uns 20 tipos de inimigo, uns 10 chefes e os outros personagens: mais 2 a 4 semanas;
- som (Z80 + YM2612), menus, HUD e final: provavelmente mais 1 a 2 semanas.

Somando, são de **3 a 6 semanas de máquina ligada**, umas 20 horas por dia, com as partes mais difíceis ainda pela frente. Eu não vou esperar isso. Pra comparar, a reconstrução estrita do SoR2 com as mesmas travas saiu numa tarde.

## O que um modelo pequeno precisa pra não se perder

O padrão é conhecido. Um [estudo sobre *goal drift* em agentes](https://arxiv.org/abs/2505.02709) mostra que todos os modelos avaliados desviam do objetivo em alguma medida, e que o desvio acompanha a tendência crescente de imitar padrões à medida que o contexto enche. Cada passo parece razoável, e a soma leva pra longe. Foi exatamente a arqueologia da fase A.

Juntando o que funcionou no SoR3, esta é a lista do que eu colocaria em qualquer `AGENTS.md` pra modelo pequeno em tarefa longa:

- **Plano fora da cabeça do modelo.** Uma fila em arquivo, ordenada por um humano ou por um modelo maior, relida depois de toda compactação. A lista de "próximos passos" que o próprio modelo escreve não serve de plano.
- **Prioridade por entrega.** A fila precisa ser uma fatia vertical que produz algo visível cedo. "Mapear 100% das rotinas" vira um fim em si mesmo.
- **Estacionamento explícito.** Toda curiosidade vira uma linha num arquivo e fica lá.
- **Gate externo por item.** Cada item termina num teste de passa/não passa contra algo que o modelo não controla (no caso, o emulador).
- **Timebox por tempo e por commit.** Só commit não basta, porque o agente para de comitar justamente quando está perdido.
- **Continuação forçada pelo harness.** O `/goal` do OpenCode ou equivalente. Prompt pedindo pra não parar não resolve.
- **Orçamento de contexto.** Arquivos de estado curtos, registros longos separados, grep em vez de reler tudo.
- **Uma fatia jogável cedo na fila.** Sem isso, ele pode passar centenas de traces sem nunca produzir algo que uma pessoa consiga usar.
- **Limite de *thinking* e de saída no servidor**, mais um supervisor de processo. Foi o que faltou pra evitar as 5 horas de `llama-server` travado (detalho a configuração exata logo abaixo).

Em formato de instrução, a parte central fica mais ou menos assim (em inglês, como eu mando pros agentes):

```text
Work queue: always work the top unchecked item in docs/QUEUE.md. Never reorder.
Append new items only at the END, following the expansion pattern.

Every lead, puzzle or uncarved callee goes to docs/PARKING.md as ONE line.
Never work a parking item unless it blocks the current item's gate.

Before any disassembly, answer: "Which queue item's gate does this unblock?"
If none, park it.

Timebox: 3 commits OR ~3 hours without a commit, whichever comes first.
Then record the unknown, leave a FAILING test naming the gap, move on.

A commit is a checkpoint, not a stopping point. Never end a turn with a
summary or "next steps". Owner-only questions go to docs/QUESTIONS.md.
```

> Regra anti-drift sem ordem de prioridade e sem orçamento de parada só troca um problema pelo outro. O frontier com "nunca chute" ainda entrega e às vezes desvia. O modelo pequeno com "nunca chute" fica verificando pra sempre.

### "E se aumentar o *reasoning effort*?" Por que pensar mais chega a atrapalhar

Depois que fechei o post-mortem, surgiu uma dúvida óbvia: será que o Qwen 4 rodou num nível baixo ou médio de raciocínio por padrão, e subir o `reasoning_effort` pro máximo resolveria a falta de direção no SoR3? Fui abrir o `tokenizer.chat_template` embutido dentro do próprio GGUF (`Qwen4-35B-A3B-UD-IQ4_NL`) e os logs de slots do `llama-server` pra conferir.

Apareceram três surpresas imediatas:

1. **O padrão do Qwen 4 já é `high`.** Quando o OpenCode omite o campo `reasoning_effort`, o template Jinja injeta `Reasoning effort is set to high.` em todo turno. Tanto os `99,9 / 100` do benchmark quanto as 48 horas inteiras do SoR3 **já rodaram em `high`**.
2. **O nível `"medium"` nem existe.** O template aceita apenas `off`, `low`, `high` e `xhigh`; qualquer cliente configurado para mandar `"medium"` ou `"max"` toma erro HTTP 400 na validação do `llama-server`.
3. **Subir para `xhigh` (ou deixar `high` sem teto) piora sessões longas.** Sem `--reasoning-budget` definido (`-1` ilimitado por padrão), turnos difíceis espiralam para mais de **20.920 tokens de `<think>`** numa única resposta (mais de 2 minutos pensando seguido), comendo a janela de saída de `32.768` tokens do OpenCode até truncar a chamada de ferramenta ou prender o agente em loops vazios de repetição.

Na engenharia reversa 1:1, colocar o modelo pra "pensar mais" ajuda em problemas locais fechados e atrapalha no planejamento aberto:

| Tipo de tarefa | Efeito de `high` / `xhigh` | Motivo prático |
|---|---|---|
| **Aritmética de instrução e sinal** (`jb` vs `jl`, M68k `bls` vs `ble`, ponto fixo `16.16`, `addr ^ 1`) | **Reduz bugs locais em 15% a 25%** | Conferir bits e flags passo a passo aproveita bem o rascunho explícito no `<think>`. |
| **Codecs binários e formatos de tabela** (LZ em nibbles, mapas do VDP, ponteiros) | **Melhora acerto de primeira** | Explica por que o Qwen 4 acertou paletas CRAM, 12.000 bytes de tiles e pulo na primeira tentativa commitada. |
| **Isolar divergência pontual no oráculo** (*"Frame 43 deu estado `0x00` em vez de `0x1C`"*) | **Onde o `xhigh` brilha** | Espaço de busca estreito com critério objetivo de falso ou verdadeiro. |
| **Evitar simplificação inventada** (falha inicial do SoR2) | **Zero efeito sem oráculo** | Sem teste diferencial falhando, pensar mais só gera uma justificativa mais bonita pra unificar 21 inimigos numa função genérica. |
| **Priorização e ritmo de longo prazo** (falha do SoR3) | **Aumenta o desgaste de contexto** | Um MoE de `3B` ativos continua cavando pistas em profundidade sem `QUEUE.md`, queimando contexto 3 a 4 vezes mais rápido (84 compactações em 48 h). |

Tem ainda um efeito colateral direto na **VRAM e na qualidade do KV cache** numa GPU de 32 GB. Quando você estica o contexto pra 360 mil ou 380 mil tokens tentando absorver montanhas de `<think>` sem teto, sobra pouca margem na RTX 5090 (`~2,2 GiB` livres no pico) e você acaba empurrado para quantizar o KV cache em **4 bits (`q4_0`)**. Em engenharia reversa, `q4_0` no KV cache degrada a precisão justamente em cima de endereços hexadecimais parecidos (`0x004DCE` vs `0x004DE8`, offsets em `$FFF100`) ao longo da sessão, além de disputar memória de vídeo quando o editor da Godot 4 ou um renderizador Vulkan roda aberto na mesma placa.

Com isso medido, ajustei a minha pilha local (`llama.cpp` + OpenCode) na direção oposta à de simplesmente "subir o esforço":

- **Teto explícito de raciocínio (`--reasoning-budget`):** travei em `12288` tokens no perfil diário e `16384` no perfil de engenharia reversa, com mensagem automática de fechamento. Turnos normais (500 a 4.000 tokens de `<think>`) seguem intactos, e qualquer espiral fecha o `</think>` a tempo de sobrar `16K a 20K` tokens limpos pra chamada de ferramenta.
- **Menos janela bruta, KV cache mais preciso (`q8_0` em `192K`):** como 30 das 40 camadas do Qwen 4 são *Gated DeltaNet* lineares (estado recorrente fixo) e só 10 usam *Sparse Attention*, manter `192K` de contexto com **KV cache de 8 bits (`q8_0`)** gasta menos de `1,5 GiB`, preserva cada endereço hexadecimal sem perda e deixa **`~4,5+ GiB` de VRAM livres** na RTX 5090 pra rodar a Godot 4 ao lado sem aperto (com `temp = 0.7` e `image-min-tokens = 1024` para o Qwen-VL enxergar capturas `320x224` no nível do pixel).
- **Esforço por etapa no OpenCode:** expus apenas as variantes válidas (`off`, `low`, `high` e `xhigh`), usando **`low`** pra varredura mecânica de arquivos e inventário de símbolos, mantendo **`high` com teto** nos itens normais da fila e guardando o **`xhigh`** exclusivamente pra quando um frame específico diverge do oráculo de hardware.

## Minha opinião: frontier planeja, modelo pequeno executa

Na prática, o Qwen 4 precisou de um **supervisor**. O modelo local barato fez o trabalho braçal, e um modelo mais forte apareceu a cada poucas horas pra pegar o desvio. Cada auditoria do Opus encontrou alguma coisa que valia corrigir: a fila, a versão do Ghidra, o uso do `godot-mcp`, o timebox, o modelo Python duplicado.

Pra desenvolvimento de software, a minha recomendação continua a mesma: use um modelo frontier (Claude, Codex, Antigravity, ZCode) e deixe ele decidir sozinho quando pensar fundo e quando delegar trabalho mecânico pra subagentes mais baratos. As ferramentas já fazem essa divisão. Montar à mão uma orquestração de modelo grande com modelo pequeno local, hoje, sai mais caro em tempo de supervisão do que economiza em token.

Existe um caso onde essa arquitetura começa a fazer sentido: empresas com regra dura de compliance, que não podem mandar dados pra fora. Pense num escritório de advocacia que precisa analisar milhares de documentos. É muito trabalho mecânico, e alguém precisa orquestrar com cérebro.

Uma configuração possível:

- **Orquestrador**: um modelo aberto grande como o **DeepSeek V4.1 Flash**, num pod próprio de [4x B300 na Runpod](/2026/10/22/llm-benchmark-v4-open-source-que-so-cabe-em-4x-b300/). Ele monta a fila, define o critério de cada item e revisa o resultado.
- **Executores**: várias instâncias do **Qwen 4** em RTX 5090 alugadas, cada uma pegando itens estreitos e bem definidos da fila, com verificação objetiva no fim.

Isso pode funcionar bem o bastante pra se justificar num ambiente sob a **LGPD** aqui ou a **GDPR** na Europa, onde mandar documento de cliente pra API de terceiro é problema. Repare que é exatamente o desenho que o SoR3 acabou tendo: o Opus fazendo o papel do orquestrador, o Qwen fazendo o papel do executor.

Pra quem desenvolve software sem esse tipo de restrição, eu ainda não acho que valha o trabalho. O Qwen 4 é o melhor modelo local que eu já rodei na 5090, é preciso, segue regra direitinho e não inventa nada. Mas ele não sabe o que é importante, e descobrir isso continua sendo o trabalho mais difícil.
