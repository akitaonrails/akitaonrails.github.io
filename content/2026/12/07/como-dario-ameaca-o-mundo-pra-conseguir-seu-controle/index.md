---
title: "Como Dario ameaça o mundo pra conseguir seu controle"
date: '2026-12-07T10:00:00-03:00'
slug: como-dario-ameaca-o-mundo-pra-conseguir-seu-controle
translationKey: como-dario-ameaca-o-mundo-pra-conseguir-seu-controle
description: "Opinião: com as LLMs no teto da curva S e a Anthropic defendendo US$ 1,6 trilhão na Nasdaq, o pânico sobre criptografia e o pivô com a China parecem a jogada de Dario Amodei para forçar regulação."
tags:
- inteligencia-artificial
- llms
- seguranca
- leis-e-regulacao
draft: false
---

Este artigo é um **texto de opinião**. Parte das conexões políticas, financeiras e estratégicas que traço aqui entra no terreno da especulação minha, enquanto toda a base técnica de benchmarks, prospectos da SEC, matemática, computação quântica e comunicados oficiais pode ser conferida nos links ao longo do texto.

O meu ponto de partida continua exatamente o mesmo que venho demonstrando com dados há meses: **as LLMs bateram no teto**. Quem acompanhou o meu [veredito geral do LLM Benchmark v4](/2026/10/22/llm-benchmark-v4-o-veredito-de-open-source-ate-out-2026/) viu quase 60 modelos convergindo para a mesma faixa de qualidade; no [Benchmark v5](/2026/11/20/llm-benchmark-v5-quanto-custa-ser-competente-o-suficiente/), todos os 16 modelos comerciais entregaram a mesma aplicação aprovada de primeira, variando apenas em preço e velocidade; e há poucos dias mostrei o [Qwen 4 35B rodando localmente na minha RTX 5090](/2026/12/04/llm-open-source-benchmark-qwen-4-35b-o-novo-campeao/) com `99,9 / 100` de nota.

Olhe com frieza para tudo que os grandes laboratórios lançaram neste semestre: quantizações melhores, arquiteturas esparsas, camadas em loop, cache de prefixo e cortes de latência. São ótimas otimizações de engenharia (que quase sempre trocam um pedaço de capacidade bruta por performance ou custo menor), só que zero delas representa um salto novo de inteligência capaz de empurrar a barra de qualidade para outro patamar.

Quando a curva S achata no topo e você acaba de abrir capital na bolsa precisando sustentar um *valuation* acima de **1,5 trilhão de dólares**, sobra um problema gigantesco de narrativa. E ninguém tem jogado esse xadrez político com tanta insistência quanto **Dario Amodei**, CEO da Anthropic.

![Diagrama da curva S das LLMs mostrando a corrida de treino de 2022 a 2024 seguida pelo platô de retorno decrescente e convergência em 2026](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/s-curve-llms-pt.png)

## A campanha de Dario para "frear a fronteira" e o incentivo de US$ 1,6 trilhão na Nasdaq

