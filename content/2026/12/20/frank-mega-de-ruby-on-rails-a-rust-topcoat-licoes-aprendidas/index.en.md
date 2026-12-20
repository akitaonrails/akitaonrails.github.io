---
title: "Frank Mega, from Ruby on Rails to Rust/Topcoat: Lessons Learned"
date: '2026-12-20T11:00:00-03:00'
slug: frank-mega-from-ruby-on-rails-to-rust-topcoat-lessons-learned
translationKey: frank-mega-de-ruby-on-rails-a-rust-topcoat-licoes-aprendidas
description: "Follow-up to the FrankMega rewrite: why blind 1:1 parity bloated Rust to 26k lines, which community crates map to Rails subsystems, how we trimmed 12 tables to 7, and how to prompt agents properly."
tags:
- rust
- rails
- software-architecture
- frank
draft: false
---

Ten days ago I published the story of how [I rewrote my Frank Mega, from Rails to Rust/Topcoat](/en/2026/12/10/i-rewrote-my-frank-mega-from-rails-to-rust-topcoat/). In case you missed the backstory: [FrankMega](/en/2026/02/21/vibe-code-built-a-mega-clone-in-rails-in-1-day-frankmega/) is the small temporary file-sharing service running on my home server, complete with invite-only accounts, 2FA, passkeys, links expiring within 24 hours, and download counters behind a Cloudflare Tunnel.

