---
title: "I Rewrote My Frank Mega, from Rails to Rust/Topcoat"
date: '2026-12-10T17:00:00-03:00'
slug: i-rewrote-my-frank-mega-from-rails-to-rust-topcoat
translationKey: reescrevi-meu-frank-mega-de-rails-pra-rust-topcoat
description: "I rewrote FrankMega from Rails 8 to Rust with Topcoat in one afternoon, as a drop-in container swap: 7x smaller image, 11x faster boot, 24x less memory. For a new, small project, Rust is enough. Big bang rewrites, no."
tags:
- rust
- rails
- programming-languages
- frank
draft: false
---

Back in February I wrote about how I built [**FrankMega**](/en/2026/02/21/vibe-code-built-a-mega-clone-in-rails-in-1-day-frankmega/), a stripped-down Mega clone for my home server. The idea is simple: I upload a file, get a link with an expiration date and a download counter, send it to family or friends, and the file disappears on its own after 24 hours at most. Only people I invite get in, with a password, 2FA and passkeys, behind a Cloudflare Tunnel.

It was born in **Rails 8**, with SQLite, Tailwind and Hotwire, in about 3 hours of development with Claude Code. It's been up ever since, and it's the kind of app I use every week without giving it a second thought.

Today I threw Rails out and rewrote the whole thing in **Rust**.

## Dynamic languages in the LLM era

For a few weeks now I've been talking, mostly in passing, about the future of dynamic languages. Earlier this month I [posted this on X](https://x.com/AkitaOnRails/status/2128181704942662114):