Faz anos que Dario Amodei cultiva com cuidado a imagem de "único adulto responsável na sala". Desde ensaios mais filosóficos como [*Machines of Loving Grace*](https://www.darioamodei.com/essay/machines-of-loving-grace) e [*The Adolescence of Technology*](https://www.darioamodei.com/essay/the-adolescence-of-technology), até os manifestos legislativos explícitos [*We Must Pace the Frontier*](https://www.darioamodei.com/post/we-must-pace-the-frontier) (setembro de 2026) e [*We Must Pace the Frontier, Part 2*](https://www.darioamodei.com/post/we-must-pace-the-frontier-part-2) (novembro de 2026), a tese dele segue uma linha reta: os laboratórios estariam avançando rápido demais e precisam desacelerar sob supervisão estatal.

![Dario Amodei, CEO da Anthropic, em conferência da TechCrunch](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/dario-photo.jpg)
*Dario Amodei, CEO da Anthropic. Foto: TechCrunch (CC BY 2.0).*

No papel, Dario pede avaliações obrigatórias antes de treinar e lançar modelos, auditores externos embutidos dentro das empresas, janelas de espera de 60 a 90 dias, uma agência reguladora aos moldes da aviação (FAA) e até uma **isenção antitruste federal** para que os líderes do setor combinem limites de velocidade entre si (chegando a anunciar uma pausa voluntária de semanas no pré-treinamento do próximo modelo da Anthropic). Na prática, qualquer veterano de mercado reconhece o efeito colateral conveniente: regulação pesada desenhada pelos líderes cria um fosso regulatório que sufoca concorrentes menores e o open source.

Agora coloque a cronologia financeira da própria Anthropic ao lado desse discurso moral. Em 19 de novembro de 2026, a Anthropic estreou na Nasdaq sob o ticker **`ANT`** no [maior IPO da história](https://www.anthropic.com/news/ipo-close), precificando a ação a **US$ 83** (`~US$ 1,5 trilhão` de *valuation* diluído) e levantando **US$ 119,5 bilhões brutos** (sendo US$ 93,5 bilhões na oferta pública e mais US$ 26 bilhões numa colocação privada simultânea comprada por NVIDIA, AMD, TSMC, Broadcom, Micron, Google e Microsoft, o clássico financiamento circular de chips).

O formulário S-1 expôs compromissos de centenas de bilhões de dólares em data centers, levando o professor **Aswath Damodaran** (o famoso "reitor de *valuation*" da NYU) a alertar que qualquer preço acima de US$ 76 a 77 já deixava margem zero para erro mesmo assumindo irreais US$ 1 trilhão de receita anual em 2036. Com o primeiro vencimento de *lock-up* marcado para **15 de dezembro de 2026** (destravando cerca de **303 milhões de ações** de *insiders*), manter o papel negociando acima de US$ 120 (`US$ 1,6 trilhão+` de valor de mercado) exige convencer Wall Street toda semana de que o modelo deles virou uma força quase sobrenatural.

### O teatro da "auto-melhoria recursiva" (RSI): basta puxar da tomada

A peça central dessa venda para investidores e políticos é a tal **auto-melhoria recursiva** (*Recursive Self-Improvement*, ou **RSI**): a ideia de ficção científica de uma IA que projeta e treina uma IA superior num ciclo explosivo fora do controle humano. Desde o texto institucional [*When AI builds itself*](https://www.anthropic.com/institute/recursive-self-improvement) (maio de 2026) até uma emenda colocada dentro do próprio [prospecto S-1 na SEC](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm) às vésperas do IPO dizendo que a empresa *"pode atingir de forma iminente nossa definição de progresso drasticamente acelerado atribuível à IA"*, a Anthropic vende a narrativa de que estamos à beira de perder o volante.

Como a pesquisadora **Julia Turc** destrinchou com precisão num vídeo excelente publicado hoje analisando as evidências públicas de RSI, essa retórica serve a três senhores ao mesmo tempo: tranquiliza a imprensa prometendo prudência, infla o múltiplo na bolsa sugerindo liderança rumo à singularidade e assusta legisladores para aprovar barreiras de entrada.

{{< youtube id="npeTPuhI454" >}}

Quando você olha os números frios levantados no vídeo em vez do marketing, a história muda de figura:

* **Retorno decrescente disfarçado de explosão (`loop gain < 1`):** concorrentes apontaram que a Anthropic multiplicou seu gasto de P&D por **5 vezes** no último ano para colher cerca de **2 vezes** de avanço. Dizer que o Claude escreve 80% do código interno mede automação de rotina; mesmo aceitando a estimativa interna da Anthropic, o ganho de retroalimentação do ciclo fica em torno de `0,6` (abaixo do limiar matemático `1,0` exigido para uma aceleração autossustentável), colhendo frutas baixas de *harness* uma única vez enquanto zero modelos sabem editar os próprios pesos ou inventar o próximo Transformer sem humanos definindo a métrica.
* **Atrito físico brutal e a falácia do "perdemos o controle":** como resumiu François Chollet, *"progresso exponencial encontra atrito exponencial"*. A demanda de *compute* de treino cresce `5x` ao ano contra apenas `2,5x` da oferta mundial de chips fabricados na TSMC, e cada ciclo de treino de fronteira leva **meses** rodando em clusters gigantescos. Falar que um laboratório "corre o risco de perder o controle" do modelo soa ridículo para qualquer engenheiro de infraestrutura: inexiste fantasma escapando pelo cabo de rede; um treino é um *batch job* agendado que morre no exato milissegundo em que alguém cancela o job no cluster ou **desliga o disjuntor da subestação elétrica**.

### Crises ensaiadas e o muro chamado Donald Trump

Sempre que o debate regulatório esfria ou o mercado precisa de manchete nova, repare na quantidade suspeita de controvérsias dramáticas que orbitam a Anthropic:

* **O teatro das demissões apocalípticas:** em setembro, como documentei no artigo sobre as [propagandas enganosas da OpenAI, Anthropic e NVIDIA](/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/), ex-funcionários da Anthropic saíram fazendo barulho coordenado sobre o fim do mundo (com direito a agência de relações públicas do movimento *doomer* agendando entrevistas no dia seguinte), preparando o palco três dias antes do primeiro ensaio *We Must Pace the Frontier*.
* **A vitrine barulhenta na matemática pura logo após o IPO:** primeiro a OpenAI atropelou a etiqueta acadêmica anunciando um caso parcial de Navier-Stokes (irritando 25 medalhistas Fields); depois, dias após a estreia da ação `ANT` na Nasdaq em novembro, Levent Alpöge, da Anthropic, jogou no ar 17,4 milhões de linhas de Lean 4 sobre a Hipótese de Riemann fazendo piada no X sobre um rascunho de "250 mil páginas", como expliquei na minha [análise técnica da prova de Riemann](/2026/11/25/entendendo-a-suposta-prova-da-hipotese-de-riemann/).

Olhadas num vácuo acadêmico, provas formais verificadas por computador são um avanço legítimo. Dentro da estratégia política e financeira do laboratório, porém, elas cumprem papel duplo: gritar para a Nasdaq que *"a curva continua subindo sem teto"* e, na frase seguinte, posar de salvador dizendo *"vejam nosso poder, precisamos cooperar com Washington e regular a fronteira"*.

Só que esse Ato 1 esbarrou na Casa Branca. **Donald Trump recusou qualquer pedido de frear ou regular a IA**, ironizando na Truth Social que o único *guardrail* necessário era *"um presidente forte e inteligente"* e deixando claro que frear empresas americanas entregaria a liderança para a China.

![Diagrama em grade 2x2 mostrando os quatro atos da escalada regulatória de setembro a 7 de dezembro de 2026 até a defesa do valuation de US$ 1,6 trilhão na Nasdaq](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/dario-escalation-pt.png)

## A escalada da semana passada: criptografia e Bitcoin no meio do fogo cruzado

Quando o susto abstrato de "perder o controle da IA" falhou em dobrar Washington, olhe o que aconteceu em sequência relâmpago na última semana, entre **30 de novembro e 5 de dezembro de 2026**:

1. **O rumor pós-quântico (30 de novembro):** a Anthropic publicou no GitHub quatro artigos gerados com ajuda do Claude sobre criptografia baseada em reticulados ([`anthropics/formal-math/tree/main/lattices`](https://github.com/anthropics/formal-math/tree/main/lattices)), liderados pelo paper *"Galactic quasi-polynomial quantum algorithms for integral and module lattices"*. Em horas, a máquina de boatos começou a sussurrar que a IA estava prestes a quebrar até a nova criptografia pós-quântica.
2. **Os briefings secretos e alertas federais (2 de dezembro):** vazou que modelos internos inéditos da Anthropic e da OpenAI haviam encontrado "fraquezas matemáticas" em sistemas criptográficos usados na internet. A [**NSA**](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/), em conjunto com a [**CISA e o escritório cibernético da Casa Branca (ONCD)**](https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities), soltou um alerta pedindo aceleração imediata para criptografia pós-quântica (citando literalmente a capacidade recente dos modelos de fronteira de *"resolver problemas matemáticos antes insolúveis"*), seguido por uma [declaração conjunta de nove gigantes](https://www.anthropic.com/news/joint-statement-post-quantum-cryptography) (Amazon, Anthropic, Apple, Cloudflare, Google, Meta, Microsoft, OpenAI e Oracle).
3. **A gasolina de Matthew Prince e o tombo do Bitcoin:** no meio da névoa sobre se o alvo era **RSA-2048** ou curvas elípticas como **P-256**, o CEO da Cloudflare, **Matthew Prince**, foi ao X dizer que havia recebido um briefing confidencial grave, respondeu *"assuma qualquer coisa que use RSA ou criptografia de curvas elípticas"* e chegou a postar (antes de apagar) *"existem coisas piores que isso"* quando perguntaram se o RSA-2048 tinha caído. Como o **Bitcoin** protege carteiras e assinaturas com curva elíptica (`secp256k1`), o mercado sofreu uma das capitulações mais violentas da sua história: bilhões em liquidações em cascata, entre US$ 100 e 200 bilhões evaporados em horas e o Bitcoin despencando de US$ 60 mil para mínimas na casa dos US$ 41 mil a 52 mil.
4. **O bombeiro oficial dizendo que nada quebrou (1 a 5 de dezembro):** depois do incêndio instalado, criptógrafos da própria Cloudflare ([*Post-quantum cryptography is still safe*](https://blog.cloudflare.com/pq-is-still-safe/)) e da [PQShield](https://pqshield.com/publications/did-anthropic-break-pqc-no-far-from-it-and-here-is-why/) mostraram que a criptografia pós-quântica seguia intacta, e o [**NIST** reafirmou em 3 de dezembro](https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security) confiança total nos padrões FIPS 203/204/205. A própria nota da CISA/NSA registrava **ausência de ameaça imediata e generalizada**. Para fechar a semana, em 5 de dezembro [**Anthropic e OpenAI publicaram um comunicado conjunto**](https://www.anthropic.com/news/joint-statement-cryptography) pedindo calma, admitindo que as fraquezas matemáticas sempre existiram e que elas próprias só planejam concluir sua migração interna no primeiro semestre de 2027.

Repare na coreografia inteira: nenhuma chave bancária caiu, nenhum certificado TLS da internet foi quebrado ao vivo, nenhuma carteira de Bitcoin foi roubada por IA. Ainda assim, o pânico mundial já estava plantado (e as ações da `ANT` seguiram firmes acima dos US$ 120 enquanto o mercado cripto sangrava).

![Infográfico em grade 2x2 mostrando os seis dias de pânico criptográfico de 30 de novembro a 5 de dezembro de 2026 e o gráfico da queda do Bitcoin após os rumores sobre RSA e curvas elípticas](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/crypto-panic-timeline-pt.png)

## Por que força bruta em matemática tem zero correlação com quebrar criptografia

Na minha visão técnica, o teto das LLMs continua exatamente onde estava, e a confusão inteira nasce porque **quase ninguém fora da área tem intuição matemática para enxergar o abismo entre provar um teorema famoso e quebrar criptografia real**.

Comece olhando o que realmente aconteceu nas provas de **Navier-Stokes** e da **Hipótese de Riemann**. Nenhum modelo acordou num domingo com a intuição genial de um novo Gauss ou Grothendieck. Aqueles problemas foram destrinchados por matemáticos humanos durante mais de um século; a engenharia moderna e a própria teoria dos números já assumiam que ambos funcionavam como esperado e construíram o mundo em cima disso. Provar formalmente é ótimo para fechar o livro acadêmico, com impacto prático próximo de zero na sua vida amanhã.

Mais importante ainda é **como** a IA chegou lá: **força bruta guiada**. Você coloca milhares de instâncias de agentes rodando por semanas, queimando bilhões de tokens (gerando 17,4 milhões de linhas de Lean cheias de código morto como `mdlJunk`), enquanto o compilador formal do Lean 4 funciona como um oráculo passo a passo que responde na hora *"este lema intermediário compilou"* ou *"erro de tipo na linha 42"*.

> Força bruta guiada funciona quando existe uma trilha de migalhas verificáveis passo a passo. Criptografia moderna foi desenhada exatamente para que nenhuma trilha de migalhas exista.

Quando uma pessoa leiga lê *"a IA resolveu Riemann, então quebrar o Bitcoin é só questão de meses"*, ela esbarra na parede matemática das escalas exponenciais. Em criptografia forte, errar a chave por um único bit entrega zero pistas de proximidade. Se uma cifra tem segurança efetiva de `2^128` operações, mesmo que uma IA descubra um atalho matemático brilhante que **corte a dificuldade pela metade**, você só reduziu `2^128` para `2^127`: **algo que levaria a idade do Universo inteiro para quebrar passa a levar metade da idade do Universo**. É um avanço teórico digno de prêmio acadêmico e continua completamente inútil para abrir uma única carteira ou conexão HTTPS.

Aí misturam o rótulo **"pós-quântico"** na manchete e o pânico dobra, porque o público entende menos ainda das limitações físicas de um computador quântico real:

![Criostato dourado aberto do computador quântico IBM Quantum System One em laboratório](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/ibm-quantum-real.jpg)
*Interior de um computador quântico real (IBM Quantum System One): manter qubits físicos estáveis perto do zero absoluto segue a anos-luz da escala exigida para quebrar criptografia moderna. Foto: OJB Quantum (CC BY 4.0).*

* **Simétrica (`AES-256`) resiste até a computador quântico perfeito:** como expliquei anos atrás no [Akitando #66 sobre Supremacia Quântica](/2019/11/06/akitando-66-entendendo-supremacia-quantica/) e detalhei em julho deste ano no artigo sobre [Majorana 2 e o algoritmo de Shor](/2026/07/12/noticias-quanticas-majorana-2-e-entendendo-shor/), algoritmos simétricos como o **AES-256** carecem da estrutura periódica que o algoritmo de Shor exige. O máximo que um computador quântico ideal consegue ali é o ganho quadrático do algoritmo de Grover, baixando `2^256` para `2^128` operações, o que continua fisicamente inquebrável.
* **Chave pública (`RSA-2048` e curvas elípticas) exige milhões de qubits que ninguém tem:** o algoritmo de Shor existe no papel desde 1994 para fatoração de primos e logaritmos discretos. O gargalo sempre foi físico: rodá-lo contra chaves reais exige **milhões de qubits físicos** sincronizados com correção de erros para formar milhares de qubits lógicos limpos, enquanto os recordes de laboratório de 2026 mal sustentam paridade por 22 segundos num único fio isolado sem demonstrar uma porta lógica sequer.
* **A piada pronta do algoritmo "Galáctico" da Anthropic:** lembra do boato sobre os reticulados pós-quânticos (`ML-KEM` e `ML-DSA`)? A palavra ***Galactic*** no título do próprio paper da Anthropic é o jargão formal da computação para algoritmos cujas constantes são tão monstruosas que jamais rodarão no mundo físico! Como calcularam a [Cloudflare](https://blog.cloudflare.com/pq-is-still-safe/) e a [PQShield](https://pqshield.com/publications/did-anthropic-break-pqc-no-far-from-it-and-here-is-why/), atacar o `ML-KEM` com aquele método exigiria **bilhões de qubits lógicos** e **muito mais de `2^1000` operações quânticas** (`~10^301`), num Universo observável que tem cerca de **`10^80` átomos** (`~2^266`)! É ordens de grandeza mais lento do que rodar os ataques já conhecidos, e os outros três papers da mesma pasta acabaram *fortalecendo* a segurança teórica de reticulados genéricos.

![Infográfico em grade 2x2 comparando provas formais em Lean 4 com a escala exponencial real do AES-256, RSA/ECC e o custo maior que os átomos do Universo no paper galáctico de lattices da Anthropic](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/crypto-scale-pt.png)

## Conclusão: o refém perfeito e o pivô de hoje com a China

Junte agora todas as peças do tabuleiro (e repito, esta leitura das intenções é especulação minha olhando os incentivos financeiros e políticos escancarados na mesa).

Gritar *"a IA vai entrar em RSI, virar o Skynet e fugir do nosso controle"* parecia roteiro de ficção barata: engenheiros sabiam que bastava puxar o cabo de força e o governo Trump ignorou. Ao mirar na **criptografia**, porém, Dario Amodei pode ter encontrado **o refém perfeito**: a segurança de toda a internet, o sistema bancário global, os segredos de Estado e trilhões de dólares em criptomoedas.

Repare na sutileza do marketing: em momento algum Dario ou a Anthropic afirmam *"nós quebramos o RSA"* ou *"nós quebramos a criptografia pós-quântica"* (até porque os próprios papers e notas oficiais admitem o oposto na letra miúda). A jogada inteira consiste em sussurrar **"e se for possível?"**. Você leva descobertas matemáticas marginais em confidencialidade para agências em Washington, publica 283 páginas em Lean 4 com as palavras *quantum* e *lattices* na capa, infla a percepção de poder mágico da `ANT` na bolsa e deixa o pânico do mercado fazer o serviço pesado.

![Vista aérea da sede da NSA em Fort Meade, Maryland](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/nsa-fort-meade.jpg)
*Sede da NSA em Fort Meade, Maryland: colocar criptografia em dúvida transforma qualquer lobby regulatório em pauta imediata de segurança nacional. Foto: U.S. Government (Domínio Público).*

Eu continuo convicto de que quebrar criptografia moderna na marra com LLMs foge do razoável e do fisicamente viável. Só que criptografia toca no nervo mais sensível da **segurança nacional**: basta uma sombra de dúvida teórica para deixar NSA, CISA, NIST e bancos centrais nervosos de verdade.

E olhe a notícia que saiu **hoje mesmo, 7 de dezembro**, na Bloomberg: [*Anthropic CEO Says US Shouldn't Pause AI Unless China Joins*](https://www.bloomberg.com/news/articles/2026-12-07/anthropic-ceo-says-us-shouldn-t-pause-ai-unless-china-joins). Logo depois de deixar as agências de inteligência americanas em alerta máximo na semana passada, Dario foi ao X recalibrar o discurso para falar a exata língua geopolítica que a Casa Branca escuta: agora ele diz que os EUA jamais devem fazer uma pausa unilateral, a menos que exista um acordo global verificável incluindo a China. Na frase seguinte, ele próprio admite que a chance de Pequim aceitar isso é *"muito baixa"* e emenda o seu "plano realista": **regulação forte nas democracias, controle de exportação de chips, cerco contra destilação de modelos e segurança obrigatória nos laboratórios** para ganhar um ou dois anos de folga.

> Quando as LLMs estacionam no topo da curva S, destilação de modelos é justamente o atalho que permite ao open source e a concorrentes menores empatar com uma gigante de US$ 1,6 trilhão gastando uma fração do dinheiro.

Envelopar regras federais de licenciamento e restrições contra destilação como "defesa de segurança nacional contra a China", dias depois de um susto criptográfico que sacudiu a NSA e às vésperas do destravamento de centenas de milhões de ações do IPO, fecha o círculo com precisão. Agências nervosas batem na porta do Salão Oval e pressionam um presidente antes irredutível a finalmente erguer o fosso regulatório que protege o *valuation* trilionário dos incumbentes.

Essas conquistas matemáticas assistidas por IA são ferramentas interessantes de verificação formal, longe do colapso digital vendido nas redes sociais na semana passada. Elas têm zero correlação prática com abrir os cofres criptográficos do planeta. O truque de palco funciona no grande público por um motivo humano antigo: sem intuição matemática para enxergar o mecanismo por trás da cortina, você passa a ter pavor daquilo que não consegue entender.
