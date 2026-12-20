---
title: "Frank Mega, de Ruby on Rails a Rust/Topcoat: Lições Aprendidas"
date: '2026-12-20T11:00:00-03:00'
slug: frank-mega-de-ruby-on-rails-a-rust-topcoat-licoes-aprendidas
translationKey: frank-mega-de-ruby-on-rails-a-rust-topcoat-licoes-aprendidas
description: "Complemento da migração do FrankMega: por que pedir paridade cega 1:1 inchou o Rust para 26 mil linhas, quais crates mapeiam cada parte do Rails, como enxugamos 12 tabelas para 7 e como guiar agentes."
tags:
- rust
- rails
- arquitetura-de-software
- frank
draft: false
---

Dez dias atrás publiquei o relato de como [reescrevi meu Frank Mega, de Rails pra Rust/Topcoat](/2026/12/10/reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat/). Para quem perdeu o contexto: o [FrankMega](/2026/02/21/vibe-code-fiz-um-clone-do-mega-em-rails-em-1-dia-pro-meu-home-server/) é o pequeno serviço de compartilhamento temporário de arquivos do meu *home server*, com convites fechados, 2FA, *passkeys*, links que expiram em até 24 horas e contador de downloads atrás de um Cloudflare Tunnel.

Naquele primeiro experimento, migrei o projeto de **Rails 8.1** (`v1.0.2`) para **Rust** com [**Topcoat**](https://github.com/tokio-rs/topcoat) (`v2.0.0`) numa única tarde. Os ganhos operacionais no servidor caseiro foram imediatos: a imagem Docker caiu de `689 MiB` para `100 MiB`, o boot a frio desceu de `2.864 ms` para `253 ms`, a memória ociosa encolheu de `120 MiB` para `5 MiB` e a vazão do painel logado subiu quase onze vezes.

Este artigo é uma peça complementar para corrigir um erro de arquitetura que eu mesmo cometi naquela primeira tentativa. Vale repetir o aviso do texto anterior: o FrankMega continua sendo **apenas um projeto pequeno de uso pessoal**, longe de servir como régua direta para migrações corporativas gigantes, funcionando só como referência prática em escala controlada.

Mesmo assim, o erro que cometi ali é exatamente a armadilha em que a maioria dos desenvolvedores vai cair ao pedir migrações para agentes de código. Por isso fiz questão de voltar ao repositório [akitaonrails/FrankMega](https://github.com/akitaonrails/FrankMega), consertar a base inteira na versão `v2.1` e documentar o processo aqui.

## O erro da versão 2.0: pedir paridade cega e reinventar a roda

No artigo anterior eu contei que mal detalhei *como* queria a arquitetura interna do Rust. Minha instrução principal para o agente foi converter o aplicativo de Ruby on Rails para Rust com Topcoat mantendo **100% das funcionalidades 1:1**, de modo que a nova imagem Docker entrasse como substituta direta (*drop-in replacement*) em cima do mesmo volume SQLite.

O agente obedeceu ao pé da letra, os testes passaram e um sintoma saltou aos olhos na hora: **o volume de código explodiu**. Um aplicativo Rails enxuto de cerca de **4.016 linhas** de aplicação (`2.233` de Ruby, `1.329` de ERB e `454` de JS) e `2.036` linhas de testes virou um projeto Rust com **26.104 linhas brutas**, sendo `14.604` linhas de aplicação e `8.764` linhas de testes.

Esse inchaço é o sintoma clássico de **reinventar a roda**. Ruby on Rails é um dos frameworks web mais completos já criados na indústria: na dúvida para prototipar ou colocar de pé qualquer aplicação web, o Rails já traz tudo resolvido de fábrica, do Active Record ao Active Storage, do Action Cable ao Hotwire, passando por criptografia de atributos, *rate limiting* e fila de jobs.

O Topcoat (`0.12.1`), por outro lado, é um framework jovem e propositalmente mais enxuto: ele resolve muito bem servidor HTTP, roteamento, proteção CSRF por cabeçalhos de origem, sessões, cookies criptografados, formulários tipados, templates no servidor, Tailwind v4, localização Fluent e envio básico de e-mail, deixando o resto para você plugar bibliotecas da comunidade por cima. Quando você deixa de exigir que o agente vasculhe o próprio Topcoat e o `crates.io` antes de codar, a LLM faz aquilo que sabe fazer mais rápido: escreve subsistemas inteiros do zero dentro da pasta `src/`.

![Comparativo em três colunas da evolução do FrankMega desde o monólito Rails 8.1 com tudo incluso até o inchaço de 26.104 linhas na versão 2.0 e a limpeza idiomática com crates da comunidade na versão 2.1](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/frank-mega-licoes/frankmega-three-stages-pt.png)

Olhando o código da `v2.0.0` com lupa, encontrei milhares de linhas que nunca deveriam morar dentro do código de uma aplicação web:

* **`src/middleware/session_csrf.rs` (1.262 linhas):** camada manual de tokens CSRF escondidos, reescrita de `_method=delete|patch` no corpo dos formulários e gerenciamento artesanal de cookies de sessão e *flash*, ignorando os módulos nativos que o próprio Topcoat já oferecia.
* **`src/services/mime_sniffer.rs` (953 linhas):** um analisador manual de *magic bytes*, cabeçalhos ZIP e containers compostos CFB/OLE da Microsoft para imitar a gem Marcel do Rails.
* **`src/crypto/rails_verifier.rs` (781 linhas):** reimplementação manual do `ActiveSupport::MessageVerifier` com derivação PBKDF2-HMAC-SHA1 só para ler cookies e tokens assinados no formato do Ruby.
* **`src/config.rs` (655 linhas):** parser imperativo cheio de `env::var` repetitivos e chaves mortas herdadas do ambiente Rails.
* **`src/crypto/webauthn_compat.rs` (649 linhas):** parser manual de chaves públicas COSE em CBOR da gem `webauthn-ruby`, apelando inclusive para a API `WebauthnCore::new_unsafe_experts_only`.
* **`src/middleware/rate_limit.rs` (609 linhas):** limitador de requisições artesanal baseado em `Mutex<HashMap>` imitando o `Rack::Attack`.
* **`src/services/filename_sanitizer.rs` (567 linhas), `src/services/mailer.rs` (475 linhas) e `src/crypto/ar_encryption.rs` (384 linhas):** sanitização manual de nomes de upload, montagem manual de HTML de e-mail fora do `view!` e emulação do envelope JSON comprimido com zlib + AES-256-GCM do `ActiveRecord::Encryption`.
* **Formatadores caseiros e testes unitários redundantes:** tabelas próprias de transliteração Unicode, pluralização manual de "tempo atrás", formatação artesanal de bytes e mais de mil linhas de testes unitários internos que só repetiam o que a suíte de integração HTTP já cobria de ponta a ponta.

No post anterior eu cheguei a comentar que, se um humano não vai ler esse código todo dia, ter 4 mil ou 14 mil linhas parecia indiferente. Pensando melhor alguns dias depois, percebi que estava errado: código de infraestrutura reinventado na mão consome janela de contexto do agente em toda sessão futura, aumenta a superfície de bugs de segurança em criptografia e parsers binários, e prende o projeto Rust aos formatos internos de serialização de um container Ruby que já foi aposentado.

## A faxina da v2.1: mapeando subsistemas do Rails para crates maduras

Resolvi refatorar o FrankMega inteiro em 18 commits atômicos, mantendo a suíte de integração HTTP verde a cada passo, com uma diretriz clara: **remover toda duplicação caseira, aproveitar tudo o que o Topcoat já traz pronto e adotar crates populares e bem mantidas da comunidade Rust** para cobrir o resto do conjunto de recursos do Rails.

O resultado foi **remover 9.038 linhas** de subsistemas feitos na mão, *shims* de formato do Rails e testes unitários redundantes: o repositório caiu de `26.104` para **`19.465` linhas brutas de Rust** (**-6.639 linhas / -25,4%**), encolhendo o código de aplicação de `14.604` para **`12.319` linhas** (-16,3% no código Rust de produção) e os testes de `8.764` para **`5.458` linhas** sem perder um único teste de integração HTTP. Apagamos três módulos inteiros (`rails_verifier.rs`, `webauthn_compat.rs` e `active_storage.rs`), encolhemos `session_csrf.rs` de `1.262` para `468` linhas, cortamos **todas as 10 crates de compatibilidade de baixo nível** (`pbkdf2`, `hmac`, `sha1`, `md-5`, `flate2`, `aes-gcm`, `infer`, `ipnet`, `webauthn-rs-core` e `webauthn-rs-proto`, além de `indexmap`) e eliminamos todo uso de `new_unsafe_experts_only`. As `12.319` linhas de aplicação restantes são o peso natural de Rust sem magia de reflexão em tempo de execução: perto de `3.500` linhas são templates HTML tipados na macro `view!` e cerca de `2.800` linhas são queries SQL explícitas e validações de domínio.

![Mapa arquitetural em quatro quadrantes relacionando cada subsistema do Ruby on Rails 8 ao equivalente adotado no FrankMega v2.1 combinando Topcoat 0.12 com crates maduras do ecossistema Rust](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/frank-mega-licoes/frankmega-rails-to-crates-pt.png)

Para quem vem do mundo Rails e quer montar uma pilha web completa sobre o Topcoat hoje, este é o mapa exato do que entrou no lugar de cada peça do framework:

| Subsistema no Ruby on Rails 8 | Equivalente no Topcoat `0.12.1` + Comunidade Rust | O que ganhamos na prática |
| --- | --- | --- |
| **Puma + Thruster + ActionDispatch + CSRF** | `topcoat` (`serve`, `router`, `OriginPolicy`, `TrustedProxies`, `content::Form`) | Servidor Tokio nativo, CIDRs da Cloudflare, formulários tipados e proteção CSRF via W3C Fetch Metadata |
| **ERB + Layouts + Partials + Helpers** | `topcoat::view!` + `humansize`, `timeago`, `deunicode` | HTML tipado em compilação com escape contextual e 3 crates com **zero** dependências transitivas |
| **Propshaft + `tailwindcss-rails` + `I18n`** | `topcoat-build` (Tailwind v4 em `build.rs`) + Fluent (`.ftl`) + `jiff` | Assets com hash SHA-256 embutidos no binário, checagem `topcoat l10n check` e fuso seguro |
| **Rails 8 `Authentication` + `cookies.encrypted` + `flash`** | `topcoat::session` (`sessions.token_hash`) + `topcoat::cookie::cookie_store` | Cookie *bearer* com hash SHA-256 no banco e *flash*/2FA criptografado, cortando `session_csrf.rs` de 1.262 para 468 linhas |
| **`generates_token_for :password_reset`** | `jsonwebtoken` v12 (backend `aws_lc_rs`) | JWT HS256 *stateless* de 15 min atrelado ao prefixo do `password_digest` (reusa crypto do TLS) |
| **`ActiveRecord::Encryption`** | `fernet` (backend puro Rust `rustcrypto`) | Segredo 2FA criptografado com padrão auditado sem puxar `openssl-sys` em C |
| **`has_secure_password` + `rotp` + `webauthn-ruby`** | `bcrypt` + `totp-rs` v6 + `qrcode` (SVG) + `webauthn-rs` | Bcrypt em `spawn_blocking` com *dummy hash* anti-timing e API `Passkey` segura de alto nível |
| **ActiveRecord + SQLite3** | `sqlx` `0.9` (SQLite async WAL + `BEGIN IMMEDIATE`) | Pool único de escrita serializada e leitura concorrente sem ORM pesado |
| **Active Storage Disk + `ActiveStorage::Filename`** | `tempfile` (`NamedTempFile::new_in`) + `sanitize-filename` + `tokio-util` | Gravação em streaming `<20 MiB` RAM e `persist()` atômico no mesmo filesystem |
| **Marcel (detecção MIME em uploads)** | `file-format` (0 deps) + `mime_guess` + guarda XSS de 35 linhas | Substituiu ~900 linhas manuais de parser ZIP/CFB mantendo bloqueio de HTML/SVG disfarçado |
| **`Rack::Attack` + `ActiveSupport::Cache`** | `governor` (GCRA *lock-free* com `dashmap`) + `moka` (TTL limitado) | Limite de taxa concorrente sem `Mutex` global e cache de bans com teto de memória |
| **`allow_browser versions: :modern`** | `woothee` (0 deps transitivas) | Parser testado de User-Agent no lugar de expressões regulares frágeis feitas à mão |
| **Action Cable + Solid Cable** | `topcoat::sse` (`EventSource` HTTP/2 + `tokio::sync::broadcast`) | Canal unidirecional leve do servidor para o navegador sem WebSocket nem tabela de polling |
| **Active Job + Solid Queue** | `tokio::time::interval` (3 tarefas no mesmo processo) | Limpeza periódica de arquivos, sessões e bans sem worker separado nem tabelas de fila |
| **Action Mailer + `URI::MailTo` + `ENV.fetch`** | `topcoat::mail` (`lettre`) + `email_address` + `envy` + `tracing` | Validação RFC 5322 reaproveitada do `lettre`, config tipada via `serde` e redação de URLs nos logs |

Repare num critério recorrente dessa tabela: escolhemos crates enxutas na árvore de dependências. Bibliotecas como `file-format`, `humansize`, `deunicode`, `woothee` e `timeago` (configurada com `default-features = false, features = ["translations"]` para evitar puxar a antiga `chrono` e o alerta `RUSTSEC-2026-0543`) adicionam **zero dependências transitivas** cada uma, enquanto `jsonwebtoken` reaproveita o `aws_lc_rs` que já estava compilado na árvore do `rustls`.

## Quebrando convenções do Rails de propósito

Assumindo que boa parte de vocês conhece Rails por dentro, vale olhar para o segundo grande aprendizado desta revisão. Na `v2.0.0`, a exigência de manter o banco SQLite idêntico ao do Rails para permitir *rollback* instantâneo de imagem Docker nos obrigou a carregar no Rust várias abstrações genéricas que só existem porque o Rails precisa atender qualquer aplicativo do planeta.

Quando abrimos mão de voltar para o container Ruby antigo e passamos a tratar o FrankMega como um aplicativo nativo em Rust, pudemos quebrar diversas convenções sagradas do Rails para simplificar radicalmente o sistema:

![Diagrama comparando o banco SQLite herdado das convenções do Rails com mais de 12 tabelas contra o schema enxuto de 7 tabelas de domínio do FrankMega v2.1 com migração automática no boot](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/frank-mega-licoes/frankmega-schema-simplification-pt.png)

1. **Fim das 3 tabelas polimórficas do Active Storage e das 2 tabelas internas do Rails (de 12 para 7 tabelas):** no Rails, anexar um arquivo exige `active_storage_blobs`, `active_storage_attachments` (com polimorfismo `record_type` e `record_id` para qualquer *model* poder chamar `has_one_attached`) e `active_storage_variant_records`, além de `schema_migrations` e `ar_internal_metadata`. No FrankMega, **apenas `SharedFile` tem arquivo anexado** e não existe processamento de variantes de imagem; colocamos `storage_key` direto na tabela `shared_files` e enxugamos o banco inteiro para **7 tabelas puras de domínio** (`users`, `sessions`, `webauthn_credentials`, `invitations`, `shared_files`, `allowed_mime_types` e `bans`).
2. **Migração automática *in-place* no boot sem tocar nos arquivos em disco:** para não quebrar quem já rodava a versão Rails ou a `v2.0.0`, a função `schema::bootstrap` detecta no boot se `active_storage_attachments` ainda existe no volume SQLite. Se existir, ela adiciona `shared_files.storage_key`, copia cada chave de 28 caracteres em base36 via SQL, apaga as cinco tabelas legadas do Rails e mantém todos os arquivos em `/rails/storage/ab/cd/<key>` exatamente onde já estavam.
3. **`ON DELETE CASCADE` no SQLite e a pegadinha de volumes antigos do Active Record:** por convenção histórica, o Rails resolve cascatas na camada Ruby (`has_many :sessions, dependent: :destroy`) e costuma criar chaves estrangeiras no SQLite sem `ON DELETE CASCADE`. Em bancos novos da `v2.1` declaramos `ON DELETE CASCADE` direto no SQL, e no commit `67c529d` blindamos o upgrade de volumes antigos criados pelo Rails 8: como o SQLite preserva o `CREATE TABLE` legado sem cascata, `delete_user_cascade` executa as deleções filhas explicitamente dentro da mesma transação `BEGIN IMMEDIATE`, além de limpar segredos `otp_secret` e `webauthn_credentials` no formato antigo do Ruby para que nenhum usuário migrado fique trancado fora da conta.
4. **Fim dos campos ocultos `authenticity_token` e do truque `_method=delete|patch`:** o Rails injeta tokens CSRF em todo formulário e usa `Rack::MethodOverride` para fingir verbos `DELETE` e `PATCH` em HTML. Usando `topcoat::router::OriginPolicy` na entrada do roteador (que valida `Sec-Fetch-Site` e `Origin` contra os domínios permitidos) somado a cookies `SameSite=Lax`, ao filtro de navegadores modernos com `woothee` e a rotas `POST` nativas, eliminamos quase 800 linhas de *middleware* de formulário e *buffering* de multipart.
5. **SSE sobre HTTP/2 e três timers Tokio no lugar de Solid Cable e Solid Queue:** o Rails levanta WebSockets bidirecionais e um processo *worker* separado com tabelas SQL próprias até para avisos unidirecionais e rotinas simples. Atrás do Cloudflare Tunnel em HTTP/2, um stream `topcoat::sse` (`EventSource`) entrega as notificações em tempo real e três tarefas `tokio::time::interval` dentro do mesmo binário de `5 MiB` limpam arquivos, sessões e bans vencidos sem risco do worker morrer em silêncio como acontecia no container Rails original.
6. **Adeus às variáveis de ambiente mortas do ecossistema Ruby:** removemos `RAILS_ENV`, `RAILS_MAX_THREADS`, `WEB_CONCURRENCY`, `SOLID_QUEUE_IN_PUMA`, `RAILS_MASTER_KEY` e `ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY`, consolidando a configuração em structs tipadas via `envy` em torno do `SECRET_KEY_BASE` (mantendo as chaves de criptografia legadas apenas como opcionais).

## Como instruir seu agente de código para não reinventar a roda

Como mencionei na abertura, o motivo real de publicar este pós-escrito é evitar que você repita meu tropeço na próxima migração ou projeto novo. Agentes de código modernos são máquinas obedientes de completar objetivos: se você pede "converta de X para Y mantendo tudo igual", o caminho de menor atrito estatístico para o modelo é traduzir cada comportamento linha por linha dentro do próprio repositório, sem parar por conta própria para pesquisar o ecossistema da linguagem de destino ([algo que conversa direto com o que escrevi sobre Clean Code para Agentes de IA](/2026/04/20/clean-code-para-agentes-de-ia/) e [como falar com o Claude Code efetivamente](/2026/04/15/como-falar-com-o-claude-code-efetivamente/)).

Sempre que for migrar de um framework "tudo incluso" (Rails, Laravel, Django, Spring) para uma pilha modular mais enxuta (Topcoat, Axum, Go stdlib, Hono), inclua estas quatro travas explícitas no seu prompt inicial e no `AGENTS.md` ou `CLAUDE.md` do projeto:

```markdown
## Regras de Arquitetura e Dependências para a Migração
1. Separe paridade de produto de paridade interna: mantenha rotas, UX e regras de segurança,
   mas NÃO emule formatos internos de serialização, cookies ou tabelas polimórficas do framework
   antigo. Se houver banco legado, escreva uma rotina explícita de migração única no boot.
2. Mapa obrigatório antes do código: antes de criar qualquer arquivo em `src/`, liste todos os
   subsistemas implícitos do framework original (sessão, CSRF, crypto, 2FA, WebAuthn, MIME,
   upload, rate limit, cache, i18n, timers) e mapeie cada um para recursos nativos do framework
   de destino ou uma crate madura, checando `cargo audit` e dependências transitivas.
3. Proibido reinventar infraestrutura ou duplicar testes: NUNCA implemente criptografia, CSRF,
   parsers de magic bytes/ZIP, sanitizadores, rate limiters ou formatadores na mão quando houver
   solução pronta, e não crie testes unitários redundantes para o que o teste HTTP já cobre.
4. Questionar convenções herdadas: revise cada tabela do schema antigo e proponha colapsar
   tabelas genéricas de framework (como anexos polimórficos ou filas SQL) que sejam exagero
   para o domínio real desta aplicação, executando cada troca em commits atômicos com testes.
```

Essas treze linhas de instrução no começo da sessão teriam me poupado a volta inteira da `v2.0.0` para a `v2.1`. Quando você obriga o agente a apresentar a tabela de mapeamento de módulos nativos e bibliotecas **antes** de abrir o código, você gasta cinco minutos revisando escolhas de arquitetura no plano e impede que nasçam 9.000 linhas de código artesanal e testes duplicados sem necessidade.

## Conclusão: projetos pequenos sim, big bang não (a filosofia Jack, o Estripador)

Termino repetindo em alto e bom som a mesma conclusão do artigo anterior, agora reforçada pelas cicatrizes da `v2.1`. Essa abordagem funciona muito bem para **projetos pequenos e isolados** ou para **projetos novos começando do zero (*greenfield*)** em Rust com Topcoat; **eu continuo totalmente contra migrações *big bang* sem critério** em sistemas grandes em produção.

Repare que até num aplicativo minúsculo de *home server* como o FrankMega, onde eu sou o único administrador e dono dos dados, enxugar o schema exigiu lidar com detalhes traiçoeiros de migração de dados reais: chaves estrangeiras antigas do SQLite sem `ON DELETE CASCADE`, segredos de 2FA gravados no envelope JSON antigo do Rails e credenciais WebAuthn que trancariam usuários existentes se não fossem tratadas com cuidado no boot. Agora multiplique isso por dez anos de regras fiscais, integrações bancárias, milhões de clientes ativos e casos de borda que ninguém mais lembra por que existem.

Para sistemas reais de médio e grande porte, eu sigo recomendando a velha **filosofia de Jack, o Estripador: vamos por partes**. Fatie a arquitetura em pedaços pequenos e bem isolados, migre **uma única peça de cada vez**, com testes de unidade rigorosos, homologação completa de Q&A em ambiente de *staging* e estratégias sérias de DevOps para *rollout* gradual, *rollback* seguro e migração verificável dos dados dos usuários.

Reescritas *big bang* continuam longe de ser triviais, mesmo com os melhores agentes de código de 2026 do seu lado. As LLMs aceleram muito a execução mecânica, só que migração de software nunca vai virar um botão mágico totalmente automático: quem decide quais convenções quebrar, quais bibliotecas adotar e como proteger os dados na travessia continua sendo o engenheiro responsável. O código atualizado da `v2.1` e o guia técnico completo em [`docs/RAILS_TO_RUST.md`](https://github.com/akitaonrails/FrankMega/blob/master/docs/RAILS_TO_RUST.md) já estão publicados no [repositório do FrankMega](https://github.com/akitaonrails/FrankMega).
