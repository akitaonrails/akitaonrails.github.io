---
title: "Reescrevi meu Frank Mega, de Rails pra Rust/Topcoat"
date: '2026-12-10T17:00:00-03:00'
slug: reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat
translationKey: reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat
description: "Reescrevi o FrankMega de Rails 8 pra Rust com Topcoat numa tarde, como troca direta de container: imagem 7x menor, boot 11x mais rápido, 24x menos memória. Projeto novo e pequeno, Rust basta. Big bang rewrite, não."
tags:
- rust
- rails
- linguagens-de-programacao
- frank
draft: false
---

Em fevereiro eu contei como fiz o [**FrankMega**](/2026/02/21/vibe-code-fiz-um-clone-do-mega-em-rails-em-1-dia-pro-meu-home-server/), um clone simplificado do Mega pro meu home server. A ideia é simples: subo um arquivo, ganho um link com prazo de validade e contador de downloads, mando pra família ou pros amigos, e o arquivo some sozinho depois de no máximo 24 horas. Só entra quem eu convido, com senha, 2FA e passkeys, atrás de um Cloudflare Tunnel.

Ele nasceu em **Rails 8**, com SQLite, Tailwind e Hotwire, em umas 3 horas de desenvolvimento com o Claude Code. Está no ar desde então, e é o tipo de app que eu uso toda semana sem pensar nele.

Hoje eu joguei o Rails fora e reescrevi tudo em **Rust**.

## Linguagens dinâmicas na era das LLMs

