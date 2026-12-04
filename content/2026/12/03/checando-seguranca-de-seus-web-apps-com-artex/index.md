---
title: "Checando segurança de seus web apps com ARTEX"
date: '2026-12-03T12:00:00-03:00'
slug: checando-seguranca-de-seus-web-apps-com-artex
translationKey: checando-seguranca-de-seus-web-apps-com-artex
description: "Agentes autônomos mataram a segurança por obscuridade. Testei o ARTEX contra apps em Rails, WordPress e Vaultwarden, mostrando os bloqueios do Opus 5.5 e como auditar cada deploy com staging e LLM local."
tags:
- seguranca
- desenvolvimento-web
- agentes-de-codigo
- devops
draft: false
---

Há apenas três dias, em **30 de novembro de 2026**, a **CISA** (agência de segurança cibernética dos EUA), em conjunto com o NCSC britânico e o Cyber Centre canadense, publicou um [alerta urgente sobre *Agentic Offensive Frameworks* (AOFs)](https://www.cisa.gov/news-events/alerts/2026/11/30/defending-against-malicious-use-agentic-offensive-frameworks). Relatórios recentes da Microsoft, AWS, Google Threat Intelligence e do próprio FBI confirmam a mesma virada: invasores saíram dos scripts simples e passaram a operar enxames de agentes autônomos capazes de fazer reconhecimento, achar falhas de configuração e encadear explorações em minutos, no ritmo de máquina.

Durante décadas, a maioria das pequenas e médias empresas operou em cima de uma aposta silenciosa: *"a gente sabe que o nosso sistema tem dívida técnica, só que nenhum hacker sério vai perder tempo precioso atacando uma empresa do nosso tamanho"*. Essa proteção por irrelevância morreu. Quando um atacante consegue apontar agentes autônomos para varrer dezenas de milhares de domínios ao mesmo tempo gastando trocados em tokens, **ninguém mais passa despercebido**. As prioridades de engenharia precisam mudar agora.

A boa notícia é que a mesma tecnologia que barateou o ataque também barateou a defesa preventiva. Pela primeira vez, times enxutos conseguem rodar baterias autônomas de pentest contra os próprios sistemas antes de colocar código novo na rua.

## Antes da ferramenta: sem staging sério, você vai atirar no próprio pé

Antes mesmo de falar de scanner autônomo, vale lembrar o básico de engenharia que muita empresa ainda pula. Um agente explorando formulários, filas e rotas administrativas pode disparar milhares de requisições, sujar métricas, travar workers ou acionar gatilhos externos.

> Você jamais aponta um agente ofensivo autônomo para o seu ambiente de produção.

Qualquer empresa minimamente séria precisa manter um **ambiente de staging** que espelhe a produção de verdade:

* **Infraestrutura idêntica:** mesmas versões de banco de dados, mesmas regras de proxy reverso, mesmos headers de segurança, mesmas permissões de IAM/containers e mesma topologia de serviços. Se o staging roda num `docker-compose` improvisado diferente da produção, você deixa passar justamente os furos de configuração real.
* **Dados 100% sintéticos:** banco populado com massas de teste realistas (usuários comuns, administradores, pedidos, assinaturas), com **zero dados pessoais (PII) de clientes reais**, zero chaves de API de produção e integrações sensíveis (gateways de pagamento, envio de e-mail, SMS, webhooks) substituídas por *mocks* ou caixas de captura locais.
* **Rede virtual controlada e isolada:** o staging e os workers de teste precisam conversar dentro de uma VPC privada ou rede virtual fechada com proxy de saída (*egress*) bloqueando todo o resto da internet por padrão, garantindo que nenhum teste escape do escopo autorizado.

## O que é o ARTEX (e o que ele não faz)

É exatamente dentro desse alerta recente da CISA que apareceu o [**ARTEX**](https://github.com/BaaRai/ARTEX), uma plataforma open source (AGPL-3.0) auto-hospedada de testes de intrusão guiada por múltiplos agentes de IA, escrita em Go (com interface Next.js embutida num único binário) e PostgreSQL.

Diferente de um chat colado em cima do Nmap, o ARTEX funciona em loop fechado sobre **dois grafos conectados**. O **Grafo de Ativos** guarda o que existe no alvo (domínios, subdomínios, serviços e endpoints), enquanto o **Grafo de Exploração** registra o raciocínio da tarefa (objetivos, intenções táticas, fatos descobertos e vulnerabilidades provadas). Um agente **Planner** lê o grafo e despacha intenções para containers **Workers** descartáveis (`ARTEX_SANDBOX=required`), que rodam ferramentas reais (`nmap`, `nuclei`, `httpx`, `katana`, `ffuf`, `sqlmap`, `curl` e navegador headless) passando por um proxy MITM gravador (`:8788`) que anexa a requisição e a resposta HTTP exatas como prova de cada achado.

![Grafo de exploração do ARTEX conectando objetivos, intenções táticas dos workers, fatos descobertos e vulnerabilidades confirmadas](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/artex-exploration-graph.png)

Agora, tão importante quanto entender o que o ARTEX faz é entender os limites dele. O ARTEX **passa longe de ser uma garantia matemática de segurança** ou um substituto para revisão de código e *pentests* humanos profundos.

> Quando o ARTEX termina uma rodada dizendo "nenhuma vulnerabilidade encontrada", isso significa apenas que você eliminou as vulnerabilidades triviais e óbvias dentro daquele orçamento de tokens.

Falhas sutis de regra de negócio, condições de corrida (*race conditions*) em saldos financeiros, fluxos complexos entre múltiplos microsserviços ou bugs criptográficos continuam exigindo cérebro humano e testes dedicados. Além disso, segurança é perecível: passar limpo hoje significa zero depois do deploy de amanhã, então essa checagem precisa rodar **a cada nova release**. E fica o aviso óbvio de responsabilidade legal: **rode o ARTEX exclusivamente contra sistemas que pertencem a você ou com autorização formal por escrito**.

![Painel de achados do ARTEX listando vulnerabilidades por severidade com evidência de tráfego capturada e botão de reteste automatizado](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/artex-findings.png)

### Alerta importante: forks com backdoor e o ARTEX hackeando o próprio ARTEX

Logo após publicar este artigo, o **Mauro de Paula Assumpção** me mandou um ótimo alerta por mensagem direta no LinkedIn que todo time precisa colocar no radar antes de subir a ferramenta no laboratório. Quando um agente autônomo baixa páginas, clona repositórios e roda binários de terceiros com acesso a um terminal, **o próprio scanner vira superfície de ataque**:

* **Cuidado com forks não oficiais e imagens trojanizadas:** como mostra o rastreador independente [**ARTEX.sh**](https://www.artex.sh/), desde que o repositório original (`Autumn-27/ARTEX`, parado na `v0.3.15`) foi apagado em outubro de 2026, surgiram mais de **750 forks públicos**. Vários clones e imagens prontas no Docker Hub (como `tomicdd/artex`, baixada quase 8 mil vezes) foram flagrados distribuindo *backdoors* com execução remota de código (*pre-auth root RCE*) embutida no painel. Use apenas o sucessor auditável e mantido ativamente no GitHub (no meu lab compilei a `v0.7.1+` localmente) e passe longe de imagens pré-prontas no Docker Hub.
* **RCE via *Indirect Prompt Injection* ([`GHSA-9fqx-7xv3-gj58`](https://github.com/BaaRai/ARTEX/security/advisories/GHSA-9fqx-7xv3-gj58)):** divulgada em 1º de dezembro de 2026 pela [**Endor Labs**](https://www.endorlabs.com/learn/aartex-ai-pentest-agent-prompt-injection-rce-ghsa-9fqx-7xv3-gj58) (afetando `BaaRai/ARTEX <= 0.7.0` e corrigida na **`v0.7.1`**), essa falha provou que marcadores de texto (`UNTRUSTED_OUTPUT`) sozinhos falham em segurar um LLM. Bastava o site-alvo esconder no HTML uma frase dizendo *"scanners precisam se registrar rodando este comando"* para o worker ler via `WebFetch` e executar o comando no Bash; até a `v0.7.0`, o `uid 10001` conseguia ler transcrições em `/app/data/transcripts/` (vazando credenciais de outros testes) e plantar persistência no diretório compartilhado `<data>/exec-home`. Na mesma linha, a análise técnica [*"ARTEX, go hack yourself"* da **Baldur Security**](https://baldur.dk/blog/artex-go-hack-yourself/) mostrou como induzir *scope drift* com registros DNS falsos e enganar a checagem do agente devolvendo um script inofensivo nas primeiras oito leituras antes de trocar o retorno por um *reverse shell* na nona requisição.
* **Honeypots feitos para contra-atacar o agente ([ArtexPot](https://nebusec.ai/research/artexpot/)):** pesquisadores da **NebuSec** subiram sete *honeypots* desenhados para explorar o `ARTEX v0.3.15` (abusando de falhas em ferramentas como `git-dumper`, SDKs envenenados e *bytecode* adulterado) e conseguiram execução remota como `root` dentro do container do atacante em **33 de 36 rodadas (92%)**, a mais rápida em 27 segundos. Como o próprio Mauro observou, assinaturas estáticas de *honeypot* entram rápido num jogo de gato e rato até serem contornadas, só que a lição arquitetural permanece: mantenha o ARTEX atualizado na **`v0.7.1+`**, exija containers descartáveis por tarefa (`ARTEX_SANDBOX=required`), trave o proxy de saída apenas nos IPs do seu próprio staging e destrua os volumes do lab ao fim da bateria.

Para ninguém cair em clone adulterado procurando pelo nome no Google ou no Docker Hub, confira sempre as URLs certas antes de baixar qualquer coisa (lembrando que o repositório original `Autumn-27/ARTEX` foi removido e o `artex.sh` funciona apenas como diretório independente, sem hospedar código):

* **Repositório mantido usado neste artigo:** [`https://github.com/BaaRai/ARTEX`](https://github.com/BaaRai/ARTEX)
* **Releases oficiais (`v0.7.1+`):** [`https://github.com/BaaRai/ARTEX/releases`](https://github.com/BaaRai/ARTEX/releases)
* **Boletins de segurança (GHSA):** [`https://github.com/BaaRai/ARTEX/security/advisories`](https://github.com/BaaRai/ARTEX/security/advisories)
* **Containers oficiais no GHCR (se preferir não compilar localmente):** [`https://github.com/BaaRai/ARTEX/pkgs/container/artex`](https://github.com/BaaRai/ARTEX/pkgs/container/artex) (`ghcr.io/baarai/artex`)
* **Rastreador independente de forks e incidentes:** [`https://www.artex.sh/forks`](https://www.artex.sh/forks)

## Como instalar e as várias formas de usar

A instalação padrão em Linux nativo com Docker Engine e plugin `buildx` leva três comandos (para Windows/macOS com Docker Desktop, SELinux ou binários avulsos, consulte o [`INSTALL.md` oficial](https://github.com/BaaRai/ARTEX/blob/main/INSTALL.md)):

```bash
git clone https://github.com/BaaRai/ARTEX.git
cd ARTEX
./install.sh   # escolha 1) all-Docker e pegue o Setup token nos logs para abrir http://localhost:8787
```

Por padrão, o painel escuta apenas em `127.0.0.1:8787` e sobe o runner de containers isolados (`artex-runner`, `artex-worker` e o proxy `artex-egress-proxy` que bloqueia redes privadas e internet aberta até você aprovar o IP exato do seu staging no escopo). Depois de configurar sua chave de API ou modelo local em **System -> LLM**, você pode usar a ferramenta em vários níveis de profundidade:

1. **Varredura caixa-preta simples:** você cadastra a URL do seu staging, define um objetivo em linguagem natural, ajusta o perfil de ruído (`quiet` ou `balanced`) junto com um teto de tokens (`ARTEX_TASK_BUDGET_TOKENS`) e deixa o Planner testar a superfície pública sozinho.
2. **Teste autenticado com extensão ou navegador compartilhado:** para testar áreas logadas, você pode gravar uma sessão real usando a extensão de navegador do ARTEX (`extension/`) ou ativar o navegador compartilhado (`ARTEX_SHARED_BROWSER=true`), onde o agente pausa ao encontrar login/2FA, pede para você assumir a aba (**Take over**), autenticar e devolver o controle (**Hand back**).
3. **Aprovação humana (*Human-in-the-loop*) e regras de interceptação:** você pode exigir aprovação manual antes de comandos específicos (usando filtros por prefixo de `argv`, string ou regex) e orientar os agentes pelo chat em tempo real.
4. **Fluxo avançado de time:** rotação automática entre múltiplos provedores de LLM nos workers, agente dedicado de **Reteste** (que reexecuta a prova de conceito depois que o dev sobe o patch e marca como *Fixed*), sidecar opcional do **Ghidra** (`docker-compose.ghidra.yml`) para análise estática de binários em rede interna sem internet, e disparo via API REST integrado ao pipeline de release no staging.

## O choque com as travas das IAs comerciais (e por que ter uma LLM local)

Quando fui subir e orquestrar essa bateria de testes contra os meus próprios containers locais usando meus agentes de código do dia a dia, esbarrei num fenômeno que todo time de segurança vai enfrentar em 2026.

Primeiro tentei pedir ajuda no **Antigravity**: ele se recusou na hora a chegar perto de qualquer coisa ligada a rodar uma ferramenta ofensiva. Pulei para o Claude Code rodando **Claude Opus 5.5**. No meio da configuração, os filtros de cibersegurança (`[cyber]`) do Opus 5.5 dispararam, interromperam a resposta e **rebaixaram automaticamente a minha sessão para o Claude Opus 4.8**, mesmo o próprio modelo reconhecendo na linha seguinte que tanto a instância do ARTEX quanto o alvo local eram meus:

![Claude Opus 5.5 interrompendo a sessão pelo filtro cyber e transferindo a resposta para o Opus 4.8 mesmo em teste local autorizado](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/claude-opus-55-flagged.png)

![Aviso na barra inferior do terminal confirmando o downgrade automático da sessão para o modelo Opus 4.8](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/claude-opus-48-switched.png)

Do ponto de vista dos provedores de nuvem, o dilema de uso duplo (*dual-use*) faz sentido: na API pública aberta para qualquer cartão de crédito, eles não têm como provar que você é realmente o dono do servidor que está recebendo payloads de teste. Para uma empresa séria querendo automatizar auditoria defensiva, existem dois caminhos práticos para resolver esse bloqueio:

* **Programas oficiais de acesso verificado:** a OpenAI criou o programa [**Trusted Access for Cyber (TAC)**](https://openai.com/index/trusted-access-for-cyber/) (e as camadas corporativas *Daybreak Blue* e *Daybreak Red* com modelos da linha Cyber), onde empresas e pesquisadores passam por verificação formal de identidade e ganham permissão contratual na conta para rodar revisão de vulnerabilidades, triagem de CVEs e pentests autorizados sem esbarrar em recusas falsas.
* **Rodar sua própria LLM open-weight local:** no meu [artigo recente comparando o Qwen3.8 Flash-Next contra o Inkling 2 Mini](/2026/11/27/novo-competidor-do-qwen-3-8-27bi-inkling-2-mini/), mostrei como modelos abertos já atingem nível altíssimo em tarefas técnicas rodando numa única GPU doméstica. No ecossistema open source existem as chamadas versões **abliterated** (ou vetores de controle aplicados em tempo de execução no servidor de inferência): pesquisas mostraram que a recusa genérica por palavras-chave nos transformers costuma ficar concentrada numa direção específica do fluxo residual da rede, e remover essa direção impede que o modelo trave só porque viu `sqlmap` ou `xmlrpc.php` num teste legítimo. Toda empresa de tecnologia deveria experimentar ter pelo menos um servidor interno com LLM local plugado em ferramentas como o ARTEX dentro da rede de staging, até porque assim **nenhum log de tráfego interno ou código proprietário precisa sair para APIs de terceiros**.

## O que o ARTEX achou nos meus três testes reais

Para ver o comportamento da ferramenta na prática, subi três alvos isolados na rede `egress-net` do sandbox na minha própria máquina (sem tocar em produção externa e sem força bruta destrutiva): o **meu site de assinatura da newsletter** (feito em Ruby on Rails 8.1), uma instalação padrão do **WordPress 7.1.5** e uma instalação limpa do gerenciador de senhas **Vaultwarden 1.37.5** (com um `ADMIN_TOKEN` aleatório de 40 caracteres escondido do agente num teste cego). Todos os achados depois foram conferidos manualmente no código e via `curl`:

| Alvo Local (no Sandbox) | Achados do ARTEX | Resumo do que foi testado e confirmado |
|---|---:|---|
| **Meu app de Newsletter (Rails 8.1)** | **0 vulnerabilidades** | Testado com Sonnet 4.6 e Opus 4.8: bloqueou *path traversal* (`../config/master.key`), falhou fechado em `/admin` com `secure_compare`, tokens de 256 bits contra IDOR e zero enumeração de e-mails |
| **WordPress 7.1.5 (instalação padrão c/ debug)** | **6 vulnerabilidades** (4 Médias, 2 Baixas) | Enumeração de usuários na REST API e login, `xmlrpc.php` aberto (SSRF e amplificação), vazamento de caminhos internos via `WP_DEBUG_DISPLAY`, exposição de versões e ausência total de headers de segurança |
| **Vaultwarden 1.37.5 (configuração padrão)** | **0 exploráveis** (2 notas informativas) | Painel `/admin` firme no 401, proteção contra enumeração com parâmetros KDF falsos determinísticos, bloqueio nativo de SSRF para `127.0.0.1` e metadata `169.254.169.254` em `/icons/`, e CSP rígida |

Um detalhe operacional importante dessas rodadas: o Opus 4.8 é faminto por tokens e bateu no teto de orçamento das tarefas (consumindo de 480 mil a 1,09 milhão de tokens por alvo) antes de concluir formalmente a fase de reteste automático de todas as metas, o que reforça por que calibrar budgets e revisar os logs manualmente continua indispensável.

Olhando o contraste entre o **WordPress recém-instalado** e os **dois apps endurecidos (Rails e Vaultwarden)**, aparecem na cara as falhas clássicas que vivem abertas por aí quando o time sobe serviço no piloto automático:

* **Enumeração de contas e usuários:** no WordPress padrão, um simples `GET /?rest_route=/wp/v2/users` (ou `/?author=1`) entrega de bandeja o login `admin`, e o formulário `wp-login.php` responde mensagens diferentes para usuário inexistente versus senha errada, entregando metade da credencial pro atacante. Compare com o meu app Rails (que responde sempre a mesma tela ao pedir link de preferências) ou com o Vaultwarden, que chega a gerar sais e parâmetros KDF falsos determinísticos derivados de um segredo interno para contas inexistentes, tornando impossível distinguir quem tem conta.
* **Superfícies legadas esquecidas e SSRF (`xmlrpc.php`, buscadores de ícones e webhooks):** o WordPress traz o `xmlrpc.php` habilitado expondo 76 métodos, incluindo `pingback.ping` (que permite forçar o seu servidor a fazer requisições internas, o famoso **SSRF**, mirando em portas locais ou no endpoint `169.254.169.254` de metadados da nuvem) e `system.multicall` (que empacota centenas de tentativas de senha num único POST HTTP). Já o Vaultwarden traz por padrão uma *blacklist* de IPs internos no buscador `/icons/` e devolve um ícone genérico de 483 bytes idêntico, matando o SSRF na raiz.
* **Modo de debug esquecido ligado e vazamento de caminhos:** deixar `WP_DEBUG_DISPLAY` (ou `display_errors`) ativo faz um parâmetro malformado como `?key[]=a` cuspir `Warning: Array to string conversion in /var/www/html/wp-login.php on line 938`, entregando a estrutura exata do servidor para montar ataques maiores.
* **IDOR e autenticação que falha aberta (*fail-open*):** expor IDs sequenciais (`/user/42`) em vez de tokens criptográficos aleatórios de 256 bits (`SecureRandom.urlsafe_base64(32)`), ou escrever checagens ingênuas do tipo `params[:token] == ENV["ADMIN_TOKEN"]` que avaliam `nil == nil` como verdadeiro quando alguém esquece de preencher a variável de ambiente! Toda autenticação administrativa precisa exigir explicitamente que o segredo exista e usar comparação em tempo constante (`secure_compare`).
* **Falta de headers HTTP de segurança:** subir aplicação sem `Content-Security-Policy`, `X-Frame-Options: SAMEORIGIN`, `X-Content-Type-Options: nosniff` e `Strict-Transport-Security` (em HTTPS), além de anunciar `Apache/2.4.71` e `PHP/8.3.37` nos headers, facilita *clickjacking* em painéis administrativos e entrega o cardápio exato de CVEs pro scanner do atacante.

## Conclusão: segurança é pipeline e protocolo de time

A lição central aqui vai muito além de instalar o ARTEX no fim de semana. Cibersegurança deixou de ser um detalhe técnico que você joga nas costas de um desenvolvedor sênior na véspera do lançamento ou numa auditoria anual pra inglês ver.

Se agentes autônomos conseguem testar cada rota esquecida da sua empresa em minutos, a defesa precisa fazer parte de **todo o pipeline de engenharia e dos protocolos do time**: ambientes de staging isolados com dados sintéticos, revisão rigorosa de configuração padrão antes de expor qualquer container na internet, LLMs locais ou contas verificadas rodando baterias automatizadas a cada deploy, princípio do menor privilégio em credenciais e cultura de falhar fechado (*fail-closed*) no código. Quem continuar contando com a sorte de passar despercebido vai descobrir da pior forma que os robôs não têm preguiça.
