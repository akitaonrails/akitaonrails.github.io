---
title: "Minha Retrospectiva 2026: IA como se não houvesse amanhã"
date: '2026-12-20T12:00:00-03:00'
slug: minha-retrospectiva-2026-ia-como-se-nao-houvesse-amanha
translationKey: minha-retrospectiva-2026-ia-como-se-nao-houvesse-amanha
description: "Balanço dos meus 165 posts e 15 mil commits em 2026: a maratona com agentes, o platô da curva S, Gemini 4 e Muse Glimmer 1.5 no topo, meus projetos, livro gratuito e volta ao sabático em 2027."
tags:
- pessoal
- inteligencia-artificial
- agentes-de-codigo
- open-source
draft: false
---

Se eu precisasse resumir o meu 2026 em uma imagem só, seria o gráfico de contribuições do meu GitHub hoje de manhã: **15.079 contribuições nos últimos doze meses**, com quase todos os quadradinhos verdes de fevereiro até dezembro e **165 artigos publicados** aqui no blog (todos em português e inglês, no ano em que o site completou [20 anos no ar e ganhou tradução completa do acervo](/2026/04/09/20-anos-de-blog-o-ano-em-que-a-ia-finalmente-me-deixou-traduzir-tudo/)).

![Gráfico de atividade do GitHub de Fabio Akita em dezembro de 2026 mostrando 15.079 contribuições no último ano e 630 commits em 44 repositórios só em dezembro](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/github-contributions-2026.png)

A virada aconteceu num intervalo de onze dias no fim de novembro de 2025, quando a OpenAI soltou o GPT-5.1 junto com um Codex CLI maduro e a Anthropic lançou o Claude Opus 4.5 com um Claude Code estável em tarefas longas. Em janeiro de 2026 ficou claro para mim que os agentes de código tinham finalmente atingido um pico de maturidade prática. Resolvi pausar todo o resto e entrar numa maratona em tempo integral para descobrir até onde um único engenheiro sênior conseguiria ir programando com agentes o dia inteiro.

Como publiquei volume demais neste ano e muita gente se perdeu no meio da enxurrada, organizei esta retrospectiva por categorias. Assim fica fácil voltar aos textos, projetos e números que realmente importam.

## A maratona de agentes, metodologia, skills e adoção pelo mercado

De fevereiro a maio rodei mais de 500 horas seguidas construindo software real no terminal, sem vídeo editado de dez minutos. Saíram editores desktop, serviços em Rails e Rust, ferramentas de segurança, port de código legado de Python para Crystal e sistemas em produção, com acertos e tombos documentados na hora em que aconteceram:

* [Vibe Code: Fiz um Editor de Markdown do zero com Claude Code (FrankMD Parte 1)](/2026/02/01/vibe-code-fiz-um-editor-de-markdown-do-zero-com-claude-code-frankmd-part-1/) e [Parte 2](/2026/02/01/vibe-code-fiz-um-editor-de-markdown-do-zero-com-claude-code-frankmd-parte-2/): o protótipo que parecia pronto em uma hora e meia e exigiu trinta horas de engenharia para virar aplicativo de verdade.
* [Do Zero à Pós-Produção em 1 Semana: bastidores do The M.Akita Chronicles](/2026/02/20/do-zero-a-pos-producao-em-1-semana-como-usar-ia-em-projetos-de-verdade-bastidores-do-the-m-akita-chronicles/) e [Software Nunca Está 'Pronto': por que one-shot prompt é mito](/2026/03/01/software-nunca-esta-pronto-4-projetos-a-vida-pos-deploy-e-por-que-one-shot-prompt-e-mito/): a vida real depois do primeiro deploy.
* [Meu primeiro fracasso com Vibe Code e como consertei (Frank Yomik)](/2026/03/05/meu-primeiro-fracasso-com-vibe-code-e-como-consertei-frank-yomik/): quando deixar o agente escolher a arquitetura sozinho gera código impossível de manter.
* [Terminando Minha Maratona de IA: Sucesso ou Fracasso?](/2026/05/14/terminando-maratona-ia-sucesso-ou-fracasso/): o balanço formal dos primeiros 24 projetos (que na prática nunca parou e fechou dezembro passando de **65 repositórios próprios** e cerca de **1,8 milhão de linhas úteis** de código).

### Clean code, metodologia de programação e minhas skills

A lição central da maratona foi perceber que **programar com agentes exige mais disciplina de engenharia clássica do que programar na mão**. Em código bagunçado e sem testes, o agente copia os maus hábitos existentes e multiplica a dívida técnica por dez. Batizei o meu método de *Agile Vibe Coding*, que no fundo é Extreme Programming (XP) clássico com pareamento de máquina: TDD rigoroso, integração contínua a cada commit, refatoração constante e escopo fechado.

![Diagrama da engenharia do Agile Vibe Coding em 2026 mostrando os três pilares de operação (ai-jail, ai-memory e ai-usagebar com ghpending) e a esteira de manutenção em quatro fases dentro do repositório my-skills](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-workflow-pt.png)

