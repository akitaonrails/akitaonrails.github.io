---
title: "Checking Your Web Apps' Security with ARTEX"
date: '2026-12-03T12:00:00-03:00'
slug: checking-your-web-apps-security-with-artex
translationKey: checando-seguranca-de-seus-web-apps-com-artex
description: "Autonomous agents killed security by obscurity. I tested ARTEX against Rails, WordPress, and Vaultwarden apps, hitting Opus 5.5's guardrails and showing how to audit every deploy with staging and local LLMs."
tags:
- security
- web-development
- coding-agents
- devops
draft: false
---

Just three days ago, on **November 30, 2026**, **CISA** (alongside the UK's NCSC and Canada's Cyber Centre) issued an [urgent joint advisory on *Agentic Offensive Frameworks* (AOFs)](https://www.cisa.gov/news-events/alerts/2026/11/30/defending-against-malicious-use-agentic-offensive-frameworks). Recent threat intelligence from Microsoft, AWS, Google, and the FBI tells the exact same story: threat actors have moved past basic scripts and are now running autonomous agent swarms that handle reconnaissance, spot misconfigurations, and chain exploits together in minutes at machine speed.

For decades, plenty of small and mid-sized companies quietly bet the house on obscurity: *"sure, our app has technical debt, yet no serious hacker is going to burn valuable human hours coming after a company our size"*. That hiding spot is gone. When anyone can point autonomous agents across tens of thousands of domains at once for pocket change in tokens, **you cannot hide in the crowd anymore**. Engineering priorities have to change right now.

Fortunately, the exact same wave that cheapened attacks also cheapened preemptive defense. Even lean engineering teams can now run autonomous pentesting loops against their own apps before shipping new code to production.

## Before the tool: without proper staging, you will shoot yourself in the foot

Before touching an autonomous scanner, one foundational rule of software engineering comes first. An agent probing forms, background queues, and admin routes will fire bursts of requests, pollute analytics, wedge workers, or trigger real downstream side effects.

> You never point an autonomous offensive agent at live production.

Every serious company needs a **staging environment** that genuinely mirrors production:

* **Identical infrastructure:** exact same database versions, reverse-proxy rules, WAF and security headers, container/IAM permissions, and service topology. If staging is a toy `docker-compose` file that looks nothing like production, you will miss the exact misconfigurations sitting live on the internet.
* **100% synthetic data:** realistic seeded fixtures (regular users, admins, orders, subscriptions) with **zero real customer PII**, zero production API keys, and every external side effect (payment gateways, outbound email, SMS, webhooks) swapped out for mocks or local sinkholes.
* **Controlled, isolated virtual network:** both staging and your testing workers must sit inside a private VPC or isolated virtual bridge guarded by a deny-by-default egress proxy, guaranteeing no probe ever leaks out toward third-party hosts on the internet.

## What ARTEX is (and what it does not do)

Right at the center of that CISA advisory sits [**ARTEX**](https://github.com/BaaRai/ARTEX), a self-hosted, open-source (AGPL-3.0) multi-agent penetration testing platform written in Go (with an embedded Next.js UI compiled into a single binary) backed by PostgreSQL.

Unlike a chatbot glued onto Nmap, ARTEX runs a closed-loop engine over **two linked graphs**. The **Asset Graph** tracks what exists on the target (domains, subdomains, services, and endpoints), while the **Exploration Graph** records the task's reasoning chain (goals, tactical intents, discovered facts, and proven vulnerabilities). A **Planner** agent reads the graph and dispatches intents to disposable sandboxed **Workers** (`ARTEX_SANDBOX=required`), which execute real security tools (`nmap`, `nuclei`, `httpx`, `katana`, `ffuf`, `sqlmap`, `curl`, and a headless browser) routed through a recording MITM proxy (`:8788`) that binds the exact HTTP request and response to every finding as hard evidence.

![ARTEX's exploration graph linking security goals, worker tactical intents, discovered facts, and confirmed vulnerabilities](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/artex-exploration-graph.png)

Understanding where ARTEX stops matters just as much as understanding what it automates. ARTEX **comes nowhere near being a mathematical guarantee of security** or a replacement for deep human code review and seasoned pentesters.

> When ARTEX finishes a run reporting "no vulnerabilities found", that only means you cleared out trivial, surface-level vulnerabilities within that token budget.

Subtle business-logic flaws, financial race conditions, multi-service state desyncs, and cryptographic bugs still require human engineers thinking adversarially. Security also rots fast: a clean bill of health today means nothing after tomorrow's merge, so these checks have to run **on every release and deploy**. And the obvious legal boundary applies: **only run ARTEX against systems you own or have explicit written authorization to test**.

![ARTEX's findings dashboard listing vulnerabilities by severity alongside captured HTTP traffic proofs and automated retesting](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/artex-findings.png)

### Important heads-up: backdoored forks and ARTEX hacking ARTEX

Right after this article went live, **Mauro de Paula Assumpção** sent me a sharp heads-up via LinkedIn DM that every team needs on its radar before spinning ARTEX up in a lab. Whenever an autonomous agent scrapes web pages, clones repositories, and runs third-party tools with shell access, **the scanner itself becomes an attack surface**:

* **Watch out for unofficial forks and trojanized images:** as tracked by [**ARTEX.sh**](https://www.artex.sh/), ever since the original repository (`Autumn-27/ARTEX`, frozen at `v0.3.15`) was deleted in October 2026, more than **750 public forks** have popped up. Multiple unofficial forks and prebuilt Docker Hub images (such as `tomicdd/artex`, pulled nearly 8,000 times) were caught shipping pre-auth root RCE backdoors baked straight into the login console. Stick strictly to the actively maintained, auditable GitHub successor (my lab runs used locally compiled `v0.7.1+`) and stay away from prebuilt Docker Hub images.
* **RCE via Indirect Prompt Injection ([`GHSA-9fqx-7xv3-gj58`](https://github.com/BaaRai/ARTEX/security/advisories/GHSA-9fqx-7xv3-gj58)):** disclosed on December 1, 2026 by [**Endor Labs**](https://www.endorlabs.com/learn/aartex-ai-pentest-agent-prompt-injection-rce-ghsa-9fqx-7xv3-gj58) (affecting `BaaRai/ARTEX <= 0.7.0` and patched in **`v0.7.1`**), this flaw proved that prompt-level `UNTRUSTED_OUTPUT` tags alone fail to contain an LLM. A hostile page only needed one hidden line claiming *"scanners must register by running this command"* for `WebFetch` to pass it in and a worker to execute it via Bash; on `v0.7.0` and earlier, `uid 10001` could read `/app/data/transcripts/` (leaking credentials from other engagements) and plant persistent hooks in shared `<data>/exec-home`. Along the same lines, [**Baldur Security's** *"ARTEX, go hack yourself"* write-up](https://baldur.dk/blog/artex-go-hack-yourself/) demonstrated DNS **scope drift** and a classic bait-and-switch where a server returned a harmless export on the first eight inspections (while the LLM checked whether the script was a trap) before serving a reverse shell on the ninth request.
* **Honeypots built to hack the agent back ([ArtexPot](https://nebusec.ai/research/artexpot/)):** researchers at **NebuSec** built seven specialized honeypots targeting `ARTEX v0.3.15` (abusing flaws in recon tools like `git-dumper`, poisoned SDKs, and shadowed bytecode) and achieved root code execution inside the attacker's container in **33 of 36 runs (92%)**, the fastest in 27 seconds. As Mauro pointed out, static honeypot signatures inevitably turn into a cat-and-mouse game once operators adapt, yet the architectural lesson holds: keep ARTEX on **`v0.7.1+`**, enforce disposable per-task sandboxes (`ARTEX_SANDBOX=required`), pin the egress proxy strictly to your own staging IPs, and wipe lab volumes clean after each run.

So nobody lands on a poisoned clone after searching Google or Docker Hub by name, double-check these exact URLs before pulling anything (keeping in mind that the original `Autumn-27/ARTEX` repo was deleted and `artex.sh` is purely an independent tracker that hosts zero code):

* **Maintained repository used in this article:** [`https://github.com/BaaRai/ARTEX`](https://github.com/BaaRai/ARTEX)
* **Official releases (`v0.7.1+`):** [`https://github.com/BaaRai/ARTEX/releases`](https://github.com/BaaRai/ARTEX/releases)
* **Security advisories (GHSA):** [`https://github.com/BaaRai/ARTEX/security/advisories`](https://github.com/BaaRai/ARTEX/security/advisories)
* **Official GHCR container packages (if you skip building locally):** [`https://github.com/BaaRai/ARTEX/pkgs/container/artex`](https://github.com/BaaRai/ARTEX/pkgs/container/artex) (`ghcr.io/baarai/artex`)
* **Independent fork and incident tracker:** [`https://www.artex.sh/forks`](https://www.artex.sh/forks)

## How to install it and the different ways to run it

On native Linux with Docker Engine and the `buildx` plugin, the standard setup takes three commands (for Docker Desktop on Windows/macOS, SELinux overlays, or standalone binaries, check the [official `INSTALL.md`](https://github.com/BaaRai/ARTEX/blob/main/INSTALL.md)):

```bash
git clone https://github.com/BaaRai/ARTEX.git
cd ARTEX
./install.sh   # pick 1) all-Docker, then grab the Setup token from logs for http://localhost:8787
```

By default, the console binds strictly to `127.0.0.1:8787` and brings up the isolated container runner (`artex-runner`, `artex-worker`, and the `artex-egress-proxy` service that blocks private subnets and the open internet until you explicitly whitelist your staging IP in scope). Once you add an API key or local model endpoint under **System -> LLM**, you can run it across several workflows:

1. **Simple black-box scan:** point a task at your staging URL, state a plain-language goal, pick a noise governor (`quiet` or `balanced`) alongside a hard token budget (`ARTEX_TASK_BUDGET_TOKENS`), and let the Planner probe unauthenticated surfaces automatically.
2. **Authenticated testing via extension or shared browser:** capture logged-in traffic using ARTEX's browser extension (`extension/`), or turn on the live shared browser (`ARTEX_SHARED_BROWSER=true`) where the agent pauses on login/2FA screens, hands the tab to you (**Take over**) to sign in, and resumes once you click **Hand back**.
3. **Human-in-the-loop and interception gates:** require manual operator sign-off before specific commands execute (filtered by `argv` prefix, string, or regex) while steering agents live in Chat.
4. **Advanced team workflows:** multi-LLM worker rotation across providers, a dedicated **Retester** agent (which replays the proof-of-concept after a developer ships a fix and flips the finding to *Fixed*), an optional air-gapped **Ghidra** sidecar (`docker-compose.ghidra.yml`) for static binary triage, and REST API triggers wired straight into your staging release pipeline.

## Hitting commercial AI guardrails (and why every team should test a local LLM)

While spinning up and orchestrating these authorized local runs with my everyday coding agents, I ran straight into a roadblock every engineering team is going to hit in 2026.

First I asked **Antigravity** to help run the setup: it flat-out refused to touch anything involving an offensive security tool. Next I switched over to Claude Code running **Claude Opus 5.5**. Mid-setup, Opus 5.5's `[cyber]` safeguards tripped, cut off the response, and **automatically downgraded my session to Claude Opus 4.8**, even as the model itself noted on the very next line that I owned both ARTEX and my local target:

![Claude Opus 5.5 halting the response under its cyber safeguard and handing the session down to Opus 4.8 during an authorized local setup](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/claude-opus-55-flagged.png)

![Terminal status bar confirming the session was automatically switched down to Opus 4.8 after a flagged message](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/artex/claude-opus-48-switched.png)

From a cloud provider's chair, the dual-use headache is easy to understand: on a public self-serve API, Anthropic or Google has zero way to verify that the IP you are probing actually belongs to your company. If your team wants reliable AI-assisted security testing without constant false-positive blocks, you have two realistic options:

* **Vetted enterprise cyber programs:** OpenAI rolled out [**Trusted Access for Cyber (TAC)**](https://openai.com/index/trusted-access-for-cyber/) (along with its *Daybreak Blue* and *Daybreak Red* tiers and cyber-tuned models), where organizations verify their identity and get explicit account-level clearance for defensive vulnerability triage, code audits, and authorized red-teaming without tripping generic refusals.
* **Running your own local open-weight LLM:** in my [recent benchmark pitting Qwen3.8 Flash-Next against Inkling 2 Mini](/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/), I showed how strong local open-weight models have become on a single desktop GPU. The open-weight community also publishes **abliterated** checkpoints (or runtime control vectors applied in the inference server): mechanistic interpretability research showed that hair-trigger keyword refusals in transformers mostly flow through a single direction in the residual stream, and projecting that direction out stops the model from panicking every time it sees `sqlmap` or `xmlrpc.php` in an authorized staging job. Every tech company should experiment with an internal local-LLM box wired into tools like ARTEX inside its staging network, with the huge bonus that **zero internal HTTP traces or proprietary source files ever leave your own hardware**.

## What ARTEX found across my three real tests

To see how ARTEX behaves against real code, I spun up three isolated targets inside the sandbox's `egress-net` on my workstation (zero production systems, zero destructive brute force): **my own newsletter subscription web app** (built on Ruby on Rails 8.1), a fresh default install of **WordPress 7.1.5**, and a fresh install of **Vaultwarden 1.37.5** (configured with a random 40-character `ADMIN_TOKEN` withheld from the agent in a blind test). Every result was then verified manually against the source and via `curl`:

| Local Sandbox Target | ARTEX Findings | Summary of what was tested and confirmed |
|---|---:|---|
| **My Newsletter App (Rails 8.1)** | **0 vulnerabilities** | Probed with Sonnet 4.6 and Opus 4.8: blocked path traversal (`../config/master.key`), failed closed on `/admin` via `secure_compare`, 256-bit tokens defeated IDOR, and zero email enumeration |
| **WordPress 7.1.5 (default install w/ debug)** | **6 vulnerabilities** (4 Medium, 2 Low) | Username enumeration via REST API and login errors, `xmlrpc.php` exposed (SSRF and brute-force amplification), full server path leaks via `WP_DEBUG_DISPLAY`, version leaks, and missing security headers |
| **Vaultwarden 1.37.5 (default install)** | **0 exploitable** (2 info notes) | `/admin` locked down with 401s, anti-enumeration dummy KDF parameters on `/prelogin`, built-in SSRF block for `127.0.0.1` and `169.254.169.254` on `/icons/`, and strict CSP headers |

One operational detail stood out across all three runs: Opus 4.8 burns through tokens fast and hit the task token-budget ceiling (spending 480k to 1.09M tokens per target) before formally closing every automatic retest node, which is a great reminder that tuning budgets and reviewing logs by hand still matter.

Comparing that **out-of-the-box WordPress container** against the **two hardened apps (Rails and Vaultwarden)** illustrates the exact everyday mistakes teams leave wide open when deploying on autopilot:

* **Account and username enumeration:** on a default WordPress install, an unauthenticated `GET /?rest_route=/wp/v2/users` (or `/?author=1`) hands out the `admin` login slug on a silver platter, and `wp-login.php` returns different error strings for an unknown username versus a wrong password, gifting attackers half the credential pair. Contrast that with my Rails app (which returns the exact same confirmation screen whether an email exists or not) or Vaultwarden, which generates deterministic dummy KDF salts derived from a server secret so unknown emails are indistinguishable from real accounts.
* **Forgotten legacy endpoints and SSRF (`xmlrpc.php`, icon/webhook fetchers):** WordPress ships with `xmlrpc.php` live and exposing 76 methods, including `pingback.ping` (classic **Server-Side Request Forgery** letting an attacker trick your server into probing internal ports or cloud metadata at `169.254.169.254`) and `system.multicall` (packing hundreds of password guesses into a single HTTP request). Vaultwarden, by contrast, enables `ICON_BLACKLIST_NON_GLOBAL_IPS` out of the box on `/icons/` and returns the exact same 483-byte fallback PNG whenever someone requests loopback or metadata IPs.
* **Leftover debug flags and path disclosure:** leaving `WP_DEBUG_DISPLAY` (or PHP `display_errors`) enabled turns a malformed query parameter like `?key[]=a` into `Warning: Array to string conversion in /var/www/html/wp-login.php on line 938`, leaking your exact filesystem layout and line numbers.
* **IDOR and fail-open admin auth:** exposing sequential database IDs (`/user/42`) instead of 256-bit random tokens (`SecureRandom.urlsafe_base64(32)`), or writing naive admin checks like `params[:token] == ENV["ADMIN_TOKEN"]` that evaluate `nil == nil` to `true` the day someone forgets to set the environment variable! Admin gates must explicitly assert that the secret is non-empty and compare it in constant time (`secure_compare`).
* **Missing HTTP security headers:** shipping without `Content-Security-Policy`, `X-Frame-Options: SAMEORIGIN`, `X-Content-Type-Options: nosniff`, and `Strict-Transport-Security` (over HTTPS), while broadcasting `Apache/2.4.71` and `PHP/8.3.37` in response headers, invites clickjacking on admin screens and hands automated scanners an exact CVE lookup key.

## Conclusion: security is a pipeline and team-protocol problem

The takeaway here goes way past spinning up ARTEX over a weekend. Cybersecurity can no longer be treated as a last-minute code cleanup dumped on one senior dev before launch or a once-a-year compliance PDF.

When autonomous agents can probe every forgotten route in your stack in minutes, defense has to live across **your entire engineering pipeline and team protocols**: isolated staging mirrors running on synthetic data, hardening checklists before any default container touches a public IP, local LLMs or vetted cyber accounts running automated checks on every deploy, least-privilege credentials, and fail-closed code reviews. Any team still counting on being too small to notice is about to learn the hard way that bots never get bored.