Faz algumas semanas que eu venho comentando, meio de passagem, sobre o futuro das linguagens dinâmicas. No começo do mês eu [postei isto no X](https://x.com/AkitaOnRails/status/2128181704942662114):

[![Post do Akita no X: o objetivo das linguagens dinâmicas e seus frameworks (Django, Laravel, Rails) era melhorar a produtividade humana; com LLMs essa limitação não existe mais, então dá pra abrir mão de ergonomia e focar só em performance e escalabilidade](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/10/frank-mega-rust/akita-tweet-linguagens-dinamicas.png)](https://x.com/AkitaOnRails/status/2128181704942662114)

O gatilho foi o lançamento do [**Laravel Rust**](https://laravel.com/blog/introducing-laravel-for-rust), no dia 1º de dezembro. O próprio Taylor Otwell anunciou o primeiro beta: uma reimplementação do Laravel em Rust idiomático, em cima de Axum e Tokio, com paridade de funcionalidades quase completa com o Laravel PHP. A justificativa dele é a parte mais interessante:

> *"Laravel Rust is built with the forward-looking perspective that humans will increasingly neither write nor manually read application code at scale. In that world, strong guardrails, strict compilers, and batteries-included conventions matter more than ever."*

Quando o criador do framework PHP mais popular do mundo diz que humanos não vão mais escrever nem ler código de aplicação em escala, e por isso reescreve o próprio framework numa linguagem compilada e estrita, eu acho que já dá pra parar de fingir que nada está acontecendo. As linguagens dinâmicas vão perder a maior parte do apelo num futuro bem próximo.

### Pra que servia a linguagem dinâmica

A premissa inteira de Ruby, Python, PHP e JavaScript sempre foi **felicidade e produtividade humana**. O Matz falava disso abertamente quando criou o Ruby. E fazia todo o sentido.

Seria loucura construir as últimas duas décadas de aplicações web, na velocidade em que elas mudavam, em linguagens de baixo nível como C ou C++. O custo de cada funcionalidade nova, de cada mudança de rumo do produto, de cada refatoração, seria proibitivo. Eu expliquei isso em detalhe no [Akitando #136](/2023/01/18/akitando-136-python-java-rust-qual-a-diferenca-discutindo-linguagens/):

{{< youtube id="MI9cdxETA4c" >}}

Só que, como venho escrevendo ao longo de 2026, tudo mudou. Está mais do que claro que a maior parte da programação mundana vai ser feita automaticamente por LLMs e seus agentes.

Eu provei isso em mim mesmo. São quase **2 milhões de linhas de código** espalhadas nos meus projetos públicos no GitHub este ano. Eu não escrevi uma única linha de código em 2026, não abri um editor de texto o ano inteiro, e nunca fui tão produtivo.

### Por que Rust

No começo, por instinto, eu fiz vários projetos em Ruby on Rails: o FrankMD, o FrankMega, o Frank Investigator. Rails continua sendo, de longe, o melhor framework web de ponta a ponta que existe. Mas, de uns meses pra cá, eu passei a usar **Rust por padrão** pra tudo.

Rust não é perfeito. Ele não é tão baixo nível quanto C, mas mantém as qualidades mais importantes: performance bruta, e de quebra resolve problemas de segurança e corrupção de memória que acompanham o C há décadas. Também não é tão alto nível quanto as linguagens dinâmicas.

Na minha opinião, a ergonomia do Rust é um lixo. Eu odeio escrever código Rust, e ficaria muito infeliz se tivesse que manter bases de código Rust grandes o dia inteiro.

Felizmente, LLMs não ligam pra linguagem que a gente escolhe. Elas são igualmente boas na maioria delas. Então a ergonomia do Rust deixa de ser um problema.

> Depois de meses programando Rust via LLM, eu estou bem confiante de que não existe problema de desenvolvimento de software que eu não consiga resolver só com LLMs e Rust.

## O teste: reescrever o FrankMega

Então resolvi fazer um teste pequeno. Aviso logo: isso é **nível anedota**, um teste só, num app pequeno. Não leve como evangelho.

Peguei o FrankMega e pedi pra reescrever tudo em Rust usando o [**Topcoat**](https://github.com/tokio-rs/topcoat), o framework web novo que saiu da organização do Tokio no GitHub.

### O que é o Topcoat

O README descreve o Topcoat como *"a modular, batteries-included Rust framework for building full-stack apps"*. A ideia é ter em Rust o pacote que Rails e Laravel entregam:

- **Templates renderizados no servidor** com a macro `view!`, misturando HTML com controle de fluxo em Rust. Componentes podem ser `async` e consultar o banco direto, sem uma camada de API separada.
- **Reatividade sem WebAssembly**: expressões em Rust tipado rodam no servidor no primeiro render e são traduzidas pra JavaScript no navegador.
- **Assets com hash no nome**, Tailwind embutido sem precisar de Node, fontes e ícones.
- **Localização** com arquivos Fluent, **e-mail**, sessões, cookies, geração de OpenAPI e integração com htmx, Alpine AJAX e Datastar.
- **CLI** pra criar projeto, formatar templates e conferir traduções.

O próprio README avisa que ele é *"early-stage and experimental"*, e ainda faltam coisas no roadmap como autenticação, jobs em background e rate limiting. Essas três o FrankMega precisava, e tiveram que ser escritas à mão.

### Como foi o trabalho

Comecei às 11h30 no **Antigravity**. O primeiro prompt pedia pra avaliar tudo antes de mexer em qualquer coisa, documentar o plano e garantir que todo comportamento continuasse igual: mesmo banco, mesmos caminhos, mesma autenticação. Logo depois pedi pra medir o container Rails que estava rodando no homelab, pra ter o "antes" de recursos, linhas de código e cobertura de testes.

O Antigravity fez a avaliação e a fase 1 (configuração, criptografia compatível com Rails, camada de SQLite e i18n). No começo da tarde eu pedi um handoff e passei o resto pro **Claude Code com o Opus 5.5**, que fez as fases 2 a 5:

1. Camadas de segurança, rotas de login, 2FA e passkeys, e a interface.
2. Uploads (inclusive em pedaços), downloads, notificações em tempo real e jobs em background.
3. Área de admin, remoção do Rails, clippy no modo pedante e 95% de cobertura.
4. Imagem de container em Rust, CI e documentação.

A versão **v2.0.0** saiu às 16h, umas 4 horas e meia depois do primeiro prompt, e no mesmo dia já substituiu o container Rails em produção no meu homelab.

## Uma troca direta de container

A única regra dura era esta: quem já tem o FrankMega instalado atualiza **trocando a imagem do container**, sem passo de migração e sem nenhuma mudança visível pro usuário. Isso exigiu reproduzir, byte a byte, várias coisas que o Rails fazia de graça:

- **Mesmo schema do SQLite**, incluindo as tabelas internas do Rails (`schema_migrations` e `ar_internal_metadata`).
- **Mesmo layout de arquivos do Active Storage**: as chaves em base36 de 28 caracteres, os subdiretórios pelos 4 primeiros caracteres, os checksums MD5 em base64.
- **Sessões que continuam logadas.** O Rust verifica e emite os cookies assinados do Rails com a mesma derivação de chave a partir do `SECRET_KEY_BASE`.
- **Segredos de 2FA** criptografados com o envelope AES-256-GCM do ActiveRecord Encryption, com a mesma derivação de chave.
- **Senhas em bcrypt** do `has_secure_password` e **passkeys** no formato da gem `webauthn-ruby`.
- **Mesmo contrato de container**: mesmas variáveis de ambiente, UID/GID 1000, porta 80, mesmos volumes em `/rails/storage`.
- **Mesmo comportamento**: rotas, códigos de status, redirects, mensagens de flash, mensagens de validação na mesma ordem, e o mesmo HTML e CSS.

Antes do release teve um teste de troca ao vivo. Um container v1.0.2 cria um admin, sobe um arquivo, cria um convite e liga o TOTP. Aí a imagem v2 sobe em cima do mesmo volume. O cookie da sessão Rails continua logado, o login com senha e TOTP funciona contra o segredo criptografado pelo Rails, o arquivo baixa idêntico byte a byte e o convite aparece na lista.

E se der problema, o rollback é apontar o compose de volta pra imagem v1.0.2. Como o schema não mudou, o mesmo banco funciona com as duas versões.

### O homelab

Pra quem não acompanhou: meu home server roda openSUSE MicroOS com algumas dezenas de containers Docker, que eu [migrei com ajuda do Claude Code](/2026/03/31/migrando-meu-home-server-com-claude-code/) no começo do ano. Nada fica exposto direto na internet: o FrankMega sobe junto com um `cloudflared` como sidecar, e o tráfego público só chega pelo Cloudflare Tunnel.

Num servidor caseiro dividido com dezenas de outros serviços, memória e tempo de boot fazem diferença. Esse foi um dos motivos do teste.

## Antes e depois

As medições rodam cada imagem num container isolado, no mesmo host:

| Métrica | Rails v1.0.2 | Rust v2.0.0 | Diferença |
|---|---:|---:|---:|
| Tamanho da imagem | 689 MiB | 100 MiB | **6,9x menor** |
| Boot a frio | 2.864 ms | 253 ms | **11x mais rápido** |
| Boot a quente | 2.394 ms | 158 ms | 15x mais rápido |
| Memória ociosa | 120 MiB | 5 MiB | **24x menos** |
| Pico de memória depois da carga | 215 MiB | 40 MiB | 5,4x menos |
| `GET /up` sequencial | 672 req/s | 4.898 req/s | 7,3x |
| Página de login, 16 concorrentes | 747 req/s | 4.967 req/s | 6,6x |
| Dashboard logado, 16 concorrentes | 371 req/s | 4.023 req/s | **10,8x** |
| Upload de 1 MiB → página → download | 17 ciclos/s | 88 ciclos/s | 5,2x |

O app ocioso caiu de 120 MiB pra 5 MiB. Um upload e download de 600 MB manteve o processo Rust abaixo de 20 MB de memória residente, porque o arquivo vai direto pro disco nos dois sentidos.

### O código ficou maior

Aqui vem o outro lado:

| | Rails v1.0.2 | Rust v2.0.0 |
|---|---:|---:|
| Código da aplicação | ~4.000 linhas (Ruby + ERB + JS) | ~14.600 linhas (Rust + JS) |
| Código de teste | 2.036 linhas | 8.761 linhas |
| Testes | 248 | 254 |
| Cobertura de linhas | 92,7% | 95,2% |
| Dependências diretas | 25 gems (~150 no lockfile) | 30 crates (~480 no lockfile) |

O Rust ficou umas **3,5 vezes maior**. A maior parte da diferença é exatamente o que o Rails dava de graça e precisou ser reescrito de forma compatível: verificação de cookie assinado, ActiveRecord Encryption, sessão, flash e CSRF, limites de multipart, rate limiting, detecção de tipo de arquivo, formatação de tamanho no estilo `number_to_human_size`, o formato de credenciais WebAuthn.

Pra mim, que não vou ler esse código, tanto faz se são 4 mil ou 14 mil linhas. Pra um time de humanos mantendo isso, faz muita diferença. É o mesmo argumento do começo: a ergonomia do Rails economiza código humano, e esse custo saiu da minha conta.

O build também ficou mais lento. Um build limpo de release leva minutos, contra segundos pra reconstruir a imagem Rails com as gems em cache.

### Bugs que apareceram no caminho

Portar cada comportamento exatamente, e testar com mais cuidado, revelou problemas nas duas versões:

- **Arquivos expirados não estavam sendo apagados em produção.** O job recorrente do Rails não estava rodando dentro do container. No primeiro boot, a v2 removeu 24 arquivos que tinham expirado entre setembro e novembro.
- **Nomes como `oké.txt` derrubavam o upload** num build inicial da v2, por causa de um bug de fatiamento de bytes na checagem de nomes reservados do Windows. A cobertura de testes pegou antes do release.
- **CSS e JavaScript faltando.** A primeira imagem v2 serviria páginas sem estilo e sem script. O teste de troca ao vivo pegou.
- **SQLite embutido vulnerável** (RUSTSEC-2026-0459) na primeira leva de dependências. O `cargo audit` no CI sinalizou, e a correção (subir pro sqlx 0.9) entrou antes do deploy.

O primeiro bug é o mais engraçado: o app Rails tinha um bug silencioso de meses que só apareceu porque a reescrita conferiu cada comportamento.

## Então é pra reescrever tudo em Rust?

Eu continuo com o que sempre disse: pra empresa de médio e grande porte, **não vale a pena fazer reescrita gigante**, nem com LLM.

Numa reescrita grande, junto com o código vai embora toda a experiência acumulada ao longo dos anos:

- os tickets de usuários resolvidos pelo suporte;
- o feedback incorporado em cada canto do produto;
- o esforço de pesquisa e desenvolvimento que explica por que cada coisa estranha está do jeito que está.

Tudo isso recomeça do zero numa base nova, e o risco de desorganizar uma operação grande é alto demais. O FrankMega deu certo porque é pequeno, tem um usuário principal (eu), um teste de troca que cabe numa tarde, e um rollback que é trocar uma linha do compose.

> Reescritas menores e focadas, sim. Big bang rewrite, não.

Agora, pra projeto **novo e pequeno**, dá pra começar em Rust com Topcoat sem problema nenhum. Foi o que eu aprendi hoje: o framework ainda é jovem e faltam peças, mas a LLM escreve as peças que faltam, e o resultado sai menor em memória, mais rápido e mais fácil de colocar em produção do que o equivalente em Rails.

O código está no [GitHub do FrankMega](https://github.com/akitaonrails/FrankMega), e o documento completo da migração, com o mapeamento de arquitetura e as notas de upgrade, está em [`docs/RAILS_TO_RUST.md`](https://github.com/akitaonrails/FrankMega/blob/master/docs/RAILS_TO_RUST.md).
