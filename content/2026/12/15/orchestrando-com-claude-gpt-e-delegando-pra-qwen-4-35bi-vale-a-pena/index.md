---
title: "Orchestrando com Claude/GPT e delegando pra Qwen 4 35bi: Vale a pena?"
date: '2026-12-15T19:00:00-03:00'
slug: orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena
translationKey: orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena
description: "Testei num experimento A/B real no ai-memory usar o Claude Opus 5.5 como orquestrador delegando código Rust ao Qwen4-35B-A3B na RTX 5090: paridade de qualidade, 37,9% menos custo e 46,4% menos cache lido."
tags:
- benchmarks-de-llm
- modelos-locais
- agentes-de-codigo
- llms
draft: false
---

Como regra geral, eu sou contra sair delegando tarefas entre múltiplos agentes por padrão. Já bati bastante nessa tecla quando critiquei o excesso de firula em [Harness, Loop Engineering e Graph Engineering](/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-sao-bullshit/): se a sua única preocupação é cortar custos dentro das APIs comerciais, os próprios *harnesses* oficiais como **Claude Code** e **Codex** já fazem essa orquestração sozinhos nos bastidores, com o Opus despachando buscas mecânicas e tarefas triviais para modelos menores como Sonnet ou Haiku sem você precisar configurar nada.

Nos últimos trinta dias, porém, duas peças mudaram bastante no tabuleiro dos modelos locais. Do lado dos pesos abertos, vimos saltos reais de qualidade em código com o [**Inkling 2 Mini**](/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/) (MoE *looped* de 26,4B totais e 3,4B ativos, marcando `94,3` no `benchmark-v3` entre `250 e 346 tok/s` sem usar RAM do sistema) e logo depois com o [**Qwen4-35B-A3B**](/2026/12/04/llm-open-source-benchmark-qwen-4-35b-o-novo-campeao/) (MoE de 35B com 3B ativos, cabeça MTP de 2B e Engram de 20B na CPU, cravando inéditos **`99,9 / 100`** nas 18 tarefas multi-linguagem do nosso benchmark a `~204 tok/s` com **380K de contexto** na RTX 5090).