[![Akita's post on X: the whole point of dynamic languages and their frameworks (Django, Laravel, Rails) was to improve human productivity; with LLMs that limitation is gone, so we can forego ergonomics and focus on performance and scalability alone](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/10/frank-mega-rust/akita-tweet-linguagens-dinamicas.png)](https://x.com/AkitaOnRails/status/2128181704942662114)

The trigger was the launch of [**Laravel Rust**](https://laravel.com/blog/introducing-laravel-for-rust) on December 1st. Taylor Otwell himself announced the first beta: a reimplementation of Laravel in idiomatic Rust, built on Axum and Tokio, with near feature parity with Laravel PHP. His reasoning is the most interesting part:

> *"Laravel Rust is built with the forward-looking perspective that humans will increasingly neither write nor manually read application code at scale. In that world, strong guardrails, strict compilers, and batteries-included conventions matter more than ever."*

When the creator of the most popular PHP framework in the world says humans won't be writing or reading application code at scale anymore, and rewrites his own framework in a strict, compiled language because of it, I think we can stop pretending nothing is happening. Dynamic languages are going to lose most of their appeal in the very near future.

### What dynamic languages were for

The whole premise of Ruby, Python, PHP and JavaScript was always **human happiness and productivity**. Matz talked about it openly when he created Ruby. And it made perfect sense.

It would have been madness to build the last two decades of web applications, at the speed they kept changing, in low-level languages like C or C++. The cost of every new feature, every pivot in the product, every refactoring, would have been prohibitive. I explained this in detail in [Akitando #136](/2023/01/18/akitando-136-python-java-rust-qual-a-diferenca-discutindo-linguagens/) (in Portuguese):

{{< youtube id="MI9cdxETA4c" >}}

But, as I've been writing throughout 2026, everything changed. It's abundantly clear that most mundane programming is going to be done automatically by LLMs and their agents.

I proved it on myself. There are almost **2 million lines of code** spread across my public GitHub projects this year. I didn't write a single line of code in 2026, didn't open a text editor all year, and I've never been more productive.

### Why Rust

In the beginning, on instinct, I built several projects in Ruby on Rails: FrankMD, FrankMega, Frank Investigator. Rails is still, by a long shot, the best end-to-end web framework out there. But for a few months now I've been defaulting to **Rust** for everything.

Rust isn't perfect. It isn't as low level as C, but it keeps the most important qualities: raw performance, and on top of that it deals with security and memory corruption problems that have dogged C for decades. It also isn't as high level as the dynamic languages.

In my opinion, Rust's ergonomics are trash. I hate writing Rust code, and I'd be miserable if I had to maintain large Rust codebases all day long.

Fortunately, LLMs don't care which language we pick. They're equally good at most of them. So Rust's ergonomics stop being a problem.

> After months of LLM-driven Rust coding, I'm very confident there's no software development problem I can't solve with LLMs and Rust alone.

## The test: rewriting FrankMega

So I decided to run a small test. Fair warning: this is **anecdote-level**, one test, on a small app. Don't take it as gospel.

I took FrankMega and asked for the whole thing to be rewritten in Rust using [**Topcoat**](https://github.com/tokio-rs/topcoat), the new web framework that came out of the Tokio organization on GitHub.

### What Topcoat is

The README describes Topcoat as *"a modular, batteries-included Rust framework for building full-stack apps"*. The idea is to have in Rust the package Rails and Laravel deliver:

- **Server-rendered templates** with the `view!` macro, mixing HTML with Rust control flow. Components can be `async` and query the database directly, with no separate API layer.
- **Reactivity without WebAssembly**: typed Rust expressions run on the server on first render and get translated to JavaScript in the browser.
- **Content-hashed assets**, built-in Tailwind with no Node required, fonts and icons.
- **Localization** with Fluent files, **mail**, sessions, cookies, OpenAPI generation, and integration with htmx, Alpine AJAX and Datastar.
- **A CLI** to create projects, format templates and check translations.

The README itself warns that it's *"early-stage and experimental"*, and the roadmap is still missing things like authentication, background jobs and rate limiting. FrankMega needed all three, and they had to be written by hand.

### How the work went

I started at 11:30 AM in **Antigravity**. The first prompt asked it to assess everything before touching anything, write down the plan, and make sure every behavior stayed the same: same database, same paths, same authentication. Right after that I asked it to measure the Rails container running on the homelab, to get the "before" numbers for resources, lines of code and test coverage.

Antigravity did the assessment and phase 1 (configuration, Rails-compatible crypto, the SQLite layer and i18n). Early in the afternoon I asked for a handoff and passed the rest to **Claude Code with Opus 5.5**, which did phases 2 through 5:

1. Security layers, login, 2FA and passkey routes, and the UI.
2. Uploads (including chunked ones), downloads, real-time notifications and background jobs.
3. The admin area, removing Rails, clippy in pedantic mode and 95% coverage.
4. A Rust container image, CI and documentation.

Version **v2.0.0** shipped at 4 PM, about four and a half hours after the first prompt, and the same day it replaced the Rails container in production on my homelab.

## A drop-in container swap

The one hard rule was this: anyone who already has FrankMega installed upgrades by **swapping the container image**, with no migration step and no visible change for the user. That meant reproducing, byte for byte, a bunch of things Rails did for free:

- **The same SQLite schema**, including Rails' internal tables (`schema_migrations` and `ar_internal_metadata`).
- **The same Active Storage file layout**: the 28-character base36 keys, the subdirectories from the first 4 characters, the base64 MD5 checksums.
- **Sessions that stay logged in.** The Rust version verifies and issues Rails signed cookies with the same key derivation from `SECRET_KEY_BASE`.
- **2FA secrets** encrypted with ActiveRecord Encryption's AES-256-GCM envelope, with the same key derivation.
- **bcrypt passwords** from `has_secure_password` and **passkeys** in the `webauthn-ruby` gem's format.
- **The same container contract**: same environment variables, UID/GID 1000, port 80, same volumes under `/rails/storage`.
- **The same behavior**: routes, status codes, redirects, flash messages, validation messages in the same order, and the same HTML and CSS.

Before the release there was a live cutover test. A v1.0.2 container creates an admin, uploads a file, creates an invitation and turns on TOTP. Then the v2 image starts on top of the same volume. The Rails session cookie stays logged in, password and TOTP login works against the Rails-encrypted secret, the file downloads byte-identical, and the invitation shows up in the list.

And if something goes wrong, rolling back means pointing the compose file back at the v1.0.2 image. Since the schema didn't change, the same database works with both versions.

### The homelab

For anyone who hasn't been following: my home server runs openSUSE MicroOS with a few dozen Docker containers, which I [migrated with help from Claude Code](/en/2026/03/31/migrating-my-home-server-with-claude-code/) earlier this year. Nothing is exposed directly to the internet: FrankMega runs alongside a `cloudflared` sidecar, and public traffic only arrives through the Cloudflare Tunnel.

On a home server shared with dozens of other services, memory and boot time matter. That was one of the reasons for the test.

## Before and after

The measurements run each image in an isolated container on the same host:

| Metric | Rails v1.0.2 | Rust v2.0.0 | Difference |
|---|---:|---:|---:|
| Image size | 689 MiB | 100 MiB | **6.9x smaller** |
| Cold boot | 2,864 ms | 253 ms | **11x faster** |
| Warm boot | 2,394 ms | 158 ms | 15x faster |
| Idle memory | 120 MiB | 5 MiB | **24x less** |
| Peak memory after the load run | 215 MiB | 40 MiB | 5.4x less |
| `GET /up` sequential | 672 req/s | 4,898 req/s | 7.3x |
| Login page, 16 concurrent | 747 req/s | 4,967 req/s | 6.6x |
| Logged-in dashboard, 16 concurrent | 371 req/s | 4,023 req/s | **10.8x** |
| 1 MiB upload → landing page → download | 17 cycles/s | 88 cycles/s | 5.2x |

The idle app went from 120 MiB down to 5 MiB. A 600 MB upload and download kept the Rust process under 20 MB of resident memory, because the file goes straight to disk in both directions.

### The code got bigger

Here's the other side:

| | Rails v1.0.2 | Rust v2.0.0 |
|---|---:|---:|
| Application code | ~4,000 lines (Ruby + ERB + JS) | ~14,600 lines (Rust + JS) |
| Test code | 2,036 lines | 8,761 lines |
| Tests | 248 | 254 |
| Line coverage | 92.7% | 95.2% |
| Direct dependencies | 25 gems (~150 in the lockfile) | 30 crates (~480 in the lockfile) |

The Rust version came out about **3.5 times bigger**. Most of the difference is exactly what Rails gave you for free and had to be rewritten compatibly: signed-cookie verification, ActiveRecord Encryption, session, flash and CSRF, multipart limits, rate limiting, file type detection, `number_to_human_size`-style formatting, the WebAuthn credential format.

For me, since I'm not going to read this code, it makes no difference whether it's 4 thousand or 14 thousand lines. For a team of humans maintaining it, it makes a huge difference. It's the same argument from the beginning: Rails' ergonomics save human code, and that cost dropped off my bill.

Builds also got slower. A clean release build takes minutes, versus seconds to rebuild the Rails image with cached gems.

### Bugs found along the way

Porting every behavior exactly, and testing it more carefully, turned up problems in both versions:

- **Expired files weren't being purged in production.** The Rails recurring job wasn't running inside the container. On its first boot, v2 removed 24 files that had expired between September and November.
- **Filenames like `oké.txt` crashed the upload** in an early v2 build, because of a byte-slicing bug in the Windows reserved-name check. Test coverage caught it before release.
- **Missing CSS and JavaScript.** The first v2 image would have served pages with no styles and no scripts. The live cutover test caught it.
- **A vulnerable bundled SQLite** (RUSTSEC-2026-0459) in the first batch of dependencies. `cargo audit` in CI flagged it, and the fix (moving to sqlx 0.9) went in before the deploy.

The first one is the funniest: the Rails app had a silent bug for months that only surfaced because the rewrite checked every single behavior.

## So should you rewrite everything in Rust?

I stand by what I've always said: for medium and large companies, **giant rewrites aren't worth it**, not even with LLMs.

In a big rewrite, all the experience accumulated over the years goes out the door along with the code:

- the user tickets solved by support;
- the feedback baked into every corner of the product;
- the research and development effort that explains why every weird thing is the way it is.

All of that starts from scratch in a new codebase, and the risk of disrupting a large operation is way too high. FrankMega worked out because it's small, has one main user (me), a cutover test that fits in an afternoon, and a rollback that's a one-line change in the compose file.

> Smaller, focused rewrites, yes. Big bang rewrites, no.

Now, for a **new, small** project, you can start in Rust with Topcoat, no problem. That's what I learned today: the framework is still young and missing pieces, but the LLM writes the missing pieces, and the result comes out lighter on memory, faster, and easier to put into production than the Rails equivalent.

The code is on [FrankMega's GitHub](https://github.com/akitaonrails/FrankMega), and the full migration write-up, with the architecture mapping and upgrade notes, is in [`docs/RAILS_TO_RUST.md`](https://github.com/akitaonrails/FrankMega/blob/master/docs/RAILS_TO_RUST.md).