In that first experiment, I migrated the app from **Rails 8.1** (`v1.0.2`) to **Rust** with [**Topcoat**](https://github.com/tokio-rs/topcoat) (`v2.0.0`) in a single afternoon. The operational wins on my home server showed up right away: the Docker image shrank from `689 MiB` to `100 MiB`, cold boot dropped from `2,864 ms` to `253 ms`, idle memory fell from `120 MiB` to `5 MiB`, and authenticated dashboard throughput jumped nearly elevenfold.

This post is a companion piece written to fix an architectural mistake I made on that first attempt. Let me repeat the disclaimer from the previous article: FrankMega remains **a single small personal project**, nowhere near a direct blueprint for massive enterprise migrations, serving strictly as a concrete reference at a controlled scale.

Even so, the mistake I made there is the exact trap most developers will walk into when handing migrations to coding agents. That is why I went back into [akitaonrails/FrankMega](https://github.com/akitaonrails/FrankMega), overhauled the codebase for `v2.1`, and documented every lesson here.

## The v2.0 mistake: asking for blind parity and reinventing the wheel

In the previous post I mentioned that I barely specified *how* the internal Rust architecture should look. My primary instruction to the coding agent was simply to convert the application from Ruby on Rails to Rust with Topcoat while matching **100% of the features 1:1**, so the new Docker container could act as a drop-in replacement on top of the existing SQLite volume.

The agent obeyed literally, every test passed, and one symptom jumped out immediately: **code volume ballooned**. A lean Rails application of roughly **4,016 application lines** (`2,233` Ruby, `1,329` ERB, and `454` JS) plus `2,036` test lines turned into a Rust repository with **26,104 raw lines**, comprising `14,604` application lines and `8,764` lines of tests.

That bloat is the textbook symptom of **reinventing the wheel**. Ruby on Rails is one of the most complete web frameworks ever built: whenever you are in doubt prototyping any web application, Rails has you covered out of the box, from Active Record to Active Storage, from Action Cable to Hotwire, down to attribute encryption, rate limiting, and background queues.

Topcoat (`0.12.1`), by contrast, is a young and deliberately slimmer framework: it handles the HTTP server, routing, origin-header CSRF protection, sessions, encrypted cookies, typed forms, server templates, Tailwind v4, Fluent localization, and basic SMTP mail very cleanly, while expecting you to plug community crates on top for the rest. When you fail to demand that the agent check Topcoat's built-in modules and `crates.io` before writing code, an LLM defaults to the fastest statistical path: writing entire infrastructure subsystems from scratch inside `src/`.

![Three-column comparison tracing FrankMega from the batteries-included Rails 8.1 monolith to the 26,104-line bloated Rust v2.0 port and the idiomatic crate-backed v2.1 overhaul](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/frank-mega-licoes/frankmega-three-stages-en.png)

Auditing the `v2.0.0` tree closely revealed thousands of lines that had no business living inside an application repository:

* **`src/middleware/session_csrf.rs` (1,262 lines):** a custom hidden-token CSRF layer, `_method=delete|patch` form-body rewriter, and bespoke session/flash cookie manager ignoring the built-in modules Topcoat already shipped.
* **`src/services/mime_sniffer.rs` (953 lines):** a custom magic-byte scanner, ZIP archive reader, and Microsoft CFB/OLE container parser hand-written to imitate Rails's Marcel gem.
* **`src/crypto/rails_verifier.rs` (781 lines):** a bespoke reimplementation of `ActiveSupport::MessageVerifier` using PBKDF2-HMAC-SHA1 key derivation solely to read Ruby-formatted signed cookies and tokens.
* **`src/config.rs` (655 lines):** repetitive imperative `env::var` boilerplate carrying dead Rails-era environment keys.
* **`src/crypto/webauthn_compat.rs` (649 lines):** a raw CBOR COSE public-key parser matching the `webauthn-ruby` gem layout and calling `WebauthnCore::new_unsafe_experts_only`.
* **`src/middleware/rate_limit.rs` (609 lines):** a hand-rolled `Mutex<HashMap>` request limiter imitating `Rack::Attack`.
* **`src/services/filename_sanitizer.rs` (567 lines), `src/services/mailer.rs` (475 lines), and `src/crypto/ar_encryption.rs` (384 lines):** custom upload filename sanitization, manual HTML email string builders bypassing `view!`, and a clone of `ActiveRecord::Encryption`'s zlib-compressed AES-256-GCM JSON envelope.
* **Bespoke formatters and redundant unit tests:** custom Latin transliteration tables, hand-coded relative-time pluralizers, manual byte-unit formatting, and over a thousand lines of low-level unit tests duplicating behaviors already verified by the end-to-end HTTP integration suite.

In my previous write-up I remarked that if no human reads this code daily, having 4,000 or 14,000 lines felt harmless. Thinking it through a few days later made the flaw obvious: hand-rolled infrastructure burns agent context window on every future session, widens the security attack surface across cryptography and binary parsers, and chains a Rust service forever to the internal wire formats of a retired Ruby container.

## The v2.1 cleanup: mapping Rails subsystems to mature community crates

I went back and refactored FrankMega across 18 atomic commits, keeping the full HTTP router integration suite green at every step under one rule: **delete every hand-rolled duplicate, lean fully on Topcoat's built-in features, and bring in popular, well-supported Rust community crates** for everything else in Rails's feature set.

That sweep **removed 9,038 lines** of hand-rolled subsystems, Rails wire-format shims, and redundant unit tests: the repository shrank from `26,104` down to **`19,465` raw lines of Rust** (**-6,639 lines / -25.4%**), trimming application code from `14,604` to **`12,319` lines** (-16.3% Rust production code) and test code from `8,764` to **`5,458` lines** without losing a single HTTP integration test. We deleted three entire modules (`rails_verifier.rs`, `webauthn_compat.rs`, and `active_storage.rs`), shrank `session_csrf.rs` from `1,262` down to `468` lines, dropped **all 10 low-level compatibility crates** (`pbkdf2`, `hmac`, `sha1`, `md-5`, `flate2`, `aes-gcm`, `infer`, `ipnet`, `webauthn-rs-core`, and `webauthn-rs-proto`, plus `indexmap`), and eliminated every call to `new_unsafe_experts_only`. The `12,319` application lines remaining today reflect normal idiomatic Rust without runtime reflection magic: roughly `3,500` lines are compile-time checked `view!` HTML templates, and around `2,800` lines are explicit SQL queries and domain validations.

![Four-quadrant architectural map pairing each Ruby on Rails 8 subsystem with its equivalent in FrankMega v2.1 combining Topcoat 0.12 and battle-tested community Rust crates](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/frank-mega-licoes/frankmega-rails-to-crates-en.png)

For developers coming from Rails who want to assemble a full-featured web stack on top of Topcoat today, here is the exact mapping of what replaced each piece of the framework:

| Ruby on Rails 8 Subsystem | Topcoat `0.12.1` + Rust Community Equivalent | Practical Engineering Payoff |
| --- | --- | --- |
| **Puma + Thruster + ActionDispatch + CSRF** | `topcoat` (`serve`, `router`, `OriginPolicy`, `TrustedProxies`, `content::Form`) | Native Tokio server, Cloudflare CIDRs, typed forms, and W3C Fetch Metadata CSRF protection |
| **ERB + Layouts + Partials + Helpers** | `topcoat::view!` + `humansize`, `timeago`, `deunicode` | Compile-time typed HTML with context-aware escaping plus 3 crates adding **zero** transitive deps |
| **Propshaft + `tailwindcss-rails` + `I18n`** | `topcoat-build` (Tailwind v4 in `build.rs`) + Fluent (`.ftl`) + `jiff` | SHA-256 fingerprinted assets embedded in the binary, `topcoat l10n check`, timezone-safe dates |
| **Rails 8 `Authentication` + `cookies.encrypted` + `flash`** | `topcoat::session` (`sessions.token_hash`) + `topcoat::cookie::cookie_store` | SHA-256 hashed bearer session cookie plus encrypted flash/2FA store, cutting `session_csrf.rs` from 1,262 to 468 lines |
| **`generates_token_for :password_reset`** | `jsonwebtoken` v12 (`aws_lc_rs` backend) | Stateless 15-min HS256 JWT bound to a `password_digest` prefix (reuses TLS crypto) |
| **`ActiveRecord::Encryption`** | `fernet` (pure-Rust `rustcrypto` backend) | Audited symmetric token encryption for 2FA secrets without pulling C `openssl-sys` |
| **`has_secure_password` + `rotp` + `webauthn-ruby`** | `bcrypt` + `totp-rs` v6 + `qrcode` (SVG) + `webauthn-rs` | `spawn_blocking` bcrypt with anti-timing dummy hash plus safe high-level `Passkey` JSON |
| **ActiveRecord + SQLite3** | `sqlx` `0.9` (async SQLite WAL + `BEGIN IMMEDIATE`) | Single pool with serialized writes and concurrent reads without heavy ORM overhead |
| **Active Storage Disk + `ActiveStorage::Filename`** | `tempfile` (`NamedTempFile::new_in`) + `sanitize-filename` + `tokio-util` | Streaming `<20 MiB` RSS uploads with atomic same-filesystem `persist()` renames |
| **Marcel (upload MIME sniffing)** | `file-format` (0 deps) + `mime_guess` + 35-line XSS guard | Replaced ~900 lines of custom ZIP/CFB parsing while blocking disguised HTML/SVG payloads |
| **`Rack::Attack` + `ActiveSupport::Cache`** | `governor` (lock-free GCRA + `dashmap`) + `moka` (bounded TTL) | Lock-free concurrent rate limiting and memory-bounded ban caching without a global `Mutex` |
| **`allow_browser versions: :modern`** | `woothee` (0 transitive deps) | Battle-tested User-Agent parser replacing brittle hand-written browser regexes |
| **Action Cable + Solid Cable** | `topcoat::sse` (HTTP/2 `EventSource` + `tokio::sync::broadcast`) | Lightweight one-way server-to-browser notifications without WebSockets or SQL polling tables |
| **Active Job + Solid Queue** | `tokio::time::interval` (3 in-process tasks) | Periodic expired-file, session, and ban sweeps without a separate worker process or queue schema |
| **Action Mailer + `URI::MailTo` + `ENV.fetch`** | `topcoat::mail` (`lettre`) + `email_address` + `envy` + `tracing` | RFC 5322 parsing reused from `lettre`, typed `serde` env config, and capability-URL log redaction |

Notice one deliberate filter across that table: keeping the dependency tree tight. Crates like `file-format`, `humansize`, `deunicode`, `woothee`, and `timeago` (configured with `default-features = false, features = ["translations"]` so it skips unmaintained `chrono` and avoids `RUSTSEC-2026-0543`) add **zero transitive dependencies** apiece, while `jsonwebtoken` reuses the `aws_lc_rs` backend already compiled for `rustls`.

## Deliberately breaking Rails conventions

Assuming many of you know Rails inside out, the second major lesson came from examining the database and runtime conventions we inherited. Back in `v2.0.0`, keeping the SQLite file byte-identical to Rails for instant Docker image rollbacks forced our Rust binary to carry generic framework tables that only exist because Rails must serve every imaginable app.

Once we dropped bidirectional compatibility with the old Ruby container and treated FrankMega as a first-class Rust service, we broke several classic Rails conventions on purpose to make the system far simpler:

![Side-by-side schema diagram contrasting the 12-plus SQLite tables inherited from Rails conventions against FrankMega v2.1's 7 pure domain tables with automatic in-place migration on boot](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/frank-mega-licoes/frankmega-schema-simplification-en.png)

1. **Dropping Active Storage's 3 polymorphic tables and Rails's 2 internal metadata tables (12 tables down to 7):** in Rails, attaching a file pulls in `active_storage_blobs`, `active_storage_attachments` (using polymorphic `record_type` and `record_id` columns so any model can call `has_one_attached`), and `active_storage_variant_records`, alongside `schema_migrations` and `ar_internal_metadata`. In FrankMega, **only `SharedFile` ever owns an uploaded file** and image variants do not exist; adding `storage_key` directly to `shared_files` collapsed the entire database to **7 pure domain tables** (`users`, `sessions`, `webauthn_credentials`, `invitations`, `shared_files`, `allowed_mime_types`, and `bans`).
2. **Automatic in-place boot migration without moving disk blobs:** to make upgrades effortless for existing Rails and `v2.0.0` deployments, `schema::bootstrap` checks on startup whether `active_storage_attachments` still exists in SQLite. When found, it adds `shared_files.storage_key`, copies every 28-character base36 key across via SQL, drops all five legacy Rails tables, and leaves every blob under `/rails/storage/ab/cd/<key>` untouched on disk.
3. **SQLite `ON DELETE CASCADE` and the legacy Active Record foreign-key trap:** historically, Rails enforces cascades in Ruby callbacks (`has_many :sessions, dependent: :destroy`) and creates SQLite tables without SQL-level `ON DELETE CASCADE`. Fresh `v2.1` databases declare `ON DELETE CASCADE` directly in SQL, and commit `67c529d` hardened upgrades for older volumes created by Rails 8: because SQLite retains the legacy `CREATE TABLE` definitions lacking cascade clauses, `delete_user_cascade` runs explicit child deletes inside the same `BEGIN IMMEDIATE` transaction, while bootstrap resets legacy Ruby-formatted `otp_secret` and `webauthn_credentials` rows so upgraded accounts never get locked out.
4. **Eliminating hidden `authenticity_token` inputs and `_method=delete|patch` form spoofing:** Rails injects hidden CSRF tokens into every form and relies on `Rack::MethodOverride` to fake `DELETE` and `PATCH` verbs from HTML forms. Enabling `topcoat::router::OriginPolicy` at the router entry (verifying W3C `Sec-Fetch-Site` and `Origin` headers against allowed hosts) alongside `SameSite=Lax` cookies, our `woothee` modern-browser gate, and native `POST` routes wiped out nearly 800 lines of form middleware and multipart field-order buffering.
5. **HTTP/2 SSE and three in-process Tokio timers in place of Solid Cable and Solid Queue:** Rails spins up bidirectional WebSockets and a separate worker process with dedicated SQL polling tables even for one-way UI alerts and trivial periodic sweeps. Behind a Cloudflare Tunnel speaking HTTP/2, a `topcoat::sse` (`EventSource`) stream handles live browser updates while three `tokio::time::interval` loops inside the same `5 MiB` binary purge expired files, sessions, and bans without risking a worker dying silently as happened in the original Rails container.
6. **Retiring dead Ruby-era environment variables:** we removed `RAILS_ENV`, `RAILS_MAX_THREADS`, `WEB_CONCURRENCY`, `SOLID_QUEUE_IN_PUMA`, `RAILS_MASTER_KEY`, and `ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY`, consolidating configuration into typed `serde` structs via `envy` around `SECRET_KEY_BASE` (keeping legacy separate encryption keys strictly optional).

## How to prompt coding agents so they stop reinventing the wheel

As I said at the start, the whole point of documenting this follow-up is helping you avoid the exact trap I stepped into. Modern coding agents optimize relentlessly for completing your literal instruction: if you say "convert from X to Y and keep everything 1:1", the path of least statistical resistance for the model is translating every behavior line by line inside your repo without pausing on its own to survey the target language's crate ecosystem ([which ties directly into what I wrote in Clean Code for AI Agents](/en/2026/04/20/clean-code-for-ai-agents/) and [how to talk to Claude Code effectively](/en/2026/04/15/how-to-talk-to-claude-code-effectively/)).

Whenever you migrate from a batteries-included framework (Rails, Laravel, Django, Spring) to a slimmer modular stack (Topcoat, Axum, Go stdlib, Hono), put these four explicit guardrails into both your opening prompt and your project's `AGENTS.md` or `CLAUDE.md`:

```markdown
## Migration Architecture & Dependency Guardrails
1. Separate product parity from wire-format parity: preserve routes, UX, and security guarantees,
   and DO NOT emulate the old framework's internal serialization envelopes, signed cookie formats,
   or polymorphic tables. Write an explicit one-time boot migration for legacy volumes instead.
2. Mandatory crate map before code: before creating any file under `src/`, list every implicit
   subsystem from the source framework (sessions, CSRF, crypto, 2FA, WebAuthn, MIME, uploads,
   rate limiting, caching, i18n, timers) and map each one to target-framework built-ins or a
   mature crate, verifying a clean `cargo audit` and minimal transitive dependencies.
3. No hand-rolled plumbing or duplicate unit tests: NEVER write custom crypto, CSRF layers,
   magic-byte/ZIP parsers, sanitizers, rate limiters, or humanizers when a vetted solution exists,
   and do not add redundant unit tests duplicating end-to-end HTTP integration coverage.
4. Challenge inherited conventions: audit every legacy database table and propose collapsing
   generic framework tables (such as polymorphic attachments or SQL job queues) that are overkill
   for this specific domain, executing each replacement in atomic test-gated commits.
```

Those thirteen lines at the start of the session would have saved me the entire detour from `v2.0.0` to `v2.1`. Forcing the agent to present a mapping table covering target-framework built-ins and community libraries **before** touching `src/` turns architectural review into a five-minute plan check and prevents 9,000 lines of bespoke boilerplate and duplicated tests from ever being born.

## Conclusion: great for small projects, never big-bang (Jack the Ripper's philosophy)

Let me close by repeating the conclusion from my previous article loud and clear, reinforced now by the scars from `v2.1`. This workflow shines on **small, self-contained projects** and **greenfield applications** starting fresh in Rust with Topcoat; **I remain firmly against reckless big-bang migrations** on large production systems.

Notice how even on a tiny home-server utility like FrankMega, where I am the sole administrator and data owner, simplifying the schema exposed tricky real-world data migration edge cases: legacy SQLite foreign keys lacking `ON DELETE CASCADE`, 2FA secrets wrapped in old Rails JSON envelopes, and WebAuthn credentials that would lock existing users out if boot migration skipped them. Now multiply that friction by ten years of tax rules, payment integrations, millions of live customers, and undocumented edge cases nobody left in the company remembers.

For real medium and large systems, stick to **Jack the Ripper's philosophy: take it piece by piece**. Slice the monolith into small, well-bounded seams, migrate **one piece at a time**, back every slice with thorough unit tests and full QA sign-off in a staging environment, and build proper DevOps rollout, rollback, and user-data migration pipelines before flipping any production traffic.

Big-bang rewrites remain deeply non-trivial, even with 2026's best coding agents riding shotgun. LLMs speed up mechanical implementation tremendously, and yet software migration will never become a fully automatic button you press without senior engineering judgment: deciding which conventions to break, which ecosystem crates to trust, and how to migrate user data safely still rests on your shoulders. The cleaned-up `v2.1` code and the full [`docs/RAILS_TO_RUST.md`](https://github.com/akitaonrails/FrankMega/blob/master/docs/RAILS_TO_RUST.md) architecture guide are live on the [FrankMega repository](https://github.com/akitaonrails/FrankMega).