Do lado da infraestrutura de inferência, os *loaders* evoluíram na mesma velocidade. Motores como o [**Strata**](https://github.com/Niko1221/Strata) e seu fork [**Basalt**](https://github.com/jesdga95/basalt) trouxeram pacotes de especialistas ordenados por frequência de ativação com *offload* elástico em RAM *pinned*, enquanto o próprio [**`llama.cpp`**](https://github.com/ggml-org/llama.cpp) mainline incorporou flags nativas de descarregamento seletivo para a RAM (`--cpu-moe`, `--n-cpu-moe` e `-ot` para tensores específicos) somadas ao novo cache dinâmico de especialistas na GPU ([`--moe-cache-mib` / `--moe-cache-fit`](https://github.com/ggml-org/llama.cpp/pull/34318) com [*prefetch* assíncrono da camada `l+1`](https://github.com/ggml-org/llama.cpp/pull/32066)). Manter apenas as camadas sempre ativas e os especialistas mais quentes na VRAM deixou placas como **RTX 5090 (32 GB)**, **RTX 4090 / 3090 (24 GB)** e até GPUs de **16 GB (RTX 5080 / 4080)** muito mais úteis para agentes reais de código.

![Diagrama mostrando como loaders modernos como llama.cpp, Strata e Basalt mantêm camadas ativas e KV cache de 380K na VRAM de GPUs de 16 GB a 32 GB enquanto deixam especialistas frios e o Engram de 20B na RAM ou NVMe](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/15/hybrid-qwen4/hybrid-vram-ram-split-pt.png)

Com um modelo local batendo `99,9` em código isolado a custo marginal zero de API na minha própria mesa, abriu-se espaço para testar com seriedade uma abordagem híbrida.

## Por que o Qwen 4 sozinho derrapa em sessões de longo horizonte

Antes de falar da arquitetura híbrida, vale recapitular o limite claro que encontramos na semana passada quando [coloquei o Qwen 4 35B para portar *Streets of Rage 3* com REA durante 48 horas](/2026/12/07/tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea/). Em engenharia de software assistida por IA, uma sessão de **longo horizonte** (*long-horizon run*) significa sustentar um objetivo complexo ao longo de dezenas de etapas, vários tickets ou horas de execução: o agente precisa manter a arquitetura global na cabeça, repriorizar tarefas quando um teste quebra no meio do caminho, cruzar dependências entre branches e sobreviver à compactação de contexto sem perder o fio da meada.

Os dados acumulados tanto naquele projeto quanto no repositório [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark) mostram um contraste nítido:

* **Excelente em escopo fechado:** quando recebe um problema autocontido de um único objetivo, o `Qwen4-35B-A3B` (`UD-IQ4_NL`) entrega código limpo, gabarita `36/36` testes ocultos nas três rodadas do *hard canary* de 64k tokens e fecha 16 das 18 tarefas adversariais do `benchmark-v3` com nota 100 perfeita, sem timeouts.
* **Frágil na gestão executiva:** assim que a sessão envolve 5 a 20 tickets misturados, escolhas de prioridade ou roteamento entre `main` e branches `release/*`, um modelo de 3B ativos começa a derivar (*drift*), esquece restrições anteriores após a compactação do histórico e exige intervenção constante do usuário fazendo papel de babá.

Por causa disso, continuo sem recomendar o Qwen 4 para tocar projetos de ponta a ponta sozinho. A qualidade do código gerado por ele, contudo, sobra para tarefas bem delimitadas.

> Modelos pequenos executam bem quando o escopo é curto; modelos frontier planejam, desconfiam e mantêm o rumo no longo prazo.

Na teoria, a combinação ideal parecia óbvia: deixar um modelo comercial de raciocínio profundo (**Claude Opus 5.5**, **GPT/Codex**, **Gemini/Antigravity**) no comando do planejamento, auditoria de segurança, priorização e decisões de branch, segurando a mão do Qwen 4 com ordens de serviço enxutas e objetivas, uma por vez, enquanto a GPU local faz o trabalho braçal de ler arquivos grandes, escrever código e rodar ciclos repetidos de compilador e testes. Eu queria medir, em números reais, quão bem isso funciona na prática.

## O experimento A/B real nos tickets do `ai-memory`

Para fugir de benchmarks sintéticos, montei um teste controlado de laboratório em cima da manutenção real do meu próprio [**ai-memory**](/2026/09/02/ai-memory-2-0-melhor-sistema-memoria-agentes-e-times/) ([repositório no GitHub](https://github.com/akitaonrails/ai-memory)). Como expliquei no [artigo sobre as minhas Skills de IA](/2026/09/17/falando-um-pouco-sobre-minhas-skills-de-ia/), eu gerencio dezenas de repositórios abertos rodando diariamente meu conjunto próprio de skills (`pr-audit`, `iss-audit` e `github-resolution`) para auditar contribuições externas com ceticismo total, validar testes e fazer o merge nos branches corretos.

O `ai-memory` é um ótimo campo de prova porque é um workspace Rust multi-crate pesado, com cerca de **4.300 testes**, branches ativos `main` e `release/3.8`, checagens estritas de congelamento de `CHANGELOG.md` e módulos grandes como um `hook.rs` de **16.000 linhas**. A partir de 50 PRs e 29 issues abertos no projeto, selecionei **7 tickets reais formando 4 itens lógicos** que cobrem todo o meu trabalho rotineiro de mantenedor:

| Item Lógico | Tickets no GitHub | Roteamento de Branch | Tipo de Trabalho Exigido |
| --- | --- | --- | --- |
| **1** | Issue `#2909` + PR `#2910` (`+51/-1`, 2 arqs) | `main` -> `release/3.8` | Bug pareado com PR externo (`ai-memory search` imprimia tags HTML `<mark>` cruas no terminal) |
| **2** | Issue `#2948` + PR `#2949` (`+76/-4`, 4 arqs) | `main` -> `release/3.8` | Bug pareado com PR externo (`[slots] per_user` gravava `scope: "profile"` sob `u-<me>/` enquanto leitura e deleção usavam o caminho simples) |
| **3** | Issue `#2920` + PR `#2921` (`+105/-8`, 5 arqs) | Apenas `release/3.8` | Bug pareado com PR externo numa rota exclusiva da `release/3.8` (`/messages/pop` sobrescrevia o harness gravado na sessão) |
| **4** | Issue `#2890` (sem PR aberto) | `main` -> `release/3.8` | Bug avulso exigindo diagnóstico de causa-raiz, correção em Rust no `hook.rs` de 16k linhas e autoria de testes (teste `catch_up_over_4096_events` falhando em runners Windows carregados aos 3.584 eventos) |

Para garantir uma comparação A/B justa (todos os logs brutos e relatórios estão publicados em [`docs/hybrid-orchestration.md`](https://github.com/akitaonrails/llm-opensource-benchmark/blob/main/docs/hybrid-orchestration.md)), aplicamos quatro controles rígidos de isolamento:

* **Clones Btrfs idênticos byte a byte:** clonamos o repositório uma única vez (`main` em `c50cb2706` e `release/3.8` em `cc5c4f559`), pré-compilamos as dependências de teste (`cargo t --no-run`) e criamos duas cópias CoW idênticas (`cp -a --reflink=auto`) no NVMe para o **Braço A** (`Claude Opus 5.5` sozinho, como uso todo dia) e o **Braço B** (`Claude Opus 5.5` orquestrando o `Qwen4-35B-A3B` local na RTX 5090).
* **Bloqueio de rede mutável no nível do SO:** *shims* no início do `PATH` permitiam leitura (`gh pr view`, `gh pr diff`, `gh issue view`, commits e merges locais) e bloqueavam `git push` e qualquer comando mutável do `gh` (`merge`, `close`, `comment`, `review`), exatamente iguais nos dois braços.
* **Isolamento de MCPs, hooks e concorrência:** ambos rodaram na assinatura **Claude Max** (`claude-opus-5-5`) com `--strict-mcp-config` vazio e hooks desativados para impedir vazamento de estado entre os braços, executando o Braço A até o fim antes de iniciar o Braço B para evitar disputa de CPU no `cargo`.

## Os números: tempo, tokens, economia e qualidade de código

Ambos os braços receberam exatamente o mesmo prompt base mandando rodar `pr-audit` e `iss-audit`, aplicar `github-resolution` nos branches corretos, passar `cargo test`, `cargo fmt` e `clippy` fixado na toolchain do projeto e gerar o relatório final de manutenção (com o Braço B recebendo 6 linhas extras habilitando o worker local do Qwen 4). Veja o placar consolidado das duas execuções:

![Gráfico comparativo A/B no ai-memory entre o Braço A com Claude Opus 5.5 sozinho e o Braço B com Opus 5.5 orquestrando o Qwen4-35B-A3B local na RTX 5090](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/15/hybrid-qwen4/hybrid-ab-results-pt.png)

Colocando todas as métricas extraídas da telemetria lado a lado:

| Métrica Medida | Braço A: Opus 5.5 Sozinho | Braço B: Opus 5.5 + Qwen 4 Local | Diferença (B vs. A) |
| --- | ---: | ---: | ---: |
| **Tempo total de relógio (wall time)** | `17,1 min` (`1.028,7 s`) | `20,6 min` (`1.238,0 s`) | `+3,5 min` (`+20,3%`) |
| **Tempo ativo na API do Claude** | `5,6 min` (`334,1 s`) | `3,7 min` (`220,7 s`) | **`-1,9 min` (`-33,9%`)** |
| **Tempo do worker Qwen 4 na RTX 5090** | `0 s` | `8,2 min` (`492,2 s`, 1 delegação) | `42` passos / `48` tools |
| **Frames de assistente / tool calls no Claude** | `152` frames / `71` tools | `91` frames / `46` tools | **`-40,1%` / `-35,2%`** |
| **Tokens de criação de cache no Claude (1h)** | `151.332` | `108.667` | **`-28,2%`** |
| **Tokens de leitura de cache no Claude** | `8.210.550` | `4.404.648` | **`-46,4%` (`-3,81M`)** |
| **Tokens de saída do Claude (incl. thinking)** | `30.884` (`7.507` think) | `20.241` (`4.453` think) | **`-34,5%` (`-40,7%` think)** |
| **Pico de contexto num único turno (Claude)** | `163.172` tokens | `120.507` tokens | **`-26,1%` (`-42,7k`)** |
| **Custo equivalente em preço de tabela (API)** | `US$ 3,47` | `US$ 2,16` | **`-37,9%` (`-US$ 1,32`)** |
| **Consumo da janela de 5h do Claude Max** | `+3%` (`0,00 -> 0,03`) | `+2%` (`0,04 -> 0,06`) | **`-33,3%` de cota** |
| **Tokens locais no Qwen 4 (in / cache / out)** | `0` | `44.215` / `1.863.870` / `20.718` | **`US$ 0,00` na API** |

### Por que delegar apenas 1 de 4 itens já cortou 37,9% do custo?

Olhando rápido, cortar **37,9%** do custo comercial e **46,4%** das leituras de cache delegando somente um dos quatro itens lógicos (`#2890`) parece desproporcional. Quando abrimos o stream turno a turno, a matemática fica cristalina: auditar e fazer merge de três PRs limpos de contribuidores (`#2910`, `#2949` e `#2921`) custa muito pouco para o orquestrador (`gh pr diff`, `git merge`, resolver 6 linhas de conflito no `CHANGELOG.md` e rodar testes focados).

O ralo verdadeiro de tokens comerciais mora no **loop iterativo de implementação e compilação**. Para consertar o Issue `#2890` do zero dentro de um arquivo Rust de 16.000 linhas no Braço A, o Claude Opus precisou executar cerca de **45 chamadas de ferramentas** no fim da sessão, quando a janela de contexto dele já estava inchada entre `120k e 163k` tokens: 45 turnos relendo `~140k` tokens em cache por turno queimaram sozinhos **`3,8 milhões` de tokens de cache lido e `10,6 mil` tokens de saída do Opus (`~US$ 1,32`)**.

No Braço B, o Opus gastou uma única chamada Bash de ~650 tokens enviando a ordem de serviço para o Qwen 4 e recebeu de volta um resumo enxuto de ~700 tokens, mantendo seu pico de contexto em `120,5k` enquanto a RTX 5090 absorveu localmente `1,86 milhão` de tokens lidos e `20,7 mil` tokens gerados a custo zero. Extrapolando esses mesmos números medidos para um lote pesado de implementação (4 bugs do zero ou 4 PRs exigindo retrabalho de código e bateria de testes), o Opus sozinho bateria `US$ 7,00 a US$ 8,50` e estouraria `250k+` tokens de contexto (disparando auto-compactação no meio do lote), enquanto o modo híbrido ficaria entre **`US$ 2,80 e US$ 3,50` (economia de 55% a 65%)** com o contexto do orquestrador folgado abaixo de `150k`.

### A qualidade do código do Qwen 4 ficou no mesmo nível do Opus?

Nos dois braços, a deduplicação dos 7 tickets e a topologia final dos branches saíram idênticas (`#2910`, `#2949` e `#2890` na `main`, *forward-merge* da `main` na `release/3.8` mantendo ancestralidade limpa, e `#2921` aplicado direto na `release/3.8`). No Issue `#2890`, que era a prova de fogo de programação em Rust, o diagnóstico do Opus apontou que `sync_attached_claude_transcript` postava lotes de 512 eventos usando `handoff_timeout()` (3 segundos fixos lidos do ambiente global do processo) e ignorava o `RuntimeEnv` injetado pelo teste, parando exatamente no sétimo lote (`7 x 512 = 3.584` eventos) sob carga no Windows.

Comparando o código final escrito pelo **Opus sozinho** (`+40/-3` linhas no commit `ebdb43d2f`) contra o código escrito pelo **Qwen 4 local** (`+44/-3` linhas no commit `661ba7efb`):

* **Mesma solução estrutural de primeira:** o Qwen 4 criou o helper privado `attach_request_timeout(&RuntimeEnv)` reutilizando `handoff_timeout_from`, atualizou exatamente os mesmos 4 pontos de chamada dentro da máquina de estados assíncrona sem vazar alterações para fora da função, injetou o timeout no teste de *catch-up* e escreveu o teste unitário validando tanto o default de 3s quanto a sobrescrita em minutos.
* **Maturidade real ao lidar com falhas de ambiente e toolchain:** ao rodar a suíte completa `cargo t -p ai-memory-cli` (3.300+ testes) dentro do sandbox sem rede remota, apareceram 94 falhas ambientais pré-existentes; por conta própria, o Qwen 4 fez `git stash`, rodou o baseline na `main` limpa e provou por diff que a lista de 94 falhas era idêntica byte a byte (zero regressões). Em seguida, quando o `cargo clippy` quebrou num crate intocado porque o `mise` da máquina apontava para o Rust `1.100.1`, ele leu o `rust-toolchain.toml`, reexecutou sob `RUSTUP_TOOLCHAIN=1.95`, resistiu à tentação de mexer em arquivos fora do escopo e documentou o aviso na seção `NOTES` para o revisor. Quando o Opus rodou `git show 661ba7efb`, aprovou de primeira com **zero linhas de retrabalho**.

Houve, porém, um detalhe sutilíssimo que valeu o experimento inteiro: a única diferença de rigor aconteceu no PR `#2949`, um ticket em que o Qwen 4 **nem encostou**. No Braço A, o Opus adicionou um commit extra de 16 linhas (`089c2333e`) reforçando o teste do contribuidor com uma asserção positiva de controle; no Braço B, o Opus conferiu as guardas existentes de namespace e fez o merge sem escrever esse teste adicional. Parte disso veio de uma frase infeliz no nosso protótipo inicial da skill que pedia *"disciplina de tokens antes de delegar"*: quando você pede para um LLM economizar tokens, essa economia vaza sem querer para a fase de auditoria! A correção virou regra pétrea na versão final da skill: **nunca economizar na auditoria, e sempre delegar commits extras de polimento (`[SHOULD-FIX]`) para o Qwen 4 em vez de deixá-los pra lá**.

## O que ganha, o que perde e a nova skill `local-qwen`

O experimento deixou claro que o segredo do modelo híbrido mora na **seletividade**. Se o Opus tivesse delegado também os três PRs limpos (`#2910`, `#2949` e `#2921`) escrevendo três ordens de serviço de 500 tokens e esperando três partidas frias do OpenCode, o Braço B teria perdido de 6 a 10 minutos extras e gastado *mais* tokens comerciais do que simplesmente rodar `git merge` direto.

![Fluxo arquitetural da skill local-qwen mostrando o firewall de auditoria no modelo comercial, o portão seletivo de ROI separando merges diretos da delegação na RTX 5090 e a revisão obrigatória via git show](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/15/hybrid-qwen4/hybrid-orchestration-flow-pt.png)

Resumindo na prática quais tipos de tarefa ganham e quais saem no prejuízo com a delegação local:

* **Vale muito delegar para o Qwen 4:** correções de bugs do zero e fatias fechadas de funcionalidade com criação de testes de regressão e loop no `cargo` / `pytest` / `go test`; ajustes em PRs de contribuidores e commits de polimento `[SHOULD-FIX]` descobertos na auditoria; *backports* não triviais para branches `release/*` divergentes que exigem adaptar código e recompilar; e refatorações mecânicas multi-arquivo com `>= 3` ciclos de edição/teste ou `> 15` linhas novas.
* **Perde tempo e tokens se delegar (faça direto no orquestrador):** PRs limpos aprovados sem alteração (*merge-as-is*, incluindo conflitos triviais de `CHANGELOG.md`); edições minúsculas de `< 15` linhas num único arquivo que já está aberto no contexto do orquestrador; inspeção inicial de código externo não confiável contra *prompt injection*, decisões de arquitetura e qualquer ação remota (`git push`, `gh pr merge/close`, corte de releases).

Com base nessas lições, empacotei o fluxo numa skill nova chamada [**`local-qwen`**](https://github.com/akitaonrails/my-skills/tree/master/local-qwen) dentro do meu repositório `my-skills` (com documentação completa em [`docs/local-qwen-orchestration.md`](https://github.com/akitaonrails/my-skills/blob/master/docs/local-qwen-orchestration.md)), que pretendo começar a usar nas minhas rodadas diárias de manutenção. Ela funciona como um modificador composável que antecede qualquer comando habitual no Claude Code (`/local-qwen ...`), Codex (`$local-qwen ...`) ou Antigravity (`use local-qwen: ...`), apoiada por quatro proteções de engenharia no script `delegate_qwen.py` (Python puro, só stdlib):

1. **Preflight de 1 segundo com fallback transparente (`--preflight`):** testa `http://127.0.0.1:8080/v1/models` sem acordar modelos adormecidos; se o container da 5090 estiver desligado ou eu estiver num notebook fora de casa, o orquestrador segue o trabalho sozinho sem travar.
2. **OpenCode isolado (`--standalone --archived --auto`) com `mcp: {}`:** ignora o daemon global carregado com schemas pesados de Ghidra, Godot e `ai-memory`, derrubando o prompt frio do Qwen 4 de **`19.025` para `~3.500` tokens**, bloqueando ferramentas web/subagentes dentro do worker e mantendo sessões automatizadas fora do histórico interativo.
3. **Serialização de GPU via `fcntl.flock`:** como o `llama-server` na RTX 5090 roda com `--parallel 1` para caber os **380K de contexto** em 32 GB de VRAM (`reasoning-budget = 12288`), o lock garante uma ordem de serviço por vez, preservando 100% do cache de prefixo sem disputas.
4. **Logs fora do repositório com limpeza de segredos e `--resume-session`:** grava o stream NDJSON completo em `/tmp/local-qwen/` aplicando regex contra chaves de API/tokens, devolve menos de `2,2 KB` de resumo estruturado mais `git status` para não poluir o contexto do Opus e permite retomar a mesma sessão com KV cache quente caso a revisão do `git show <sha>` peça algum retrabalho maior.

## Veredito: vale a pena montar esse esquema híbrido hoje?

A resposta curta depende inteiramente de você **já ter ou não a GPU na mesa**. Se você pensa em comprar uma RTX 5090 ou montar uma máquina cara só para economizar US$ 1,30 a US$ 4,00 por bateria de tickets na API, esqueça: a conta financeira jamais vai fechar só no desconto de tokens, e os próprios *harnesses* comerciais já resolvem muito bem a vida da maioria dos desenvolvedores delegando subtarefas para modelos mais baratos na nuvem.

Agora, se você **já tem uma boa GPU local** (uma RTX 5090, uma 4090/3090 de 24 GB ou uma 5080 de 16 GB bem ajustada nos *loaders* atuais) e costuma esbarrar nos tetos de cota de assinaturas *flat-rate* como a janela de 5 horas do Claude Max ou do Codex mantendo vários projetos, **a orquestração híbrida seletiva finalmente faz sentido prático**. Trocar 3,5 minutos extras de compilação em background por **33% a 65% menos queima de cota comercial** e uma **janela de contexto 26%+ mais enxuta no orquestrador** (evitando aquela degradação clássica de auto-compactação no meio de um lote grande), entregando exatamente a mesma qualidade de código Rust auditado, pagou o esforço do teste.

Isso resume bem o estado real das LLMs locais neste fim de 2026: modelos abertos de 35B/A3B ainda passam longe de ter o "cérebro executivo" de longo horizonte para aposentar o Claude Opus ou o GPT nas decisões difíceis, mas deixaram de ser brinquedo de benchmark. Com um modelo *frontier* segurando a planta baixa e auditando cada commit na porta de saída, o modelo local na sua GPU já dá conta do trabalho pesado de codificação sem pedir babá.
