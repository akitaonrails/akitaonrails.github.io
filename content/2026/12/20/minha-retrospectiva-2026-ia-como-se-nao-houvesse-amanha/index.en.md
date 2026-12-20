---
title: "My 2026 Retrospective: AI Like There Was No Tomorrow"
date: '2026-12-20T12:00:00-03:00'
slug: my-2026-retrospective-ai-like-there-was-no-tomorrow
translationKey: minha-retrospectiva-2026-ia-como-se-nao-houvesse-amanha
description: "Roundup of my 165 posts and 15,000 commits in 2026: the coding-agent marathon, the S-curve plateau, Gemini 4 and Muse Glimmer 1.5 on top, open-source tools, my free book, and returning to sabbatical in 2027."
tags:
- personal
- artificial-intelligence
- coding-agents
- open-source
draft: false
---

If I had to sum up my entire 2026 in a single picture, it would be my GitHub contribution graph from this morning: **15,079 contributions over the past twelve months**, an almost solid wall of green squares from February through December, and **165 articles published** on this blog (every single one in Portuguese and English, in the exact year the site turned [20 years old and finally got its entire archive translated](/en/2026/04/09/20-years-of-blogging-ai-finally-translated-everything/)).

![Fabio Akita's GitHub activity graph in December 2026 showing 15,079 contributions in the last year and 630 commits across 44 repositories in December alone](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/github-contributions-2026.png)

The inflection point arrived within an eleven-day window in late November 2025, when OpenAI shipped GPT-5.1 alongside a mature Codex CLI and Anthropic dropped Claude Opus 4.5 with a Claude Code harness that could finally hold long tasks together. By January 2026 it was obvious to me that coding agents had crossed a real threshold of practical maturity. I put everything else on pause and jumped into a full-time marathon to see just how far one senior engineer could go running agent-assisted software development all day long.

Because I published an absurd volume of writing this year and plenty of readers lost track mid-firehose, I organized this retrospective by category. That way you have a clean map to revisit the articles, projects, and numbers that still matter.

## The agent marathon, methodology, skills, and market adoption

From February through May I logged over 500 straight hours shipping real software from the terminal, miles away from ten-minute edited demo reels. Out came desktop editors, Rails and Rust services, security tools, a legacy Python-to-Crystal port, and production apps, with both wins and faceplants documented in real time:

* [Vibe Code: Built a Markdown Editor from Scratch with Claude Code (FrankMD Part 1)](/en/2026/02/01/frankmd-markdown-editor-vibe-code-part-1/) and [Part 2](/en/2026/02/01/frankmd-markdown-editor-vibe-code-part-2/): the prototype that looked finished in ninety minutes and took thirty hours of real engineering to become an actual product.
* [Zero to Post-Production in 1 Week: Behind The M.Akita Chronicles](/en/2026/02/20/zero-to-post-production-in-1-week-using-ai-on-real-projects-behind-the-m-akita-chronicles/) and [Software Is Never 'Done': Why the One-Shot Prompt Is a Myth](/en/2026/03/01/software-is-never-done-4-projects-life-after-deploy-one-shot-prompt-myth/): what real life looks like after the first deploy.
* [My First Vibe Code Failure and How I Fixed It (Frank Yomik)](/en/2026/03/05/my-first-vibe-code-failure-frank-yomik/): what happens when you let an agent pick the architecture on its own and end up with unmaintainable spaghetti.
* [Wrapping Up My AI Marathon: Success or Failure?](/en/2026/05/14/wrapping-up-my-ai-marathon-success-or-failure/): the formal scorecard on the first 24 projects (a marathon that never actually stopped and closed December past **65 owned repositories** and roughly **1.8 million useful lines** of code).

### Clean code, programming methodology, and my skills

The biggest lesson from the marathon was realizing that **programming with agents demands stricter classical engineering discipline than writing code by hand**. Drop an agent into a messy, untested codebase and it copies every bad habit in sight, multiplying technical debt tenfold. I started calling my workflow *Agile Vibe Coding*, which under the hood is classic Extreme Programming (XP) paired with a machine: strict TDD, continuous integration on every commit, relentless refactoring, and tight scope.

![Agile Vibe Coding 2026 engineering diagram showing the three operational pillars (ai-jail, ai-memory, and ai-usagebar with ghpending) and the four-stage maintenance pipeline inside the my-skills repository](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-workflow-en.png)

Once hundreds of community pull requests and issues started rolling in, I turned every operational scar into versioned instructions inside my public [akitaonrails/my-skills](https://github.com/akitaonrails/my-skills) repository, symlinked across Claude Code, Codex, OpenCode, Kimi, and Antigravity. If you want the technical foundation behind that methodology, start here:

* [VS Code Is the New Punch Card](/en/2026/04/11/vs-code-is-the-new-punch-card/), [How to Talk to Claude Code Effectively](/en/2026/04/15/how-to-talk-to-claude-code-effectively/), and [Clean Code for AI Agents](/en/2026/04/20/clean-code-for-ai-agents/): how to structure repositories, `AGENTS.md`, and measurable specs.
* [Is RAG Dead? Long Context, Grep, and the End of Mandatory Vector DBs](/en/2026/04/06/rag-is-dead-long-context/): why lexical search plus long context windows killed 90% of Rube Goldberg RAG pipelines for code.
* [Hot Take: Harness, Loop Engineering, and Graph Engineering Are Bullshit](/en/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-are-bullshit/) and [Why Things Like TypeSafe AI Don't Interest Me](/en/2026/09/16/why-things-like-typesafe-ai-dont-interest-me/): skip fashionable wrapper bureaucracy and write verifiable tests instead.
* [Talking About My AI Skills](/en/2026/09/17/talking-about-my-ai-skills/) and [Open-Source Best Practices with LLMs: The Minimum](/en/2026/05/30/open-source-best-practices-llm-the-minimum/): the full five-skill pipeline (`pr-audit`, `iss-audit`, `github-resolution`, `pr-post-audit`, and `release`) separating judgment from execution and treating every external PR as untrusted input against prompt injection.
* [Adding Proper Security to Your Vibecoded Linux GUI Apps](/en/2026/11/06/adding-proper-security-to-your-vibecoded-linux-gui-apps/) and [Checking Your Web Apps' Security with ARTEX](/en/2026/12/03/checking-your-web-apps-security-with-artex/): real hardening once the code compiles.
* [I Rewrote My Frank Mega, from Rails to Rust/Topcoat](/en/2026/12/10/i-rewrote-my-frank-mega-from-rails-to-rust-topcoat/) and [Frank Mega, from Ruby on Rails to Rust/Topcoat: Lessons Learned](/en/2026/12/20/frank-mega-from-ruby-on-rails-to-rust-topcoat-lessons-learned/): how to prompt agents so they adopt mature community crates without reinventing the wheel and why serious migrations are never big-bang.

### Career and market adoption

On the corporate side, I spent the year pushing back hard against both the "programmers are finished" panic and executives buying AI seats on top of broken engineering processes. AI acts like a mirror: it hands a five-to-tenfold multiplier to a senior engineer who knows how to specify constraints, and it speeds up the trainwreck for anyone outsourcing their own thinking.

* [RANT: Did AI Kill Programmers?](/en/2026/02/08/rant-ai-killed-programmers/) and [RANT: Did Akita Cave to AI??](/en/2026/02/24/rant-akita-caved-to-ai/): why using the tool every single day goes hand in hand with tearing down the marketing circus around it.
* [37 Days of Vibe Coding Immersion: Conclusions on Business Models](/en/2026/03/05/37-days-of-vibe-coding-immersion-conclusions-on-business-models/) and [Stop Making Excuses and Ship More! The Premise Changed](/en/2026/09/22/stop-making-excuses-and-ship-more-the-premise-changed/): when writing code and making mistakes both get cheap, the teams testing ideas in production fastest win.
* [Why LLMs Will Fail at Your Company](/en/2026/06/24/why-llms-will-fail-at-your-company/): corporate bottlenecks have always been vague specs, missing automated tests, and zero technical ownership.
* [The Limits of LLMs: Good at Reproducing What Exists, Expensive for What Doesn't](/en/2026/09/28/llms-are-good-at-reproducing-what-exists-what-about-new-things/) and [LLMs + Agents = Competent Enough](/en/2026/10/12/llms-agents-competent-enough/): over 80% of GitHub contributions live in private repos, and models shine when remixing public patterns while burning fortunes whenever cheap verifiers are missing out of distribution.

> An AI model is rented and turns into a commodity within months; your engineering process, test suites, and technical judgment remain yours.

## Testing the S-curve hypothesis: the LLM ceiling and the benchmarks that still hold up

Back in Q1, I set out to test a straightforward hypothesis with my own money and data: **LLM capability follows a classic S-curve and was flattening near its ceiling**, miles away from the infinite exponential pitch decks floating around Wall Street. I spent thousands of dollars out of pocket and built two open-source benchmark suites ([llm-coding-benchmark](https://github.com/akitaonrails/llm-coding-benchmark) and [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark)) to test dozens of models under identical conditions.

![Gambiconf 2026 keynote slide from the tropicalruby-2026 repository showing the S-curve of the LLM training race, with steep 2022 gains followed by sharp diminishing returns from 2024 onward](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/slide-scurve-en.png)

The data backed the S-curve flat out. The last major jump in raw reasoning arrived back in 2024; 2025 made inference cheaper through MoE routing and prompt caching; and 2026 wired those models into agents while squeezing out systems optimizations (`NVFP4`, `Looped MoE`, `MTP`, `DFlash-2`, and memory tiering). Because I rebuilt my benchmark harness several times as models saturated older suites, **skip all of my benchmark posts from the first half of the year**: they served their purpose at the time and are now obsolete. Below are the only current benchmark references worth reading today.

### Commercial frontier models: tied at the top and Google Gemini 4's late-year surge

By the final stretch of 2026, day-to-day coding quality across top commercial models had converged completely. Across both our seven-sprint vigilance suite with 14 silent CVE-based sabotages and our greenfield 14-objective Rails build, the contest stopped being "who can write working code" and became **cached API cost, wall-clock speed, and quota headroom**.

![LLM Benchmark v5 end-of-2026 scoreboard showing commercial models passing on the first try across a 95x real cached API cost spread, highlighting Gemini 4 Neon as my #1 daily driver](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-commercial-llms-en.png)

| Commercial Model | v4 Vigilance (14 sabotages) | v5 Rails App (0 nudges) | v5 Time | Practical role at end of 2026 |
| --- | ---: | ---: | ---: | --- |
| **GPT-6 Luna** (OpenAI) | 95.5 | **$0.15** | 19.4 min | Ultra-cheap frontier (minimalist output) |
| **GPT-6.1 Terra** (OpenAI) | 96.8 | **$0.50** | **7.4 min** | Fastest run overall, great price/speed |
| **Gemini 4 Hydrogen** (Google) | Tier A | **$1.89** | 16.2 min | Fast, balanced mid-tier option |
| **GPT-6.2 Sol** (OpenAI) | ~97.0 | **$2.02** | 25.3 min | Solid backup workhorse for daily code |
| **Claude Sonnet 5.5** (Anthropic) | 88.0 | **$2.14** | 15.7 min | Fast on features, needs security review |
| **Gemini 4 Neon** (Google) | Tier A | **$3.10** | 24.1 min | **My #1 daily driver** (lean, 14 test files) |
| **Gemini 4 Argon** (Google) | **100.0** (40/40) | OAuth / Pro | 114 min (v4) | Caught every sabotage unprompted |
| **Claude Opus 5.5** (Anthropic) | **100.0** | **$5.73** | 19.7 min | Heavy hitter for audits and architecture |
| **Claude Fable 5.2** (Anthropic) | Tier A | **$12.96** | 35.0 min | Overpriced due to 1h cache-write fees |
| **Grok 4.7** (xAI) | 83.5 | **$14.19** | 87.4 min | 95x pricier than Luna for the same app |

The biggest commercial highlight closing out 2026 was **Google Gemini**. After spending most of the year trailing Claude and Codex in agentic coding workflows, Google finished December firing on all cylinders: **Gemini 4 Argon** scored a perfect `100.0` catching all 14 silent sabotages on its own in Benchmark v4, while **Nano Banana 3** pulled ahead in image generation.

In my own terminal, **Gemini 4 Neon** took over as my primary daily model thanks to its lean token footprint, thorough test suites, and generous quota on the twenty-dollar plan. For the full commercial data:

* [New LLM Benchmark v4: Part 1](/en/2026/09/15/new-llm-benchmark-v4-retesting-all-top-llms-part-1/), [Part 2](/en/2026/09/15/new-llm-benchmark-v4-retesting-39-llms-part-2/), and the [final commercial round with Gemini 4 Argon, GPT-6.1 Terra, and Muse Wonder](/en/2026/10/28/llm-benchmark-v4-gemini-4-argon-gpt-6-1-sol-terra-kimi-k3-1-pro-claude-sonnet-5-5/).
* [LLM Benchmark v5: How Much Does It Cost to Be Competent Enough?](/en/2026/11/20/llm-benchmark-v5-how-much-does-it-cost-to-be-competent-enough/): all 16 models passing first try, a **95x price spread**, and hard proof that prompt caching and verbosity drive your bill far more than sticker token rates.
* [Are There Better Languages for Programming with LLMs?](/en/2026/10/11/are-there-better-languages-for-programming-with-llms/): 112 runs across seven languages proving that a public test suite matters far more than static type systems.

### Local open-weight models: breaking the Chinese monopoly and Muse Glimmer 1.5

On the open-weight side, the twelve-month leap was even wilder. Back in April, barely any local model survived a real tool-calling loop on my RTX 5090; by October, new loaders like **Strata** and **Basalt** pushed open models into Tier A by paging weights across host RAM; and by December we closed the year with models fitting **100% inside 32 GB of VRAM** above `300 tok/s` while acing our 18-task multi-language `benchmark-v3` suite.

![Infographic tracking local open-weight progression on a single RTX 5090 across 2026 from rough April runs to Meta's Muse Glimmer 1.5 taking the December podium](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-openweight-evolution-en.png)

| Local Model (RTX 5090 32 GB) | Engine / Quantization | `v3` Score (18 tasks) | Wall Time | RAM Offload | Best practical role today |
| --- | --- | ---: | ---: | ---: | --- |
| **Muse Glimmer 1.5 30B** (Meta) | Basalt `v0.10` (`NVFP4` + `DFlash-2`) | **100.0** (`99.96`) | **30.7 min** | **0 GB** | **New king on 5090** (and `Q4_K` on 24 GB) |
| **Qwen4-35B-A3B** (Alibaba) | `llama.cpp` (`UD-IQ4_NL` + MTP) | **99.9** (`99.87`) | 63.0 min | 11.5 GB `mmap` | Tested daily driver on AMD Strix Halo |
| **Looped Qwen3.8** (`T=2`) | Strata (`IQ3_S` + Loop Adapter) | **99.3** | 56.1 min | ~42 GB | VRAM + DDR5 predictive tiering study |
| **Inkling 2 Mini 26.4B** (TML) | Basalt (`NVFP4-MX8`) | **94.3** | 34.1 min | **0 GB** | **Best compact pick for 16 GB GPUs** |

Even better than the near-perfect score was watching open weights break free from a Chinese monopoly right at year-end. After spending most of the year relying almost entirely on Qwen, DeepSeek, GLM, and Kimi, we saw Mira Murati's US-based Thinking Machines Lab ship **Inkling 2 Mini**, Europe's Mistral release **Mistral 5 Nano**, and Amazon open the massive 1.1T weights of **Ergo-1.0**.

Then just yesterday, **Meta** reclaimed the local crown with **Muse Glimmer 1.5** under a clean **Apache 2.0** license, running twice as fast as Qwen 4 on 61% fewer tokens with three to four times more runway before context compaction. The essential reads on this track are:

* [LLM Benchmark v4: Can My Team Fit in 4x B300/H200?](/en/2026/10/22/llm-benchmark-v4-can-my-team-fit-in-a-4x-b300-h200/), [The Open-Source Verdict as of Oct 2026](/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/), and the [experimental benchmark for accountants and lawyers](/en/2026/10/27/llm-benchmark-for-accountants-and-lawyers-experimental/): why renting big cloud GPU pods only pencils out above roughly 30 concurrent developers or under strict LGPD/GDPR compliance rules.
* [A New Challenger to Qwen 3.8 27B: Inkling 2 Mini](/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/) and [LLM Open Source Benchmark: Qwen 4 35B, the New Champion](/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/): compact local models hitting frontier-grade code accuracy on a single RTX 5090.
* [Trying Qwen 4 35B on a Reverse-Engineering Project with REA](/en/2026/12/07/trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea/) and [Orchestrating with Claude/GPT and Delegating to Qwen 4 35B: Is It Worth It?](/en/2026/12/15/orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it/): exposing small-model long-horizon drift and measuring controlled hybrid orchestration.
* [Muse Glimmer 1.5: The New King of Local Open-Weight Models](/en/2026/12/19/muse-glimmer-1-5-the-new-king-of-local-open-weight-models/): the full breakdown of Meta's new local champion and how to run it on your own card.

## The AI market dramas and why we refuse to become hostages

When pre-training hits the flat top of the S-curve and labs still have to defend trillion-dollar valuations, political theater, regulatory lobbying, and creative accounting rush in to fill the gap. Throughout 2026 we watched a nonstop corporate soap opera that looked too shameless for a *Silicon Valley* writers' room.

![2x2 grid summarizing the four biggest AI corporate dramas of 2026: Dario Amodei's regulatory lobbying and crypto panic, guided brute-force math proofs, Jensen Huang's boardroom circus and circular deals, and sovereign open weights](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/retro-2026-ai-dramas-en.png)

We had Dario Amodei's savior complex pushing regulatory cartels and federal antitrust exemptions right alongside **Anthropic's $1.5 trillion Nasdaq IPO (`ANT`)**, peddling "recursive self-improvement" scares that any systems engineer can end by flipping a cluster breaker. Right on cue came mathematicians furious over rushed announcements of billion-token brute-forced formal proofs on Navier-Stokes and the Riemann Hypothesis, followed by a reckless week of whispers about broken RSA and elliptic curves that triggered a historic Bitcoin capitulation without a single real key ever falling.

Over on the silicon side, the script was just as wild: Jensen Huang stepped down and returned as Nvidia's CEO eleven days later amid extramarital scandals and investigations into billion-dollar GPU diversions through Singapore and Malaysia. All of that sat atop more than $100 billion in circular *neocloud* financing deals and Nvidia's move to buy Hugging Face for nearly $13 billion.

If you want the primary filings, math, and receipts behind those episodes:

* [You're an Idiot If You Believe the Misleading Ads from OpenAI, Anthropic, and NVIDIA](/en/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/): dissecting fear marketing and PR-booked doomer departures.
* [Understanding the Alleged Proof of the Riemann Hypothesis](/en/2026/11/25/understanding-the-alleged-proof-of-the-riemann-hypothesis/): what is real (and what is guided brute-force dead code) inside 17.4 million lines of Lean 4.
* [Why I Don't Like Jensen Huang](/en/2026/11/25/why-i-dont-like-jensen-huang/): the boardroom fiasco, GPU smuggling caught on camera by Gamers Nexus, the BIS remote-access rule (`15 C.F.R. § 744.24`), circular accounting math, and CUDA's proprietary moat.
* [How Dario Threatens the World to Get His Control](/en/2026/12/07/how-dario-threatens-the-world-to-get-his-control/): why brute-forcing theorems has zero correlation with breaking modern cryptography, Vitalik Buterin's 6,089-Lego-brick autopsy, and holding national security hostage for regulation.
* [Claude Code's Source Code Leaked: What We Found Inside](/en/2026/03/31/claude-code-source-code-leaked-what-we-found-inside/) and [Anthropic's AI Watermark: How to Beat It](/en/2026/08/16/anthropic-ai-watermark-how-to-beat-it/): what actually sits under the hood once the smoke clears.

> Watching a handful of executives lobby for regulatory moats is the exact reason I poured so much energy into open-weight models this year: as long as permissive Apache 2.0 weights run 100% on our own hardware, no overlord with a god complex gets to put a tollbooth on computing.

## My favorite open-source projects of the year

Out of the dozens of repositories I built in 2026 (including the entire experimental **Frank** family, from [FrankMD](https://github.com/akitaonrails/FrankMD) at nearly 600 stars and [Frank Sherlock](https://github.com/akitaonrails/FrankSherlock) all the way to [Frank Media Generation](/en/2026/12/09/frank-media-generation-i-built-a-self-hosted-mini-nano-banana/) and [Frank Mega rewritten in Rust/Topcoat](/en/2026/12/10/i-rewrote-my-frank-mega-from-rails-to-rust-topcoat/) plus its [v2.1 lessons learned](/en/2026/12/20/frank-mega-from-ruby-on-rails-to-rust-topcoat-lessons-learned/)), four tracks became permanent fixtures on my workstation and took on a life of their own with contributors worldwide.

### 1. ai-memory ([aimemory.sh](https://aimemory.sh/))

I built [ai-memory](https://github.com/akitaonrails/ai-memory) to cure session amnesia and vendor lock-in across coding agents ([origin story here](/en/2026/05/23/i-built-memory-system-for-coding-agents-ai-memory/) and [team architecture 2.0 here](/en/2026/09/02/ai-memory-2-0-best-memory-system-for-agents-and-teams/)). It ships as a single MIT-licensed Rust binary keeping a plain-Markdown, Git-backed project wiki that scrubs secrets, compacts stale notes without losing Git history, and exposes context over MCP to every harness: burn through your Claude quota, fire up Gemini or Codex in the same folder, and pick up right where you left off.

![Homepage of aimemory.sh showing shared plain-Markdown memory across different AI coding agents](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-aimemory-en.png)

The community response blew past anything I expected: we closed December on `v3.7.5` with **over 17,000 GitHub stars**, more than 1,360 forks, **240 contributors**, nearly **1,800 merged pull requests**, and almost a thousand closed issues.

![Avatar mosaic of open-source community contributors to the ai-memory project on GitHub](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/aimemory-contributors-grid.png)

### 2. ai-jail ([aijail.io](https://aijail.io/))

To let an agent run unattended without clicking "Approve" every thirty seconds while keeping my SSH keys safe from a rogue `rm -rf` or compromised MCP server ([covered in this protection guide](/en/2026/07/11/how-to-protect-yourself-from-agents-deleting-your-stuff/)), I built [ai-jail](https://github.com/akitaonrails/ai-jail) ([launch write-up here](/en/2026/03/01/ai-jail-sandbox-for-ai-agents-from-shell-script-to-real-tool/)).

It puts an OS kernel wall (`bubblewrap` on Linux and `sandbox-exec` on macOS) around the entire harness process, keeping only the current project writable while hiding `/home`, `.env` files, and credentials, complete with an interactive TUI so nobody has to memorize flags. The repo reached `v3.10.0` with **nearly 1,600 stars**, **56 contributors**, and roughly **300 merged PRs and closed issues**.

![Official aijail.io homepage presenting the OS kernel sandbox for AI coding agents on Linux and macOS](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-aijail-en.png)

![Interactive ai-jail TUI from the repository README showing security presets, SSH blocking, and the ready-to-copy CLI command](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/aijail-tui-readme.png)

### 3. ai-usagebar ([ailair.akitaonrails.com/ai-usagebar](https://ailair.akitaonrails.com/ai-usagebar/))

Anyone juggling multiple AI subscriptions needs to see which 5-hour window or weekly cap is about to trip before stalling mid-refactor. [ai-usagebar](https://github.com/akitaonrails/ai-usagebar) ([original post here](/en/2026/05/24/i-built-a-waybar-widget-for-omarchy-to-monitor-llm-usage-ai-usagebar/)) started as a small Rust bar widget for Omarchy and, thanks to **124 contributors**, **489 merged PRs**, and **841 stars** through `v1.61.0`, now tracks **38 AI providers** across Omarchy Quattro, Waybar, TUI, GNOME, KDE Plasma 6, macOS, and Windows system trays alongside [ghpending](/en/2026/05/23/i-built-a-cli-to-check-my-github-pending-stuff-ghpending/) on my desk.

![ai-usagebar page on Akita's AI Lair illustrating real-time AI plan quota monitoring in the top bar](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-aiusagebar-en.png)

![Native Omarchy Quattro panel from the ai-usagebar README displaying session usage, weekly quotas, and live reset timers](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/aiusagebar-quattro-readme.png)

### 4. The REA phenomenon and 14 launchers for 40+ classic games

In the second half of the year, the open-source project [**REA (Reverse Engineer Anything)**](https://github.com/morluto/rea) took the software world by storm, rocketing past **505,000 GitHub stars** and 120,000 forks by wiring disassemblers, decompilers, and binary forensics straight into coding agents.

![Automated Hopper binary disassembly and procedure analysis driven by REA, from the morluto/rea repository README](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/rea-hopper-readme.png)

I used REA as a hardcore proving ground to push coding agents well past web CRUD ([debunking the "Adobe is dead" headlines](/en/2026/10/13/ai-reverse-engineering-is-adobe-dead/) and [walking through 1:1 static game recompilation](/en/2026/12/01/how-to-recomp-retro-games-with-rea/)). Out of that rabbit hole came a playable single-player reconstruction of 1998's *Colin McRae Rally* in roughly **230,000 lines of Rust** backed by over 3,000 tests ([rea-colin-mcrae-recomp](https://github.com/akitaonrails/rea-colin-mcrae-recomp)), my idempotent [distrobox-gaming](https://github.com/akitaonrails/distrobox-gaming) container, and the full-screen [omarchy-games-menu](https://github.com/akitaonrails/omarchy-games-menu).

From there I extracted [rea-launcher-sdk](https://github.com/akitaonrails/rea-launcher-sdk) ([design story here](/en/2026/11/02/creating-a-framework-for-ai-with-ai-rea-launcher-sdk/)) and shipped **14 `rea-*` launchers rescuing 42 classic PC and arcade games** ([full racing-game write-up here](/en/2026/11/02/i-fixed-several-old-racing-games-using-ai/)), adding true 4K widescreen, force feedback, and clean Linux execution without shipping a single byte of proprietary game assets. Every launcher is cataloged on the [Games page of my AI Lair](https://ailair.akitaonrails.com/games/).

![Akita's AI Lair Games page showcasing REA-built launchers for classics like Rad Mobile, the Screamer trilogy, and Colin McRae Rally](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-games-en.png)

![Full-screen cover grid from the omarchy-games-menu README organizing recomps, emulators, and native PC ports](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/omarchy-games-menu-readme.jpg)

## Akita's AI Lair: consolidating all my AI work under one roof

A chronological blog works great for weekly regulars and terribly for newcomers trying to make sense of AI without getting pitched by snake-oil salesmen. That is why I built and launched [**Akita's AI Lair**](https://ailair.akitaonrails.com/) this year (available in six languages, open source at [akitaonrails/ai-toolkit-web](https://github.com/akitaonrails/ai-toolkit-web)), laid out like a 1960s World's Fair centered on Plaza 42.

![Homepage of Akita's AI Lair presenting open-source AI coding tools, the free book, and the daily multi-agent workflow](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-home-en.png)

Instead of greeting visitors with terminal flags, the site routes people straight to dedicated pages written for their exact situation:

* **For companies, managers, and hype skeptics:** sourced visual essays breaking down [Why AGI Doesn't Matter](https://ailair.akitaonrails.com/agi/) (complete with the funding network behind the doomer lobby and the real token bills of the math proofs) and [The Limits of LLMs](https://ailair.akitaonrails.com/limits/).
* **For students and early-career programmers:** a dedicated [AI and Students](https://ailair.akitaonrails.com/students/) guide pairing hiring data and academic studies to explain why I can vibe code after thirty years in the trenches and why skipping handwritten fundamentals wrecks a junior developer's career.
* **For working developers:** living pages covering [my daily workflow](https://ailair.akitaonrails.com/workflow/), [my Omarchy desktop setup](https://ailair.akitaonrails.com/setup/), the [Frank projects](https://ailair.akitaonrails.com/frank/), and every CLI tool.

![Illustrated Fairgrounds Map on Akita's AI Lair connecting the Book Tower, Hall of Opinions, Workshop, Machine Hall, Broadcast Tower, Press House, and Arcade around Plaza 42](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-map-en.png)

I also put together the [Podcasts and Talks page](https://ailair.akitaonrails.com/podcasts/), collecting every four-to-five-hour longform conversation I recorded in 2026 (Flow Podcast, Inteligência Ltda, Fernando Ulrich, my SBT News TV appearance, and conference keynotes) right alongside **short clips and cuts** for anyone pressed for time. If you know a coworker anxious about their job, a student second-guessing CS, or a director buying magic AI pitches, **please share those pages and clips with them**.

![Podcasts and Talks page on Akita's AI Lair gathering TV appearances, full longform interviews, and Flow short clips](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-podcasts-en.png)

## My published book: Competent Enough

With deep-pocketed frontier labs spending billions to peddle utopian sci-fi one week and existential terror the next, I wanted to leave a self-contained, end-to-end fact-checked record written so even non-programmers could read it cover to cover. Out came my book, [***Competent Enough: A Year Putting Artificial Intelligence to the Test, Without Fear and Without Hype***](https://ailair.akitaonrails.com/book/) (*Competente o Suficiente* in Portuguese).

![Official Competent Enough book page on Akita's AI Lair showing the 3D v1.1.1 hardcover, free EPUB and PDF buttons, and at-cost Amazon print edition](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-ailair-book-en.png)

The print edition tops **500 pages** (`v1.1.1`), reorganizing eight months of hands-on experiments into 22 chapters across five parts, ten appendices, a 146-term glossary, 320 references, and 55 accessible figures, all compiled through an audited Quarto, Typst, and Pandoc pipeline that I detailed in the [making-of article](/en/2026/10/13/i-self-published-my-own-book-ebook-competent-enough/) and open-sourced at [akitaonrails/ai-book-2026](https://github.com/akitaonrails/ai-book-2026). It opens up how LLMs work without equations, shows what they actually deliver in practice, separates real engineering from wishful thinking, and maps the hard technical ceilings of the technology.

**I make zero profit on this book.** Every digital edition (**EPUB and PDF**, plus the embedded browser reader) is **100% free to download and read for life**, including every future revision, on the [official book page](https://ailair.akitaonrails.com/book/). If you prefer holding paper or gifting a copy over the holidays, every physical edition is priced **strictly at printing cost**, with zero royalty margin going to me:

* **English hardcover and Kindle (*Competent Enough*):** available worldwide on [**Amazon**](https://www.amazon.com/dp/B0HN85BTX2).
* **Brazilian Portuguese print and Kindle (*Competente o Suficiente*):** printed in Brazil via [**UICLAP**](https://loja.uiclap.com/titulo/ua213594) and listed internationally on [**Amazon**](https://www.amazon.com/dp/B0HN94HVZH).

## Social milestones, returning to my sabbatical in 2027, and The M.Akita Chronicles

If you needed one more barometer showing that public appetite for unfiltered AI explanations is at an all-time high, my social accounts delivered it in 2026. With zero paid ads, zero sponsors, and zero algorithm pandering, we crossed milestone numbers everywhere: **100.7K followers on [X (@AkitaOnRails)](https://x.com/AkitaOnRails)**, **110K followers on [Instagram (@akitaonrails)](https://www.instagram.com/akitaonrails/)**, record views and follower growth on [**LinkedIn**](https://www.linkedin.com/in/akitaonrails/), and even my [**@Akitando YouTube channel**](https://www.youtube.com/@Akitando), completely paused with zero new uploads since 2023, picked up thousands of new subscribers on its own to hit **577K subscribers**.

![Official @AkitaOnRails profile on X in December 2026 crossing 100.7K followers](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/social-x.png)

![Official @akitaonrails profile on Instagram in December 2026 reaching 110K followers](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/social-instagram.png)

![Fabio Akita's @Akitando YouTube channel reaching 577K subscribers in December 2026 despite being paused since 2023](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/social-youtube.png)

During 2026 I made a big exception to my usual routine: I gave plenty of stage talks across conferences (Tropical Ruby, TotalPass, Beyond Summit, Web Summit Rio, Canal 3 Expo, and Gambiconf, with every slide deck open at [tropicalruby-2026](https://akitaonrails.github.io/tropicalruby-2026/)) and sat down for several marathon podcast and TV interviews because cutting through the noise felt urgent.

**For 2027, my mind is made up: I am stepping away from the spotlight.** No conference talks and no podcast appearances; I am going back to my sabbatical for real, researching quietly at my own pace and publishing new material exclusively here on the blog and on my social feeds.

Because of that, the number-one place to follow what I am reading, filtering, and researching every week is my free weekly Portuguese-language newsletter, [**The M.Akita Chronicles**](https://themakitachronicles.com) (built from scratch to production in six days at the start of the marathon, [behind-the-scenes story here](/en/2026/02/16/vibe-code-zero-to-production-in-6-days-the-m-akita-chronicles/)).

![The M.Akita Chronicles homepage featuring M.Akita and M.Arvin with 18,397 active subscribers](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/20/retrospectiva-2026/site-makita-chronicles.png)

We just crossed **18,397 active subscribers** and **45 weekly issues** in the [public archive](https://blog.themakitachronicles.com), landing every Monday at 7 a.m. BRT with my curated commentary on software, open source, markets, and geek culture alongside my chronically depressed robot co-host **M.Arvin**. Subscribe for free at [**themakitachronicles.com**](https://themakitachronicles.com), and remember that we also publish a **podcast edition on [Spotify](https://open.spotify.com/show/7MzG2UB7IAkC3GAwEXEIVD)** featuring both the weekly show and full narrated audio episodes of my flagship blog posts.

Thank you to everyone who read along, tested code, filed issues, sent pull requests, and argued ideas with me throughout this wild year. Wishing all of you a very Merry Christmas, a great New Year with your families, and a 2027 packed with real projects!