Quando comecei a receber centenas de pull requests e issues da comunidade, transformei cada cicatriz operacional em instruções versionadas dentro do repositório público [akitaonrails/my-skills](https://github.com/akitaonrails/my-skills), distribuídas por *symlinks* para Claude Code, Codex, OpenCode, Kimi e Antigravity. Se você quer revisar a base técnica dessa metodologia, volte nestes textos:

* [VS Code é o novo Cartão Perfurado](/2026/04/11/vs-code-e-o-novo-cartao-perfurado/), [Como falar com o Claude Code efetivamente](/2026/04/15/como-falar-com-o-claude-code-efetivamente/) e [Clean Code pra Agentes de IA](/2026/04/20/clean-code-para-agentes-de-ia/): como estruturar repositórios, `AGENTS.md` e especificações objetivas.
* [RAG Está Morto? Contexto Longo, Grep e o Fim do Vector DB Obrigatório](/2026/04/06/rag-esta-morto-contexto-longo/): por que busca lexical e janela longa mataram 90% das arquiteturas complexas de RAG em código.
* [Hot take: Harness, Loop Engineering, Graph Engineering são Bullshit](/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-sao-bullshit/) e [Por que coisas como TypeSafe IA não me interessam](/2026/09/16/por-que-coisas-como-typesafe-ia-nao-me-interessam/): menos burocracia de framework da moda e mais testes verificáveis.
* [Falando um pouco sobre minhas Skills de IA](/2026/09/17/falando-um-pouco-sobre-minhas-skills-de-ia/) e [Boas práticas de projetos de código aberto com LLM](/2026/05/30/boas-praticas-projetos-codigo-aberto-llm-o-minimo/): a esteira completa (`pr-audit`, `iss-audit`, `github-resolution`, `pr-post-audit` e `release`) separando julgamento de execução e tratando todo PR externo como dado hostil contra *prompt injection*.
* [Adicionando segurança de verdade nos seus apps GUI de Linux vibecoded](/2026/11/06/adicionando-seguranca-de-verdade-nos-seus-apps-gui-linux-vibecoded/) e [Checando segurança de seus web apps com ARTEX](/2026/12/03/checando-seguranca-de-seus-web-apps-com-artex/): endurecimento real depois que o código compila.
* [Reescrevi meu Frank Mega, de Rails pra Rust/Topcoat](/2026/12/10/reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat/) e [Frank Mega, de Ruby on Rails a Rust/Topcoat: Lições Aprendidas](/2026/12/20/frank-mega-de-ruby-on-rails-a-rust-topcoat-licoes-aprendidas/): como guiar agentes para usar bibliotecas maduras da comunidade sem reinventar a roda e por que migração séria nunca é *big bang*.

### Carreira e adoção pelo mercado

No mercado corporativo, passei o ano batendo de frente tanto com o pânico de que "acabaram os programadores" quanto com a ilusão de executivos comprando licenças de IA sem arrumar processos quebrados. A IA funciona como espelho: dá um ganho real de cinco a dez vezes para o sênior que sabe definir restrições e acelera o desastre na mão de quem terceiriza o próprio raciocínio.

* [RANT: IA acabou com os programadores?](/2026/02/08/rant-ia-acabou-com-programadores/) e [RANT: o Akita abriu as pernas pra IA??](/2026/02/24/rant-o-akita-abriu-as-pernas-pra-ia/): por que usar a ferramenta todo dia convive perfeitamente com desmontar o hype em volta dela.
* [37 dias de Imersão em Vibe Coding: Conclusão quanto a Modelos de Negócio](/2026/03/05/37-dias-de-imersão-em-vibe-coding-conclusão-quanto-a-modelos-de-negócio/) e [Parem de inventar desculpas e façam mais deploy!](/2026/09/22/parem-de-inventar-desculpas-e-facam-mais-deploy-a-premissa-mudou/): quando codar e errar ficam baratos, vence quem testa hipóteses em produção rápido.
* [Por que LLMs vão falhar na Sua Empresa?](/2026/06/24/por-que-llms-vao-falhar-na-sua-empresa/): o gargalo corporativo sempre foi falta de especificação clara, testes automatizados e autonomia técnica.
* [Os Limites das LLMs: Boas em reproduzir o que existe. Caras pro que não existe](/2026/09/28/llms-sao-boas-em-reproduzir-o-que-existe-e-coisas-novas/) e [LLMs + Agentes = competente o suficiente](/2026/10/12/llms-agentes-competente-o-suficiente/): mais de 80% das contribuições do GitHub são privadas, e modelos brilham copiando padrões públicos enquanto queimam fortunas quando falta oráculo barato fora da distribuição de treino.

> Modelo de IA é alugado e vira commodity em meses; o processo de engenharia, os testes e o julgamento técnico continuam sendo seus.

## Testando a hipótese da curva S: o teto das LLMs e os benchmarks que valem hoje

Desde o primeiro trimestre eu queria testar com dados próprios uma hipótese simples: **a evolução das LLMs segue uma curva S clássica e estava encostando no platô**, longe daquele crescimento exponencial infinito prometido nos slides de captação de Wall Street. Gastei milhares de dólares do meu bolso e montei duas suítes abertas ([llm-coding-benchmark](https://github.com/akitaonrails/llm-coding-benchmark) e [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark)) para medir dezenas de modelos sob condições idênticas.

![Slide da palestra na Gambiconf 2026 no repositório tropicalruby-2026 ilustrando a curva S da corrida de treino das LLMs, com aceleração em 2022 e retorno decrescente acentuado a partir de 2024](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/slide-scurve-pt.png)

Os números confirmaram a curva S em cheio. O grande salto de raciocínio bruto veio lá atrás em 2024; em 2025 a indústria barateou a conta com MoE e *prompt caching*; e em 2026 colocou tudo dentro de agentes enquanto espremia otimizações de engenharia (`NVFP4`, `Looped MoE`, `MTP`, `DFlash-2` e *tiering* de memória). Como refiz minha metodologia várias vezes à medida que os modelos saturavam as provas antigas, **ignore todos os meus posts de benchmark do primeiro semestre**: eles cumpriram seu papel histórico e ficaram obsoletos. Abaixo estão apenas os benchmarks atuais que continuam valendo como referência.

### Modelos comerciais de fronteira: empate no topo e o destaque do Google Gemini 4

Na reta final do ano, a qualidade de código cotidiano entre os modelos comerciais de ponta convergiu de vez. Na suíte de vigilância de sete sprints com 14 sabotagens silenciosas e na construção completa de uma aplicação Rails com 14 requisitos, a briga deixou de ser "quem consegue programar" e virou **custo real de cache, velocidade e cota**.

![Placar do LLM Benchmark v5 no fim de 2026 mostrando os modelos comerciais aprovados de primeira com variação de 95 vezes no custo real de API e o destaque do Gemini 4 Neon como escolha diária](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-commercial-llms-pt.png)

| Modelo Comercial | Vigilância v4 (14 sabotagens) | App Rails v5 (0 nudges) | Tempo no v5 | Papel prático no fim de 2026 |
| --- | ---: | ---: | ---: | --- |
| **GPT-6 Luna** (OpenAI) | 95,5 | **US$ 0,15** | 19,4 min | Fronteira ultrabarata (entrega enxuta) |
| **GPT-6.1 Terra** (OpenAI) | 96,8 | **US$ 0,50** | **7,4 min** | Mais rápido de todos, ótimo custo-benefício |
| **Gemini 4 Hydrogen** (Google) | Tier A | **US$ 1,89** | 16,2 min | Intermediário rápido e equilibrado |
| **GPT-6.2 Sol** (OpenAI) | ~97,0 | **US$ 2,02** | 25,3 min | Reserva sólido para trabalho diário |
| **Claude Sonnet 5.5** (Anthropic) | 88,0 | **US$ 2,14** | 15,7 min | Ótimo em features, pede revisão em segurança |
| **Gemini 4 Neon** (Google) | Tier A | **US$ 3,10** | 24,1 min | **Meu titular diário** (enxuto, 14 arqs de teste) |
| **Gemini 4 Argon** (Google) | **100,0** (40/40) | OAuth / Pro | 114 min (v4) | Gabaritou todas as sabotagens sem ajuda |
| **Claude Opus 5.5** (Anthropic) | **100,0** | **US$ 5,73** | 19,7 min | Pesado confiável para auditoria e arquitetura |
| **Claude Fable 5.2** (Anthropic) | Tier A | **US$ 12,96** | 35,0 min | Caro demais pelo custo de escrita de cache |
| **Grok 4.7** (xAI) | 83,5 | **US$ 14,19** | 87,4 min | 95x mais caro que o Luna para o mesmo app |

A grande surpresa comercial do fim de 2026 foi a virada do **Google Gemini**. Depois de passar boa parte do ano correndo atrás de Claude e Codex em fluxos de agente, o Google fechou dezembro brilhando: o **Gemini 4 Argon** cravou nota máxima pegando todas as 14 sabotagens sozinho no Benchmark v4, enquanto o **Nano Banana 3** disparou na geração de imagens.

No meu uso diário, o **Gemini 4 Neon** virou o modelo titular pela combinação de economia de tokens, suíte de testes completa e cota generosa no plano de vinte dólares. Para consultar os dados completos da frente comercial:

* [Novo LLM Benchmark v4: Parte 1](/2026/09/15/novo-llm-benchmark-v4-retestando-todos-llms-parte-1/), [Parte 2](/2026/09/15/novo-llm-benchmark-v4-retestando-todos-llms-parte-2/) e a [rodada final com Gemini 4 Argon, GPT-6.1 Terra e Muse Wonder](/2026/10/28/llm-benchmark-v4-gemini-4-argon-gpt-sol-6-1-terra-kimi-k3-1-pro-claude-sonnet-5-5/).
* [LLM Benchmark v5: Quanto Custa ser Competente o Suficiente?](/2026/11/20/llm-benchmark-v5-quanto-custa-ser-competente-o-suficiente/): todos os 16 modelos aprovados de primeira, variação de **95 vezes no preço** e a prova de que *prompt caching* e verbosidade mandam mais na fatura do que preço de tabela.
* [Existem Linguagens Melhores pra programar com LLMs?](/2026/10/11/existem-linguagens-melhores-pra-programar-com-llms/): 112 execuções em sete linguagens mostrando que uma suíte de testes pública pesa muito mais do que tipagem estática.

### Modelos open-weight locais: a quebra do monopólio chinês e o Muse Glimmer 1.5

Na frente *open-weight*, a transformação ao longo de 2026 foi ainda mais radical. Em abril, quase nenhum modelo local sobrevivia a um loop real de ferramentas na minha RTX 5090; em outubro, motores novos como **Strata** e **Basalt** colocaram modelos abertos no Tier A paginando memória na RAM; e em dezembro terminamos o ano com modelos rodando **100% dentro dos 32 GB de VRAM** acima de `300 tok/s` e gabaritando nossa suíte adversarial `benchmark-v3` de 18 tarefas em quatro linguagens.

![Infográfico da evolução dos modelos open-weight locais na RTX 5090 em 2026 desde os primeiros testes em abril até o pódio final liderado pelo Muse Glimmer 1.5 da Meta em dezembro](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-openweight-evolution-pt.png)

| Modelo Local (RTX 5090 32 GB) | Engine / Quantização | Nota `v3` (18 tarefas) | Tempo Total | Offload RAM | Melhor uso prático hoje |
| --- | --- | ---: | ---: | ---: | --- |
| **Muse Glimmer 1.5 30B** (Meta) | Basalt `v0.10` (`NVFP4` + `DFlash-2`) | **100,0** (`99,96`) | **30,7 min** | **0 GB** | **Novo titular na 5090** (e `Q4_K` em 24 GB) |
| **Qwen4-35B-A3B** (Alibaba) | `llama.cpp` (`UD-IQ4_NL` + MTP) | **99,9** (`99,87`) | 63,0 min | 11,5 GB `mmap` | Titular testado no AMD Strix Halo (ROCm) |
| **Looped Qwen3.8** (`T=2`) | Strata (`IQ3_S` + Loop Adapter) | **99,3** | 56,1 min | ~42 GB | Estudo de *tiering* VRAM + DDR5 |
| **Inkling 2 Mini 26.4B** (TML) | Basalt (`NVFP4-MX8`) | **94,3** | 34,1 min | **0 GB** | **Melhor opção enxuta para GPUs de 16 GB** |

Melhor do que a nota redonda foi ver o ecossistema *open-weight* sair do monopólio chinês bem na virada do ano. Depois de meses dependendo quase exclusivamente de Qwen, DeepSeek, GLM e Kimi, vimos a americana Thinking Machines Lab (de Mira Murati) entregar o ótimo **Inkling 2 Mini**, a europeia Mistral lançar o **Mistral 5 Nano** e a Amazon abrir os pesos gigantes do **Ergo-1.0**.

Ontem mesmo, a **Meta** retomou a coroa local com o **Muse Glimmer 1.5** sob licença **Apache 2.0** limpa, dobrando a velocidade do Qwen 4 com 61% menos tokens e três a quatro vezes mais fôlego antes de compactar contexto. Os artigos essenciais desta trilha são:

* [LLM Benchmark v4: meu time cabe em 4x B300/H200?](/2026/10/22/llm-benchmark-v4-can-my-team-fit-in-a-4x-b300-h200/), [O veredito de open source até out/2026](/2026/10/22/llm-benchmark-v4-o-veredito-de-open-source-ate-out-2026/) e o [benchmark experimental para contadores e advogados](/2026/10/27/llm-benchmark-para-contadores-e-advogados-experimental/): por que alugar GPUs grandes na nuvem só fecha a conta acima de uns 30 devs simultâneos ou sob exigência pesada de compliance (LGPD e GDPR).
* [Novo competidor do Qwen 3.8 27bi: Inkling 2 Mini](/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/) e [LLM Open Source Benchmark: Qwen 4 35B, o novo campeão](/2026/12/04/llm-open-source-benchmark-qwen-4-35b-o-novo-campeao/): a chegada dos modelos compactos de altíssimo nível na RTX 5090.
* [Tentando usar Qwen 4 35Bi num projeto de engenharia reversa com REA](/2026/12/07/tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea/) e [Orchestrando com Claude/GPT e delegando pra Qwen 4 35bi: Vale a pena?](/2026/12/15/orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena/): onde mostramos o limite de longo horizonte dos modelos locais menores e o ganho de pareá-los com um orquestrador *frontier*.
* [Muse Glimmer 1.5: o novo topo dos Open Weight locais](/2026/12/19/muse-glimmer-1-5-o-novo-topo-dos-open-weight-locais/): a análise completa do novo campeão local da Meta e como configurar na sua placa.

## Os dramas do mercado de IA e por que não podemos virar reféns

Quando a tecnologia bate no teto da curva S e os laboratórios precisam justificar avaliações acima de um trilhão de dólares, o vácuo técnico é preenchido por teatro político, lobby regulatório e contabilidade criativa. Em 2026 acompanhamos um festival surreal de novelas corporativas que pareciam roteiro exagerado da série *Silicon Valley*.

![Painel em grade 2x2 resumindo os quatro grandes dramas corporativos da IA em 2026: o lobby regulatório e pânico criptográfico de Dario Amodei, as provas matemáticas por força bruta guiada, os escândalos e acordos circulares de Jensen Huang e a resposta via modelos open-weight](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-ai-dramas-pt.png)

Tivemos o complexo messiânico de Dario Amodei tentando emplacar cartel regulatório e isenção antitruste logo na estreia do IPO de **US$ 1,5 trilhão da Anthropic (`ANT`)**, vendendo susto de "auto-melhoria recursiva" que qualquer engenheiro encerra desligando o disjuntor do cluster. Na mesma sequência vieram matemáticos furiosos com anúncios apressados de provas formais obtidas na marra com bilhões de tokens em Navier-Stokes e na Hipótese de Riemann, seguidos por uma semana irresponsável de boatos sobre quebra de RSA e curvas elípticas que derrubou o Bitcoin sem que uma única chave real tivesse caído.

Do lado do silício, o roteiro foi igualmente absurdo: Jensen Huang saiu e voltou ao cargo de CEO da Nvidia em onze dias no meio de escândalos extraconjugais e investigações sobre desvio bilionário de GPUs via Singapura e Malásia. Tudo isso sustentado por mais de US$ 100 bilhões em financiamentos circulares com *neoclouds* e coroado pela tentativa de comprar a Hugging Face por quase US$ 13 bilhões.

Para entender os bastidores técnicos e financeiros por trás de cada uma dessas novelas:

* [Você é um idiota se acredita nas propagandas enganosas da OpenAI, Anthropic, NVIDIA](/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/): anatomia do marketing do medo e das demissões coreografadas com assessoria de imprensa.
* [Entendendo a suposta prova da hipótese de Riemann](/2026/11/25/entendendo-a-suposta-prova-da-hipotese-de-riemann/): o que há de verdade (e de lixo gerado por força bruta guiada) nas 17,4 milhões de linhas de Lean 4.
* [Por que eu não gosto do Jensen Huang](/2026/11/25/por-que-eu-nao-gosto-do-jensen-huang/): os casos corporativos, o contrabando de chips filmado pela Gamers Nexus, a regra do BIS (`15 C.F.R. § 744.24`), a matemática dos investimentos circulares e o monopólio fechado do CUDA.
* [Como Dario ameaça o mundo pra conseguir seu controle](/2026/12/07/como-dario-ameaca-o-mundo-pra-conseguir-seu-controle/): por que força bruta em teoremas tem zero correlação com quebrar criptografia moderna, a autópsia das 6.089 peças de Lego feita por Vitalik Buterin e o uso da segurança nacional como refém regulatório.
* [O código fonte do Claude Code vazou](/2026/03/31/codigo-fonte-do-claude-code-vazou-o-que-achamos-dentro/) e [Entendendo IA Watermark da Anthropic](/2026/08/16/entendendo-ia-watermark-da-anthropic/): o que existe de fato debaixo do capô quando a cortina de fumaça cai.

> Essa concentração de poder explica por que dediquei tanto tempo aos modelos *open-weight* em 2026: enquanto houver pesos Apache 2.0 rodando 100% na nossa própria máquina, nenhum CEO com complexo de salvador consegue trancar a computação mundial atrás de uma catraca regulatória.

## Meus projetos open source favoritos do ano

Entre as dezenas de repositórios que criei em 2026 (incluindo toda a família experimental **Frank**, do [FrankMD](https://github.com/akitaonrails/FrankMD) com quase 600 estrelas e o [Frank Sherlock](https://github.com/akitaonrails/FrankSherlock) até os recentes [Frank Media Generation](/2026/12/09/frank-media-generation-fiz-um-mini-nano-banana-self-hosted/) e [Frank Mega em Rust/Topcoat](/2026/12/10/reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat/) com suas [lições aprendidas na v2.1](/2026/12/20/frank-mega-de-ruby-on-rails-a-rust-topcoat-licoes-aprendidas/)), quatro frentes viraram ferramentas permanentes da minha rotina e ganharam vida própria com a comunidade.

### 1. ai-memory ([aimemory.sh](https://aimemory.sh/pt-br/))

O [ai-memory](https://github.com/akitaonrails/ai-memory) nasceu para resolver a amnésia entre sessões e o *lock-in* de fornecedor nos agentes de código ([história da criação aqui](/2026/05/23/criei-sistema-memoria-agentes-codigo-ai-memory/) e [arquitetura 2.0 para times aqui](/2026/09/02/ai-memory-2-0-melhor-sistema-memoria-agentes-e-times/)). É um único binário em Rust sob licença MIT que mantém uma wiki local em Markdown puro versionada em Git, filtrando segredos, compactando notas frias sem apagar o histórico e entregando contexto via MCP para qualquer agente: acabou a cota do Claude, você abre o Gemini ou o Codex na mesma pasta e continua do exato parágrafo onde parou.

![Página inicial do site aimemory.sh em português destacando memória compartilhada em Markdown puro entre diferentes agentes de código](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-aimemory-pt.png)

O projeto explodiu além de qualquer expectativa minha: fechamos dezembro na versão `v3.7.5` com **mais de 17 mil estrelas no GitHub**, mais de 1.360 forks, **240 contribuidores**, quase **1.800 pull requests mergeados** e quase mil issues fechadas.

![Mosaico de avatares dos contribuidores da comunidade open source do projeto ai-memory no GitHub](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/aimemory-contributors-grid.png)

### 2. ai-jail ([aijail.io](https://aijail.io/pt-br/))

Para deixar um agente trabalhar sem pedir confirmação a cada comando de terminal e proteger minhas chaves SSH contra um `rm -rf` ou um servidor MCP malicioso ([como detalhei neste guia de proteção](/2026/07/11/como-me-precaver-pros-meus-agentes-nao-apagarem-minhas-coisas/)), construí o [ai-jail](https://github.com/akitaonrails/ai-jail) ([post original aqui](/2026/03/01/ai-jail-sandbox-para-agentes-de-ia-de-shell-script-a-ferramenta-real/)).

Ele levanta uma cerca de kernel (`bubblewrap` no Linux e `sandbox-exec` no macOS) em volta do harness inteiro, mantendo apenas o diretório do projeto gravável e escondendo o resto do `/home`, `.env` e credenciais, com uma interface TUI guiada para configurar permissões sem decorar flags. O repositório chegou à versão `v3.10.0` com **quase 1.600 estrelas**, **56 contribuidores** e cerca de **300 PRs e issues resolvidos**.

![Página oficial do projeto aijail.io apresentando o sandbox de sistema operacional para agentes de código no Linux e macOS](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-aijail-pt.png)

![Interface TUI interativa do ai-jail extraída do README do repositório mostrando presets de segurança, bloqueio de SSH e comando pronto para execução](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/aijail-tui-readme.png)

### 3. ai-usagebar ([ailair.akitaonrails.com/pt-br/ai-usagebar](https://ailair.akitaonrails.com/pt-br/ai-usagebar/))

Quem alterna entre várias assinaturas de IA precisa enxergar qual janela de 5 horas ou cota semanal está prestes a estourar antes de travar no meio de uma refatoração. O [ai-usagebar](https://github.com/akitaonrails/ai-usagebar) ([post de lançamento aqui](/2026/05/24/criei-widget-waybar-omarchy-monitorar-uso-llms-ai-usagebar/)) começou como um widget simples em Rust para a barra do Omarchy e, graças a **124 contribuidores**, **489 PRs mergeados** e **841 estrelas** até a versão `v1.61.0`, hoje monitora **38 provedores de IA** com painéis nativos para Omarchy Quattro, Waybar, TUI, GNOME, KDE Plasma 6, bandeja do macOS e Windows, trabalhando em dupla na minha mesa com o [ghpending](/2026/05/23/criei-cli-pra-checar-pendencias-github-ghpending/).

![Página do ai-usagebar no portal Akita's AI Lair ilustrando o monitoramento de cotas de planos de IA na barra superior](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-aiusagebar-pt.png)

![Painel nativo do ai-usagebar no Omarchy Quattro extraído do README oficial exibindo consumo de sessão, cota semanal e contadores de reset](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/aiusagebar-quattro-readme.png)

### 4. O fenômeno REA e 14 launchers para mais de 40 jogos clássicos

No segundo semestre, o projeto aberto [**REA (Reverse Engineer Anything)**](https://github.com/morluto/rea) tomou o mundo da engenharia de assalto, ultrapassando a marca insana de **505 mil estrelas no GitHub** e mais de 120 mil forks ao conectar desmontadores, decompiladores e análise binária diretamente aos agentes de código.

![Interface de desmontagem e análise binária automatizada pelo REA no Hopper extraída do README do repositório morluto/rea](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/rea-hopper-readme.png)

Usei o REA como bancada extrema para testar limites reais de agentes fora de CRUD web ([desmistificando o hype sobre o fim da Adobe](/2026/10/13/engenharia-reversa-com-ia-a-adobe-morreu/) e [explicando como funciona recompilação estática 1:1](/2026/12/01/como-fazer-recomp-de-jogos-com-rea/)). Dessa brincadeira saíram uma reconstrução single-player de *Colin McRae Rally* (1998) com cerca de **230 mil linhas de Rust** e mais de 3 mil testes ([rea-colin-mcrae-recomp](https://github.com/akitaonrails/rea-colin-mcrae-recomp)), o meu container idempotente [distrobox-gaming](https://github.com/akitaonrails/distrobox-gaming) e o menu de tela cheia [omarchy-games-menu](https://github.com/akitaonrails/omarchy-games-menu).

Logo depois extraí o framework [rea-launcher-sdk](https://github.com/akitaonrails/rea-launcher-sdk) ([bastidores aqui](/2026/11/02/criando-um-framework-para-ia-com-ia-rea-launcher-sdk/)) e construí **14 launchers `rea-*` que consertam 42 jogos clássicos** de PC e arcade ([veja a história completa dos jogos de corrida aqui](/2026/11/02/consertei-varios-jogos-de-corrida-antigos-usando-ia/)), trazendo 4K, *widescreen* real, *force feedback* e execução limpa no Linux sem distribuir um único byte proprietário dos jogos originais. Todos eles estão organizados na [página de Games do meu AI Lair](https://ailair.akitaonrails.com/pt-br/games/).

![Página de Games do Akita's AI Lair mostrando os launchers criados com REA para clássicos como Rad Mobile, trilogia Screamer e Colin McRae Rally](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-games-pt.png)

![Grade em tela cheia do omarchy-games-menu extraída do README do projeto reunindo recomps, emuladores e ports organizados por capa](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/omarchy-games-menu-readme.jpg)

## Akita's AI Lair: consolidando todo o meu conteúdo de IA num lugar só

Blog em ordem cronológica funciona bem para quem me acompanha toda semana, e funciona mal para quem caiu de paraquedas tentando entender IA sem cair em papo de vendedor. Por isso construí e publiquei neste ano o [**Akita's AI Lair**](https://ailair.akitaonrails.com/pt-br/) (traduzido em seis idiomas, com código aberto em [akitaonrails/ai-toolkit-web](https://github.com/akitaonrails/ai-toolkit-web)), desenhado como o mapa de uma Feira Mundial dos anos 1960 em torno da Praça 42.

![Página inicial do portal Akita's AI Lair em português apresentando as ferramentas open source, o livro gratuito e o fluxo de trabalho com agentes](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-home-pt.png)

Em vez de despejar jargão de terminal na cara do visitante, o site abre com trilhas diretas para cada perfil de leitor:

* **Para empresas, gestores e céticos de hype:** ensaios visuais completos com fontes primárias explicando [Por que AGI não importa](https://ailair.akitaonrails.com/pt-br/agi/) (incluindo o mapa das conexões financeiras do movimento *doomer* e o custo real das provas matemáticas) e [Os limites das LLMs](https://ailair.akitaonrails.com/pt-br/limits/).
* **Para estudantes e programadores em início de carreira:** a página dedicada [IA e estudantes](https://ailair.akitaonrails.com/pt-br/students/), mostrando com dados de mercado e pesquisas acadêmicas por que eu posso fazer *vibe coding* depois de trinta anos de estrada e por que pular a fase de escrever código na mão destrói a formação de um júnior.
* **Para desenvolvedores:** páginas vivas documentando [meu workflow diário](https://ailair.akitaonrails.com/pt-br/workflow/), [meu setup no Omarchy](https://ailair.akitaonrails.com/pt-br/setup/), a vitrine dos [projetos Frank](https://ailair.akitaonrails.com/pt-br/frank/) e todas as ferramentas CLI.

![Mapa ilustrado da Praça 42 no Akita's AI Lair conectando a Torre do Livro, Salão das Opiniões, Oficina, Salão das Máquinas, Torre de Transmissão, Casa da Imprensa e Fliperama](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-map-pt.png)

Também montei a [página de Podcasts e Palestras](https://ailair.akitaonrails.com/pt-br/podcasts/), onde concentrei todas as conversas longas de quatro a cinco horas que gravei em 2026 (Flow Podcast, Inteligência Ltda, Fernando Ulrich, entrevista no SBT News e palestras), acompanhadas dos **cortes curtos e shorts** para quem quer ir direto a um tópico específico. Se você conhece um colega ansioso com o emprego, um estudante perdido ou um diretor comprando promessa mágica de consultoria, **compartilhe essas páginas e esses cortes com eles**.

![Página de Podcasts e Palestras do Akita's AI Lair reunindo aparições na TV, conversas longas completas e atalhos para os cortes do Flow](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-podcasts-pt.png)

## Meu livro publicado: Competente o Suficiente

Com laboratórios de bolso fundo gastando bilhões para espalhar fantasia utópica numa semana e terror apocalíptico na seguinte, senti que precisava deixar um registro fechado, revisado de ponta a ponta e acessível para qualquer pessoa, mesmo quem nunca escreveu uma linha de código. Assim nasceu o meu livro [***Competente o Suficiente: Um ano colocando a inteligência artificial à prova, sem medo e sem propaganda***](https://ailair.akitaonrails.com/pt-br/book/) (*Competent Enough* na edição em inglês).

![Página oficial do livro Competente o Suficiente no Akita's AI Lair exibindo a capa 3D da versão 1.1.1, botões gratuitos de EPUB e PDF e link de compra impressa a preço de custo na UICLAP](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-book-pt.png)

O livro passa de **500 páginas** na edição impressa (versão `1.1.1`), reorganizando oito meses de experimentos reais em 22 capítulos divididos em cinco partes, dez apêndices, glossário de 146 termos, 320 referências bibliográficas e 55 figuras com acessibilidade completa, tudo montado numa pipeline auditada com Quarto, Typst e Pandoc que documentei no [artigo de bastidores da publicação](/2026/10/13/auto-publiquei-meu-proprio-livro-ebook-competente-o-suficiente/) e abri em [akitaonrails/ai-book-2026](https://github.com/akitaonrails/ai-book-2026). Ele abre a caixa-preta das LLMs sem fórmulas matemáticas, mostra o que elas realmente entregam, separa engenharia real de pensamento mágico e explica onde moram os tetos técnicos da tecnologia.

**Eu tenho lucro zero com este livro.** Os arquivos digitais (**EPUB e PDF**, além do leitor online direto no navegador) são **100% gratuitos para baixar e ler para sempre**, incluindo todas as atualizações futuras, na [página oficial do livro](https://ailair.akitaonrails.com/pt-br/book/). Para quem prefere ler no papel ou dar de presente neste fim de ano, todas as edições físicas são vendidas **estritamente a preço de custo da gráfica**, sem um centavo de margem para mim:

* **No Brasil (edição impressa em português):** disponível direto pela [**UICLAP**](https://loja.uiclap.com/titulo/ua213594).
* **No exterior e Kindle:** disponível na Amazon em [**português (capa dura, brochura e Kindle)**](https://www.amazon.com/dp/B0HN94HVZH) e em [**inglês (*Competent Enough*, capa dura e Kindle)**](https://www.amazon.com/dp/B0HN85BTX2).

## Marcos nas redes, volta ao sabático em 2027 e The M.Akita Chronicles

Um termômetro claro de como o interesse por entender IA sem filtro explodiu em 2026 veio das minhas próprias redes sociais. Sem gastar um real com tráfego pago, sem patrocínio e sem dancinha de algoritmo, batemos marcas históricas de seguidores e alcance em todas as frentes: passamos de **100,7 mil seguidores no [X (@AkitaOnRails)](https://x.com/AkitaOnRails)**, batemos **110 mil seguidores no [Instagram (@akitaonrails)](https://www.instagram.com/akitaonrails/)**, tivemos recordes sucessivos de visualizações e seguidores no [**LinkedIn**](https://www.linkedin.com/in/akitaonrails/), e até o meu canal [**@Akitando no YouTube**](https://www.youtube.com/@Akitando), pausado sem vídeos novos desde 2023, ganhou milhares de novos inscritos sozinho e chegou a **577 mil inscritos**.

![Perfil oficial @AkitaOnRails no X em dezembro de 2026 registrando a marca de 100,7 mil seguidores](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/social-x.png)

![Perfil oficial @akitaonrails no Instagram em dezembro de 2026 registrando 110 mil seguidores](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/social-instagram.png)

![Canal @Akitando de Fabio Akita no YouTube alcançando 577 mil inscritos em dezembro de 2026 mesmo pausado](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/social-youtube.png)

Em 2026 eu abri uma exceção grande na minha rotina: subi em vários palcos pelo país (Tropical Ruby, TotalPass, Beyond Summit, Web Summit Rio, Canal 3 Expo e Gambiconf, com todos os decks abertos no repositório [tropicalruby-2026](https://akitaonrails.github.io/tropicalruby-2026/)) e aceitei diversos convites longos de podcasts e TV porque achei importante furar a bolha num momento de muita desinformação.

**Para 2027, a decisão está tomada: vou ficar longe dos holofotes.** Sem palestras em eventos e sem participações em podcasts; quero voltar de verdade para o meu sabático, estudando no meu canto e publicando coisas novas apenas aqui no blog e nas minhas redes sociais.

Por isso mesmo, se você quer acompanhar de perto o que estou lendo, filtrando e pesquisando toda semana, o canal principal é a minha newsletter semanal gratuita, [**The M.Akita Chronicles**](https://themakitachronicles.com) (construída do zero em seis dias no começo da maratona, [bastidores aqui](/2026/02/16/vibe-code-do-zero-a-producao-em-6-dias-the-m-akita-chronicles/)).

![Página inicial do The M.Akita Chronicles mostrando M.Akita e o robô M.Arvin com 18.397 assinantes ativos](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-makita-chronicles.png)

Já chegamos a **18.397 assinantes ativos** e **45 edições semanais** publicadas no [arquivo aberto](https://blog.themakitachronicles.com), sempre às segundas-feiras às 7h da manhã, com a minha curadoria comentada de tecnologia, código aberto, mercado e cultura geek ao lado do mau humor crônico do robô **M.Arvin**. Assine de graça em [**themakitachronicles.com**](https://themakitachronicles.com) e siga também a **versão em podcast no [Spotify](https://open.spotify.com/show/7MzG2UB7IAkC3GAwEXEIVD)**, onde além do episódio semanal da newsletter temos publicado versões narradas completas dos principais artigos aqui do blog.

Obrigado a todo mundo que leu, testou código, abriu issue, mandou pull request e debateu ideias comigo ao longo deste ano maluco. Desejo a todos um excelente Natal, um ótimo Ano Novo com a família e um 2027 cheio de projetos reais!
