---
title: AkitaOnRails Blog
---

<section id="aor-featured-posts-en" class="aor-featured" data-featured-carousel data-featured-lang="en">
  <div class="aor-featured__header">
    <h2>Featured</h2>
    <div class="aor-featured__controls">
      <span class="aor-featured__counter" aria-live="polite">1–3 of 47</span>
      <div class="aor-featured__buttons">
        <button type="button" data-featured-prev aria-label="Previous featured posts">&#8249;</button>
        <button type="button" data-featured-next aria-label="Next featured posts">&#8250;</button>
      </div>
    </div>
  </div>
  <div class="aor-featured__track">
<article class="aor-featured-card" data-featured-item data-featured-index="0">
  <time datetime="2026-12-20">Dec 20, 2026</time>
  <h3><a href="/en/2026/12/20/my-2026-retrospective-ai-like-there-was-no-tomorrow/">My 2026 Retrospective: AI Like There Was No Tomorrow</a></h3>
  <p>Roundup of my 165 posts and 15,000 commits in 2026: the coding-agent marathon, the S-curve plateau, Gemini 4 and Muse Glimmer 1.5 on top, open-source tools, my free book, and returning to sabbatical in 2027.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/personal/">#personal</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="1">
  <time datetime="2026-12-20">Dec 20, 2026</time>
  <h3><a href="/en/2026/12/20/frank-mega-from-ruby-on-rails-to-rust-topcoat-lessons-learned/">Frank Mega, from Ruby on Rails to Rust/Topcoat: Lessons Learned</a></h3>
  <p>Follow-up to the FrankMega rewrite: why blind 1:1 parity bloated Rust to 26k lines, which community crates map to Rails subsystems, how we trimmed 12 tables to 7, and how to prompt agents properly.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/software-architecture/">#software-architecture</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="2">
  <time datetime="2026-12-19">Dec 19, 2026</time>
  <h3><a href="/en/2026/12/19/muse-glimmer-1-5-the-new-king-of-local-open-weight-models/">Muse Glimmer 1.5: The New King of Local Open-Weight Models</a></h3>
  <p>I tested Meta&#39;s Muse Glimmer 1.5 30B (Apache 2.0) on Basalt v0.10 on my RTX 5090: it scored 100.0/100 on benchmark-v3 in 30.7 min (2x faster than Qwen 4, 61% fewer tokens, and 9.5 GiB free VRAM).</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="3">
  <time datetime="2026-12-15">Dec 15, 2026</time>
  <h3><a href="/en/2026/12/15/orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it/">Orchestrating with Claude/GPT and Delegating to Qwen 4 35B: Is It Worth It?</a></h3>
  <p>I ran a controlled A/B experiment on ai-memory pairing Claude Opus 5.5 as orchestrator with local Qwen4-35B-A3B on an RTX 5090: code quality parity, 37.9% lower cost, and 46.4% fewer cached reads.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="4">
  <time datetime="2026-12-10">Dec 10, 2026</time>
  <h3><a href="/en/2026/12/10/i-rewrote-my-frank-mega-from-rails-to-rust-topcoat/">I Rewrote My Frank Mega, from Rails to Rust/Topcoat</a></h3>
  <p>I rewrote FrankMega from Rails 8 to Rust with Topcoat in one afternoon, as a drop-in container swap: 7x smaller image, 11x faster boot, 24x less memory. For a new, small project, Rust is enough. Big bang rewrites, no.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="5">
  <time datetime="2026-12-09">Dec 09, 2026</time>
  <h3><a href="/en/2026/12/09/frank-media-generation-i-built-a-self-hosted-mini-nano-banana/">Frank Media Generation: I Built a Self-Hosted Mini-Nano Banana</a></h3>
  <p>I built Frank Media Generation in Rust and Topcoat to run ComfyUI like a mini-Nano Banana on Strix Halo, comparing MiniMax H3 33B against Google (32.5s warm in 2K, zero API cost).</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="6">
  <time datetime="2026-12-07">Dec 07, 2026</time>
  <h3><a href="/en/2026/12/07/trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea/">Trying to Use Qwen 4 35B on a Reverse Engineering Project with REA</a></h3>
  <p>I left Qwen4-35B-A3B porting Streets of Rage 3 to Godot on an RTX 5090 for 48 hours. It made nothing up, but it only delivered something visible after Opus built it a priority queue. The small model executes, the frontier model plans.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="7">
  <time datetime="2026-12-07">Dec 07, 2026</time>
  <h3><a href="/en/2026/12/07/how-dario-threatens-the-world-to-get-his-control/">How Dario Threatens the World to Get His Control</a></h3>
  <p>Opinion: with LLMs flat on the S-curve and Anthropic defending a $1.6T Nasdaq valuation, the cryptography panic and China pivot look like Dario Amodei&#39;s play to force AI regulation.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="8">
  <time datetime="2026-12-04">Dec 04, 2026</time>
  <h3><a href="/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/">LLM Open Source Benchmark: Qwen 4 35B, the New Champion</a></h3>
  <p>I tested Qwen4-35B-A3B on an RTX 5090 and Strix Halo comparing llama.cpp against Strata v0.2.26 (plus Basalt on Qwen3.8 and Inkling 2 Mini): 99.9/100 on v3 and an end-to-end win for llama.cpp.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="9">
  <time datetime="2026-12-03">Dec 03, 2026</time>
  <h3><a href="/en/2026/12/03/checking-your-web-apps-security-with-artex/">Checking Your Web Apps&#39; Security with ARTEX</a></h3>
  <p>Autonomous agents killed security by obscurity. I tested ARTEX against Rails, WordPress, and Vaultwarden apps, hitting Opus 5.5&#39;s guardrails and showing how to audit every deploy with staging and local LLMs.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/web-development/">#web-development</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="10">
  <time datetime="2026-12-01">Dec 01, 2026</time>
  <h3><a href="/en/2026/12/01/how-to-recomp-retro-games-with-rea/">How to Recomp Retro Games with REA?</a></h3>
  <p>After building 14 launchers covering 30 games and watching two LLM-driven recomp attempts suffer behavioral drift, I studied 16 open-source recompilation projects to map out the right architecture with REA, mechanical lifters, and hardware oracles.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="11">
  <time datetime="2026-11-27">Nov 27, 2026</time>
  <h3><a href="/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/">A New Challenger to Qwen 3.8 27B: Inkling 2 Mini</a></h3>
  <p>I benchmarked Inkling 2 Mini against Qwen3.8 Flash-Next on an RTX 5090 (Strata and Basalt) and an AMD Strix Halo, including 18 adversarial multi-language tasks from benchmark-v3: Qwen wins on depth (98.4 vs 94.3), while Inkling is a close second, 2.2x faster, and fits 100% in VRAM.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="12">
  <time datetime="2026-11-25">Nov 25, 2026</time>
  <h3><a href="/en/2026/11/25/why-i-dont-like-jensen-huang/">Why I Don&#39;t Like Jensen Huang</a></h3>
  <p>From Jensen Huang&#39;s ouster and unanimous reinstatement at Nvidia to circular investments, Southeast Asia export loopholes, and the myth of a &#39;pro-open source&#39; Nvidia with CUDA locked down.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="13">
  <time datetime="2026-11-20">Nov 20, 2026</time>
  <h3><a href="/en/2026/11/20/llm-benchmark-v5-how-much-does-it-cost-to-be-competent-enough/">LLM Benchmark v5: How Much Does It Cost to Be Competent Enough?</a></h3>
  <p>I ran 16 Tier-A commercial models on the same greenfield Rails app: all passed with zero nudges, yet costs spanned 95x ($0.15 on GPT-6 Luna to $14.19 on Grok 4.7) with prompt caching driving the bill.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="14">
  <time datetime="2026-11-06">Nov 06, 2026</time>
  <h3><a href="/en/2026/11/06/adding-proper-security-to-your-vibecoded-linux-gui-apps/">Adding proper security to your vibecoded Linux GUI apps</a></h3>
  <p>Step-by-step guide to adding SQLCipher encryption, a TPM2-sealed key via Polkit, a Bubblewrap browser sandbox, and verified backups to a local financial app.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="15">
  <time datetime="2026-11-02">Nov 02, 2026</time>
  <h3><a href="/en/2026/11/02/creating-a-framework-for-ai-with-ai-rea-launcher-sdk/">Creating a Framework for AI with AI: REA Launcher SDK</a></h3>
  <p>After building seven launchers with AI agents to modernize old racing games, I extracted what they had in common into a framework, rea-launcher-sdk. I explain why a framework is extracted from several projects and never designed up front, how migrating the launchers found bugs in the SDK and in the launchers themselves, the built-in techniques (a test before every fix, snapshots, headless tests, CI, agents that run the game and debug crash dumps), the test and coverage numbers for each project, the two new launchers built straight from the SDK, and the step by step for anyone to build a launcher for their favorite game with the agent of their choice.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/software-architecture/">#software-architecture</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="16">
  <time datetime="2026-10-28">Oct 28, 2026</time>
  <h3><a href="/en/2026/10/28/llm-benchmark-v4-gemini-4-argon-gpt-6-1-sol-terra-kimi-k3-1-pro-claude-sonnet-5-5/">LLM Benchmark v4: Gemini 4 Argon, GPT-6.1 Sol and Terra, Kimi K3.1 Pro, Claude Sonnet 5.5</a></h3>
  <p>Muse Wonder closes out v4 at 97.0 with excellent vigilance, but quotas and hangs turned 126 productive minutes into nearly 15 days. The leaders remain very close.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="17">
  <time datetime="2026-10-27">Oct 27, 2026</time>
  <h3><a href="/en/2026/10/27/llm-benchmark-best-open-source-llms-for-home-hardware/">LLM Benchmark: What Are the Best Open Source LLMs for Home Hardware?</a></h3>
  <p>I compared Basalt and Strata serving Qwen3.8 Flash-Next on an RTX 5090. Q2_0 scored 100 in all six hard runs and reached 400 tok/s on Basalt, versus 259 on Strata.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="18">
  <time datetime="2026-10-27">Oct 27, 2026</time>
  <h3><a href="/en/2026/10/27/llm-benchmark-for-accountants-and-lawyers-experimental/">LLM Benchmark for Accountants and Lawyers (Experimental - Open Source LLMs)</a></h3>
  <p>I tested Sol 6 and four open-model configurations across 38 synthetic accounting and legal cases. The RTX 5090 was competitive, but every result still requires professional review.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="19">
  <time datetime="2026-10-22">Oct 22, 2026</time>
  <h3><a href="/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/">LLM Benchmark v4: the open source verdict (as of Oct 2026)</a></h3>
  <p>Almost 70 runs put the best open models close to Sonnet 5. Even so, 159 tok/s on an RTX 5090 is still slow for my work, while faster options already cost as much as a server.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="20">
  <time datetime="2026-10-16">Oct 16, 2026</time>
  <h3><a href="/en/2026/10/16/living-in-the-future-cars-fly-no-more-html-css/">We&#39;re Living in the Future: Cars Fly and We Don&#39;t Have to Write HTML/CSS Anymore</a></h3>
  <p>Tesla&#39;s Roadster spun in midair while I redesigned six sites in about a day. With agents handling web, mobile, and desktop, mechanical work became automation; careers demand adaptation.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/frontend/">#frontend</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/career/">#career</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="21">
  <time datetime="2026-10-14">Oct 14, 2026</time>
  <h3><a href="/en/2026/10/14/i-trained-my-own-ai-model-spoiler-its-just-for-study/">I Trained My Own AI Model (Spoiler: It&#39;s Just for Study)</a></h3>
  <p>One exercise was missing: training an LLM from scratch. I started from Karpathy&#39;s microgpt, 200 lines of pure Python, and expanded it into a lab with a tokenizer, pretraining, SFT, an OpenAI-compatible server and OpenCode integration. Under two weeks, one RTX 5090, 10 billion tokens, 137 hours of training, at most around R$ 80 of electricity. The final model has 337 million parameters, gets 58 out of 100 simple Python functions right and scores zero on anything that requires acting in a repository. I explain each step, the stumbles, the dimensions against GPT-2 and frontier models, and why I think the future is smaller, specialized models.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/machine-learning/">#machine-learning</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="22">
  <time datetime="2026-10-13">Oct 13, 2026</time>
  <h3><a href="/en/2026/10/13/i-self-published-my-own-book-ebook-competent-enough/">I Self-Published My Own Book/e-book: Competent Enough</a></h3>
  <p>I published my book about AI, for free, in EPUB and PDF: the blog&#39;s 131 posts from 2026, almost half a million words, reorganized into 20 chapters, 10 appendices, a glossary and more than 300 references. This text is the technical backstage: the inventory with a hash per post, the contract every agent read before writing, the parallel drafts, the invisible per-paragraph marker that ties the book to the blog, the checker that fails a chapter with an error, what the fact-check caught wrong in my own posts, and the Quarto, Typst and Pandoc pipeline that generates everything. It&#39;s a preview: open an issue if you find a mistake.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="23">
  <time datetime="2026-10-13">Oct 13, 2026</time>
  <h3><a href="/en/2026/10/13/ai-reverse-engineering-is-adobe-dead/">AI Reverse Engineering: Is Adobe Dead?</a></h3>
  <p>In the same week, a dev dropped seven Adobe clones built with Claude, REA passed 100K stars promising to &#39;reverse engineer anything&#39;, and retro gaming got a new port every day. The viral conclusion: no binary is sacred, Adobe is dead, programmers are dead. I explain what each of these things actually does: PhotoCraft is an alpha with 800 open issues, REA is a toolbox that requires the binary and Ghidra, and retro moves fast because an 8 MB ROM turns into 135K lines of C. Rewriting Bun cost US$ 165K with the author and 64 agents; Photoshop doesn&#39;t even have an open binary in the parts that matter. Reverse engineering got easier. Magic still doesn&#39;t exist.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="24">
  <time datetime="2026-10-12">Oct 12, 2026</time>
  <h3><a href="/en/2026/10/12/llms-agents-competent-enough/">LLMs + Agents = competent enough</a></h3>
  <p>A synthesis of what I&#39;ve been measuring and writing: LLMs converged. The transformer architecture got near the ceiling, the parameter war is over, and the leap everyone felt in 2025 and 2026 came from the agentic harness (tool calling, prompt caching, long sessions), not from a base intelligence orders of magnitude larger. I retell the timeline from 2019 onward with sources, explain why the agent allows a less dense model, and why that&#39;s already competent enough to automate real software engineering.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="25">
  <time datetime="2026-09-28">Sep 28, 2026</time>
  <h3><a href="/en/2026/09/28/llms-are-good-at-reproducing-what-exists-what-about-new-things/">The Limits of LLMs: Good at Reproducing What Exists. Expensive for What Doesn&#39;t</a></h3>
  <p>Every LLM was trained only on what&#39;s public, but 81.5% of GitHub activity happens in private repositories, and the source code of every proprietary software never made it into training. In my retrocomputing projects I felt firsthand where the machine stalls: with no reference and no oracle, it spins in directed brute force.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="26">
  <time datetime="2026-09-22">Sep 22, 2026</time>
  <h3><a href="/en/2026/09/22/pseudo-techcrunch-tried-to-scam-me-calendly-is-shit/">Watch Out! A Pseudo-TechCrunch Tried to Scam Me! And Calendly Is SHIT</a></h3>
  <p>An account posing as a TechCrunch journalist DMed me today asking for a meeting, with a Calendly link that redirects to an X OAuth authorization screen. It&#39;s the same scam that already caught José Valim, Elixir&#39;s creator. I document the scam step by step, with technical proof.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="27">
  <time datetime="2026-09-22">Sep 22, 2026</time>
  <h3><a href="/en/2026/09/22/stop-making-excuses-and-ship-more-the-premise-changed/">Stop Making Excuses and Ship More! With AI, the Premise Changed. Get It.</a></h3>
  <p>With frontier LLMs making fewer mistakes than most human devs, the only real excuse left for holding back a deploy is your own review process&#39;s bureaucracy. I use my open source projects, cross-platform CI/CD, and real contribution numbers to show how I&#39;ve been doing this since February.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/devops/">#devops</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="28">
  <time datetime="2026-09-17">Sep 17, 2026</time>
  <h3><a href="/en/2026/09/17/ai-unmasked-climate-hysteria/">AI Unmasked the Climate Change Hysteria</a></h3>
  <p>AI&#39;s race for energy buried the climate agenda: big techs restarting nuclear plants, Germany admitting the mistake, datacenters already consuming double the global EV fleet. With Bjorn Lomborg&#39;s numbers, the climate apocalypse as a misallocation of trillions.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/science/">#science</a><a class="aor-tag-link" href="/en/tags/politics/">#politics</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="29">
  <time datetime="2026-09-17">Sep 17, 2026</time>
  <h3><a href="/en/2026/09/17/talking-about-my-ai-skills/">Talking a Bit About My AI Skills</a></h3>
  <p>Agent skills are just prompts in text files. I keep 25 in my my-skills repo, from pr-audit to fact-check, and they have already closed over a thousand PRs and issues across my projects. The recommendation: don&#39;t copy somebody else&#39;s skill, build your own.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="30">
  <time datetime="2026-09-09">Sep 09, 2026</time>
  <h3><a href="/en/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/">You&#39;re an Idiot if You Believe the Misleading Ads from OpenAI, Anthropic, NVIDIA. Here&#39;s Why</a></h3>
  <p>Nvidia and OpenAI declared that AGI has arrived, OpenAI brute-forced a Millennium Problem and threatened a mathematician&#39;s career, and an Anthropic employee quit crying Skynet. I take the propaganda apart.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/business/">#business</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="31">
  <time datetime="2026-09-07">Sep 07, 2026</time>
  <h3><a href="/en/2026/09/07/ai-challenge-converting-nes-roms-to-master-system-sms/">AI Challenge: Converting NES ROMs to the Master System/SMS</a></h3>
  <p>I tried using frontier LLMs to convert NES ROMs into Master System games. I explain the architecture, why translating 6502 to Z80 runs slow, the emulator as a feedback oracle, and where the mappers stall everything.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="32">
  <time datetime="2026-09-02">Sep 02, 2026</time>
  <h3><a href="/en/2026/09/02/ai-memory-2-0-best-memory-system-for-agents-and-teams/">AI-MEMORY 2.0 - The Best Memory System for Agents and Teams</a></h3>
  <p>ai-memory hit version 2.0 with the open OKF format, local embeddings on by default, and support for teams working in parallel. I compare it with the competition and show what only ai-memory delivers.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="33">
  <time datetime="2026-08-18">Aug 18, 2026</time>
  <h3><a href="/en/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-are-bullshit/">Hot Take: Harness, Loop Engineering, Graph Engineering Are Bullshit</a></h3>
  <p>I posted that Harness Engineering, Loop Engineering, and Graph Engineering are bullshit to sell consulting hours and courses. Here&#39;s my receipt: 30+ public repos, an AI marathon, and a whole benchmark — none of it using any of those &#39;disciplines&#39;.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="34">
  <time datetime="2026-07-12">Jul 12, 2026</time>
  <h3><a href="/en/2026/07/12/quantum-news-majorana-2-and-understanding-shor/">Quantum News: Majorana 2 and Understanding Shor</a></h3>
  <p>Microsoft announced Majorana 2 with 20-second qubits and physicists answering that nothing was resolved. I take the chance to properly explain Shor&#39;s algorithm, why factoring becomes period finding, and what quantum computers are actually good at.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/quantum-computing/">#quantum-computing</a><a class="aor-tag-link" href="/en/tags/science/">#science</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="35">
  <time datetime="2026-07-12">Jul 12, 2026</time>
  <h3><a href="/en/2026/07/12/using-ai-to-solve-my-little-day-to-day-problems/">Using AI to Solve My Little Day-to-Day Problems</a></h3>
  <p>A roundup of my small open source projects: a desk clock with widgets, manga readers, decent email, typing practice, YouTube karaoke, ComfyUI in Docker and more. All born from real little problems in my day-to-day.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="36">
  <time datetime="2026-07-11">Jul 11, 2026</time>
  <h3><a href="/en/2026/07/11/how-to-protect-yourself-from-agents-deleting-your-stuff/">How Do I Protect Myself From My Agents Deleting My Stuff?</a></h3>
  <p>LLMs deleting files from famous people made headlines this week. In five months of heavy use, in YOLO mode, it never happened to me. But I don&#39;t trust them either: BTRFS snapshots, restic backups, sandboxing and discipline.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="37">
  <time datetime="2026-06-24">Jun 24, 2026</time>
  <h3><a href="/en/2026/06/24/why-llms-will-fail-at-your-company/">Why LLMs Will Fail at Your Company</a></h3>
  <p>The deliberately speculative thesis is that LLMs amplify processes where people outsource decisions. The proposed alternative is daily cycles of decision, implementation, testing, and review close to the outcome.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="38">
  <time datetime="2026-06-05">Jun 05, 2026</time>
  <h3><a href="/en/2026/06/05/ai-controversy-open-source-project-contributions-my-take/">AI Controversy in Open Source Project Contributions - My Take</a></h3>
  <p>AI in open source contributions is here to stay, even with AI slop, regressions, and false bugs. The practical answer is to automate triage and auditing without taking the final decision away from humans.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="39">
  <time datetime="2026-05-30">May 30, 2026</time>
  <h3><a href="/en/2026/05/30/open-source-best-practices-llm-the-minimum/">Open Source Best Practices with LLMs - The Bare Minimum</a></h3>
  <p>Open source projects built with LLMs are only ready with simple installation, reliable tests and CI, and documentation focused on the problem. Standardizing releases and deployments makes automation predictable.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="40">
  <time datetime="2026-04-20">Apr 20, 2026</time>
  <h3><a href="/en/2026/04/20/clean-code-for-ai-agents/">Clean Code for AI Agents</a></h3>
  <p>Clean Code carries different weight when an agent is the primary reader: small code, greppable names, provenance context, headless tests, and explicit rules reduce navigation, cost, and errors.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="41">
  <time datetime="2026-04-11">Apr 11, 2026</time>
  <h3><a href="/en/2026/04/11/vs-code-is-the-new-punch-card/">VS Code Is the New Punch Card</a></h3>
  <p>In the era of coding agents, typing everything by hand in VS Code is becoming the modern equivalent of a punch card. Foundations did not become legacy.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/programming/">#programming</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="42">
  <time datetime="2026-02-24">Feb 24, 2026</time>
  <h3><a href="/en/2026/02/24/rant-akita-caved-to-ai/">RANT: Did Akita Bend Over for AI??</a></h3>
  <p>I have been &#39;bending over&#39; for AI since 2023. If you only watch out-of-context podcast clips, let me spell it out for you.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="43">
  <time datetime="2026-02-16">Feb 16, 2026</time>
  <h3><a href="/en/2026/02/16/vibe-code-zero-to-production-in-6-days-the-m-akita-chronicles/">Vibe Code: From Zero to Production in 6 DAYS | The M.Akita Chronicles</a></h3>
  <p>How I shipped a full newsletter, blog, podcast, and Discord bot to production in six days using vibe coding the right way.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/agile/">#agile</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="44">
  <time datetime="2026-02-08">Feb 08, 2026</time>
  <h3><a href="/en/2026/02/08/rant-ai-killed-programmers/">RANT: Did AI Kill Programmers?</a></h3>
  <p>Akita&#39;s rant on why AI won&#39;t replace real programmers, why the programming bubble already popped, the S-curve ceiling of current LLM architecture, and what actually changes for engineers in the LLM era.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/career/">#career</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="45">
  <time datetime="2025-06-18">Jun 18, 2025</time>
  <h3><a href="/en/2025/06/18/agi-or-skynet-isnt-coming-anytime-soon/">AGI or Skynet Isn&#39;t Coming Anytime Soon</a></h3>
  <p>Why the current LLM architecture cannot reach AGI, and why the hype from Big Tech CEOs and media-anointed experts is mostly backroom negotiation noise.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/philosophy/">#philosophy</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-featured-card" data-featured-item data-featured-index="46">
  <time datetime="2025-05-02">May 02, 2025</time>
  <h3><a href="/en/2025/05/02/rant-llms-are-loot-boxes/">RANT - LLMs are LOOT BOXES!</a></h3>
  <p>Why LLMs for real coding behave like gacha loot boxes, and why every incentive in the industry pushes you to burn more tokens.</p>
  <span class="aor-post-tags aor-post-tags--featured-card"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
  </div>
</section>

<div class="aor-recent-header">
<h2>Recent articles</h2>
{{< index-view-toggle list="List" grid="Grid" label="Post view" >}}

</div>
{{% index-list %}}
<section class="aor-index-month" aria-labelledby="aor-list-2026-12">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-12">December 2026</h2>
    <span>12 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="Roundup of my 165 posts and 15,000 commits in 2026: the coding-agent marathon, the S-curve plateau, Gemini 4 and Muse Glimmer 1.5 on top, open-source tools, my free book, and returning to sabbatical in 2027.">
  <time datetime="2026-12-20">Dec 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/20/my-2026-retrospective-ai-like-there-was-no-tomorrow/">My 2026 Retrospective: AI Like There Was No Tomorrow</a></h3>
    <p>Roundup of my 165 posts and 15,000 commits in 2026: the coding-agent marathon, the S-curve plateau, Gemini 4 and Muse Glimmer 1.5 on top, open-source tools, my free book, and returning to sabbatical in 2027.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/personal/">#personal</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="Follow-up to the FrankMega rewrite: why blind 1:1 parity bloated Rust to 26k lines, which community crates map to Rails subsystems, how we trimmed 12 tables to 7, and how to prompt agents properly.">
  <time datetime="2026-12-20">Dec 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/20/frank-mega-from-ruby-on-rails-to-rust-topcoat-lessons-learned/">Frank Mega, from Ruby on Rails to Rust/Topcoat: Lessons Learned</a></h3>
    <p>Follow-up to the FrankMega rewrite: why blind 1:1 parity bloated Rust to 26k lines, which community crates map to Rails subsystems, how we trimmed 12 tables to 7, and how to prompt agents properly.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/software-architecture/">#software-architecture</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a></span>
</article>
<article class="aor-index-row" title="I tested Meta&#39;s Muse Glimmer 1.5 30B (Apache 2.0) on Basalt v0.10 on my RTX 5090: it scored 100.0/100 on benchmark-v3 in 30.7 min (2x faster than Qwen 4, 61% fewer tokens, and 9.5 GiB free VRAM).">
  <time datetime="2026-12-19">Dec 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/19/muse-glimmer-1-5-the-new-king-of-local-open-weight-models/">Muse Glimmer 1.5: The New King of Local Open-Weight Models</a></h3>
    <p>I tested Meta&#39;s Muse Glimmer 1.5 30B (Apache 2.0) on Basalt v0.10 on my RTX 5090: it scored 100.0/100 on benchmark-v3 in 30.7 min (2x faster than Qwen 4, 61% fewer tokens, and 9.5 GiB free VRAM).</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="I ran a controlled A/B experiment on ai-memory pairing Claude Opus 5.5 as orchestrator with local Qwen4-35B-A3B on an RTX 5090: code quality parity, 37.9% lower cost, and 46.4% fewer cached reads.">
  <time datetime="2026-12-15">Dec 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/15/orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it/">Orchestrating with Claude/GPT and Delegating to Qwen 4 35B: Is It Worth It?</a></h3>
    <p>I ran a controlled A/B experiment on ai-memory pairing Claude Opus 5.5 as orchestrator with local Qwen4-35B-A3B on an RTX 5090: code quality parity, 37.9% lower cost, and 46.4% fewer cached reads.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I rewrote FrankMega from Rails 8 to Rust with Topcoat in one afternoon, as a drop-in container swap: 7x smaller image, 11x faster boot, 24x less memory. For a new, small project, Rust is enough. Big bang rewrites, no.">
  <time datetime="2026-12-10">Dec 10</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/10/i-rewrote-my-frank-mega-from-rails-to-rust-topcoat/">I Rewrote My Frank Mega, from Rails to Rust/Topcoat</a></h3>
    <p>I rewrote FrankMega from Rails 8 to Rust with Topcoat in one afternoon, as a drop-in container swap: 7x smaller image, 11x faster boot, 24x less memory. For a new, small project, Rust is enough. Big bang rewrites, no.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a></span>
</article>
<article class="aor-index-row" title="I built Frank Media Generation in Rust and Topcoat to run ComfyUI like a mini-Nano Banana on Strix Halo, comparing MiniMax H3 33B against Google (32.5s warm in 2K, zero API cost).">
  <time datetime="2026-12-09">Dec 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/09/frank-media-generation-i-built-a-self-hosted-mini-nano-banana/">Frank Media Generation: I Built a Self-Hosted Mini-Nano Banana</a></h3>
    <p>I built Frank Media Generation in Rust and Topcoat to run ComfyUI like a mini-Nano Banana on Strix Halo, comparing MiniMax H3 33B against Google (32.5s warm in 2K, zero API cost).</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a></span>
</article>
<article class="aor-index-row" title="I left Qwen4-35B-A3B porting Streets of Rage 3 to Godot on an RTX 5090 for 48 hours. It made nothing up, but it only delivered something visible after Opus built it a priority queue. The small model executes, the frontier model plans.">
  <time datetime="2026-12-07">Dec 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/07/trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea/">Trying to Use Qwen 4 35B on a Reverse Engineering Project with REA</a></h3>
    <p>I left Qwen4-35B-A3B porting Streets of Rage 3 to Godot on an RTX 5090 for 48 hours. It made nothing up, but it only delivered something visible after Opus built it a priority queue. The small model executes, the frontier model plans.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a></span>
</article>
<article class="aor-index-row" title="Opinion: with LLMs flat on the S-curve and Anthropic defending a $1.6T Nasdaq valuation, the cryptography panic and China pivot look like Dario Amodei&#39;s play to force AI regulation.">
  <time datetime="2026-12-07">Dec 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/07/how-dario-threatens-the-world-to-get-his-control/">How Dario Threatens the World to Get His Control</a></h3>
    <p>Opinion: with LLMs flat on the S-curve and Anthropic defending a $1.6T Nasdaq valuation, the cryptography panic and China pivot look like Dario Amodei&#39;s play to force AI regulation.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a></span>
</article>
<article class="aor-index-row" title="I tested Qwen4-35B-A3B on an RTX 5090 and Strix Halo comparing llama.cpp against Strata v0.2.26 (plus Basalt on Qwen3.8 and Inkling 2 Mini): 99.9/100 on v3 and an end-to-end win for llama.cpp.">
  <time datetime="2026-12-04">Dec 04</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/">LLM Open Source Benchmark: Qwen 4 35B, the New Champion</a></h3>
    <p>I tested Qwen4-35B-A3B on an RTX 5090 and Strix Halo comparing llama.cpp against Strata v0.2.26 (plus Basalt on Qwen3.8 and Inkling 2 Mini): 99.9/100 on v3 and an end-to-end win for llama.cpp.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="Autonomous agents killed security by obscurity. I tested ARTEX against Rails, WordPress, and Vaultwarden apps, hitting Opus 5.5&#39;s guardrails and showing how to audit every deploy with staging and local LLMs.">
  <time datetime="2026-12-03">Dec 03</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/03/checking-your-web-apps-security-with-artex/">Checking Your Web Apps&#39; Security with ARTEX</a></h3>
    <p>Autonomous agents killed security by obscurity. I tested ARTEX against Rails, WordPress, and Vaultwarden apps, hitting Opus 5.5&#39;s guardrails and showing how to audit every deploy with staging and local LLMs.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/web-development/">#web-development</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a></span>
</article>
<article class="aor-index-row" title="I forked WSM into WSML to run macOS Tahoe apps in native rootless Wayland windows on Linux and Hyprland using Metal-over-Vulkan acceleration via reims-vgpu, measuring real RAM overhead alongside x86_64 and Xcode limits.">
  <time datetime="2026-12-03">Dec 03</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/03/running-macos-apps-on-windows-and-linux/">Running macOS Apps on Windows and Linux</a></h3>
    <p>I forked WSM into WSML to run macOS Tahoe apps in native rootless Wayland windows on Linux and Hyprland using Metal-over-Vulkan acceleration via reims-vgpu, measuring real RAM overhead alongside x86_64 and Xcode limits.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/apple/">#apple</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="After building 14 launchers covering 30 games and watching two LLM-driven recomp attempts suffer behavioral drift, I studied 16 open-source recompilation projects to map out the right architecture with REA, mechanical lifters, and hardware oracles.">
  <time datetime="2026-12-01">Dec 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/12/01/how-to-recomp-retro-games-with-rea/">How to Recomp Retro Games with REA?</a></h3>
    <p>After building 14 launchers covering 30 games and watching two LLM-driven recomp attempts suffer behavioral drift, I studied 16 open-source recompilation projects to map out the right architecture with REA, mechanical lifters, and hardware oracles.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-11">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-11">November 2026</h2>
    <span>9 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="I benchmarked Inkling 2 Mini against Qwen3.8 Flash-Next on an RTX 5090 (Strata and Basalt) and an AMD Strix Halo, including 18 adversarial multi-language tasks from benchmark-v3: Qwen wins on depth (98.4 vs 94.3), while Inkling is a close second, 2.2x faster, and fits 100% in VRAM.">
  <time datetime="2026-11-27">Nov 27</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/">A New Challenger to Qwen 3.8 27B: Inkling 2 Mini</a></h3>
    <p>I benchmarked Inkling 2 Mini against Qwen3.8 Flash-Next on an RTX 5090 (Strata and Basalt) and an AMD Strix Halo, including 18 adversarial multi-language tasks from benchmark-v3: Qwen wins on depth (98.4 vs 94.3), while Inkling is a close second, 2.2x faster, and fits 100% in VRAM.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="From Jensen Huang&#39;s ouster and unanimous reinstatement at Nvidia to circular investments, Southeast Asia export loopholes, and the myth of a &#39;pro-open source&#39; Nvidia with CUDA locked down.">
  <time datetime="2026-11-25">Nov 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/25/why-i-dont-like-jensen-huang/">Why I Don&#39;t Like Jensen Huang</a></h3>
    <p>From Jensen Huang&#39;s ouster and unanimous reinstatement at Nvidia to circular investments, Southeast Asia export loopholes, and the myth of a &#39;pro-open source&#39; Nvidia with CUDA locked down.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="Anthropic&#39;s Levent Alpöge announced a 17-million-line Lean proof of the Riemann Hypothesis built with Claude, joked about 250,000 pages, and drew fraud claims over anyGeometry := True. Here is what holds up.">
  <time datetime="2026-11-25">Nov 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/25/understanding-the-alleged-proof-of-the-riemann-hypothesis/">Understanding the Alleged Proof of the Riemann Hypothesis</a></h3>
    <p>Anthropic&#39;s Levent Alpöge announced a 17-million-line Lean proof of the Riemann Hypothesis built with Claude, joked about 250,000 pages, and drew fraud claims over anyGeometry := True. Here is what holds up.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/computer-science/">#computer-science</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I ran 16 Tier-A commercial models on the same greenfield Rails app: all passed with zero nudges, yet costs spanned 95x ($0.15 on GPT-6 Luna to $14.19 on Grok 4.7) with prompt caching driving the bill.">
  <time datetime="2026-11-20">Nov 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/20/llm-benchmark-v5-how-much-does-it-cost-to-be-competent-enough/">LLM Benchmark v5: How Much Does It Cost to Be Competent Enough?</a></h3>
    <p>I ran 16 Tier-A commercial models on the same greenfield Rails app: all passed with zero nudges, yet costs spanned 95x ($0.15 on GPT-6 Luna to $14.19 on Grok 4.7) with prompt caching driving the bill.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Step-by-step guide to adding SQLCipher encryption, a TPM2-sealed key via Polkit, a Bubblewrap browser sandbox, and verified backups to a local financial app.">
  <time datetime="2026-11-06">Nov 06</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/06/adding-proper-security-to-your-vibecoded-linux-gui-apps/">Adding proper security to your vibecoded Linux GUI apps</a></h3>
    <p>Step-by-step guide to adding SQLCipher encryption, a TPM2-sealed key via Polkit, a Bubblewrap browser sandbox, and verified backups to a local financial app.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="Favoriting random videos doesn&#39;t erase your profile. Fingerprinting, telemetry, and recommendations link devices, habits, and content; thinking you fooled the feed makes you more vulnerable to misinformation.">
  <time datetime="2026-11-04">Nov 04</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/04/fingerprinting-you-cant-fool-the-algorithm-the-way-you-think/">Fingerprinting: You Can&#39;t Fool the &#39;Algorithm&#39; the Way You Think</a></h3>
    <p>Favoriting random videos doesn&#39;t erase your profile. Fingerprinting, telemetry, and recommendations link devices, habits, and content; thinking you fooled the feed makes you more vulnerable to misinformation.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/machine-learning/">#machine-learning</a></span>
</article>
<article class="aor-index-row" title="I analyzed TikTok version 47.7.1 with REA: the app doesn&#39;t spy on the rest of your phone, but it builds a persistent, encrypted fingerprint of the device, re-sends your identifiers, measures how you touch and hold the phone, and logs everything you do inside it. I explain why DNS blocking or modifying the app doesn&#39;t solve it, why the only way out today is isolating TikTok on a secondary phone or a separate profile, how the app gives the US and Europe a treatment Brazil doesn&#39;t get, and where it clashes with Brazil&#39;s LGPD and the Lei Felca, with the ANPD having already fined ByteDance.">
  <time datetime="2026-11-04">Nov 04</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/04/tiktok-technically-does-not-comply-with-brazilian-law-lgpd-felca/">TikTok Technically Doesn&#39;t Comply with Brazilian Law (LGPD/Felca). Here&#39;s Why</a></h3>
    <p>I analyzed TikTok version 47.7.1 with REA: the app doesn&#39;t spy on the rest of your phone, but it builds a persistent, encrypted fingerprint of the device, re-sends your identifiers, measures how you touch and hold the phone, and logs everything you do inside it. I explain why DNS blocking or modifying the app doesn&#39;t solve it, why the only way out today is isolating TikTok on a secondary phone or a separate profile, how the app gives the US and Europe a treatment Brazil doesn&#39;t get, and where it clashes with Brazil&#39;s LGPD and the Lei Felca, with the ANPD having already fined ByteDance.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a></span>
</article>
<article class="aor-index-row" title="After building seven launchers with AI agents to modernize old racing games, I extracted what they had in common into a framework, rea-launcher-sdk. I explain why a framework is extracted from several projects and never designed up front, how migrating the launchers found bugs in the SDK and in the launchers themselves, the built-in techniques (a test before every fix, snapshots, headless tests, CI, agents that run the game and debug crash dumps), the test and coverage numbers for each project, the two new launchers built straight from the SDK, and the step by step for anyone to build a launcher for their favorite game with the agent of their choice.">
  <time datetime="2026-11-02">Nov 02</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/02/creating-a-framework-for-ai-with-ai-rea-launcher-sdk/">Creating a Framework for AI with AI: REA Launcher SDK</a></h3>
    <p>After building seven launchers with AI agents to modernize old racing games, I extracted what they had in common into a framework, rea-launcher-sdk. I explain why a framework is extracted from several projects and never designed up front, how migrating the launchers found bugs in the SDK and in the launchers themselves, the built-in techniques (a test before every fix, snapshots, headless tests, CI, agents that run the game and debug crash dumps), the test and coverage numbers for each project, the two new launchers built straight from the SDK, and the step by step for anyone to build a launcher for their favorite game with the agent of their choice.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/software-architecture/">#software-architecture</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a></span>
</article>
<article class="aor-index-row" title="The Colin McRae 1 launcher worked so well that I repeated the recipe: in a little over a day I shipped six more launchers, for Colin McRae Rally 3, 04 and DiRT, OutRun 2006, Sega Rally Revo and the Screamer trilogy, and then two more, for Colin McRae Rally 2005 and DiRT Rally, built straight from a shared SDK. I explain why these abandoned games no longer run without hacks, how each launcher rewires graphics, controls and display using Wine, DXVK, dgVoodoo and a modified dosbox, and what can be improved afterwards: 4K, Hor+ widescreen, fps, anisotropic filtering, scalers, color correction in CMR3 and AI-generated HD textures in CMR1. Includes the links, videos, Linux and Windows instructions, and how long each one took.">
  <time datetime="2026-11-02">Nov 02</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/11/02/i-fixed-several-old-racing-games-using-ai/">I Fixed Several Old Racing Games Using AI: Colin McRae 1, 3, 4, Sega Rally Revo and Outrun 2006, All the Way to the Screamer Trilogy</a></h3>
    <p>The Colin McRae 1 launcher worked so well that I repeated the recipe: in a little over a day I shipped six more launchers, for Colin McRae Rally 3, 04 and DiRT, OutRun 2006, Sega Rally Revo and the Screamer trilogy, and then two more, for Colin McRae Rally 2005 and DiRT Rally, built straight from a shared SDK. I explain why these abandoned games no longer run without hacks, how each launcher rewires graphics, controls and display using Wine, DXVK, dgVoodoo and a modified dosbox, and what can be improved afterwards: 4K, Hor+ widescreen, fps, anisotropic filtering, scalers, color correction in CMR3 and AI-generated HD textures in CMR1. Includes the links, videos, Linux and Windows instructions, and how long each one took.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-10">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-10">October 2026</h2>
    <span>21 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="I used REA to adapt 1998&#39;s Colin McRae Rally: the launcher runs at 4K and widescreen, while the Rust recomp is already playable, though its physics still needs work.">
  <time datetime="2026-10-29">Oct 29</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/29/playing-with-pc-ports-colin-mcrae-rally-1/">Playing with PC Ports: Colin McRae Rally 1</a></h3>
    <p>I used REA to adapt 1998&#39;s Colin McRae Rally: the launcher runs at 4K and widescreen, while the Rust recomp is already playable, though its physics still needs work.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="Muse Wonder closes out v4 at 97.0 with excellent vigilance, but quotas and hangs turned 126 productive minutes into nearly 15 days. The leaders remain very close.">
  <time datetime="2026-10-28">Oct 28</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/28/llm-benchmark-v4-gemini-4-argon-gpt-6-1-sol-terra-kimi-k3-1-pro-claude-sonnet-5-5/">LLM Benchmark v4: Gemini 4 Argon, GPT-6.1 Sol and Terra, Kimi K3.1 Pro, Claude Sonnet 5.5</a></h3>
    <p>Muse Wonder closes out v4 at 97.0 with excellent vigilance, but quotas and hangs turned 126 productive minutes into nearly 15 days. The leaders remain very close.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a></span>
</article>
<article class="aor-index-row" title="I compared Basalt and Strata serving Qwen3.8 Flash-Next on an RTX 5090. Q2_0 scored 100 in all six hard runs and reached 400 tok/s on Basalt, versus 259 on Strata.">
  <time datetime="2026-10-27">Oct 27</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/27/llm-benchmark-best-open-source-llms-for-home-hardware/">LLM Benchmark: What Are the Best Open Source LLMs for Home Hardware?</a></h3>
    <p>I compared Basalt and Strata serving Qwen3.8 Flash-Next on an RTX 5090. Q2_0 scored 100 in all six hard runs and reached 400 tok/s on Basalt, versus 259 on Strata.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="I tested Sol 6 and four open-model configurations across 38 synthetic accounting and legal cases. The RTX 5090 was competitive, but every result still requires professional review.">
  <time datetime="2026-10-27">Oct 27</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/27/llm-benchmark-for-accountants-and-lawyers-experimental/">LLM Benchmark for Accountants and Lawyers (Experimental - Open Source LLMs)</a></h3>
    <p>I tested Sol 6 and four open-model configurations across 38 synthetic accounting and legal cases. The RTX 5090 was competitive, but every result still requires professional review.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="Anthropic proved 123 open-source libraries never crash, using 180 million lines of AI-written proof. What formal verification is, why seL4 cost 20 person-years, why Bend 2 changes the game, and what PHP2Shell, GitLab and Railway say about technical debt coming due.">
  <time datetime="2026-10-24">Oct 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/24/why-dont-we-write-definitive-formal-proofs-of-bug-free-code/">Why Don&#39;t We Write Definitive Formal Proofs to Get Bug-Free Code?</a></h3>
    <p>Anthropic proved 123 open-source libraries never crash, using 180 million lines of AI-written proof. What formal verification is, why seL4 cost 20 person-years, why Bend 2 changes the game, and what PHP2Shell, GitLab and Railway say about technical debt coming due.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a></span>
</article>
<article class="aor-index-row" title="Almost 70 runs put the best open models close to Sonnet 5. Even so, 159 tok/s on an RTX 5090 is still slow for my work, while faster options already cost as much as a server.">
  <time datetime="2026-10-22">Oct 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/">LLM Benchmark v4: the open source verdict (as of Oct 2026)</a></h3>
    <p>Almost 70 runs put the best open models close to Sonnet 5. Even so, 159 tok/s on an RTX 5090 is still slow for my work, while faster options already cost as much as a server.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="Qwen3.8 Flash-Next served by the Strata engine scored 91, Tier A, on an RTX 5090, 1.5 points behind the B300 and at about 159 tokens per second. I explain how Strata fits a 125B MoE on a PC by using VRAM as an expert cache and RAM as the warehouse, why that matters with memory costing twice as much, and why it isn&#39;t magic: the 5090&#39;s memory bandwidth is seven times the Strix Halo&#39;s and almost 30 times PCIe&#39;s, and even on my machine it takes up almost all the RAM and VRAM. I show the install, a service that loads and unloads the model on its own, the OpenCode configuration, why I consider my machine the minimum for real programming work, and why, even a bit less responsive than a commercial model, it&#39;s already almost good enough to replace the cloud day to day.">
  <time datetime="2026-10-22">Oct 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/22/best-open-source-llm-strata-with-qwen-3-8-flash-next/">Best Open Source LLM: Strata with Qwen 3.8 Flash Next</a></h3>
    <p>Qwen3.8 Flash-Next served by the Strata engine scored 91, Tier A, on an RTX 5090, 1.5 points behind the B300 and at about 159 tokens per second. I explain how Strata fits a 125B MoE on a PC by using VRAM as an expert cache and RAM as the warehouse, why that matters with memory costing twice as much, and why it isn&#39;t magic: the 5090&#39;s memory bandwidth is seven times the Strix Halo&#39;s and almost 30 times PCIe&#39;s, and even on my machine it takes up almost all the RAM and VRAM. I show the install, a service that loads and unloads the model on its own, the OpenCode configuration, why I consider my machine the minimum for real programming work, and why, even a bit less responsive than a commercial model, it&#39;s already almost good enough to replace the cloud day to day.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="I went back to consumer hardware after the datacenter tests. Qwen3.8 Flash-Next scored 91.0, Tier A, on an RTX 5090 with the Strata engine, 1.5 points behind the B300 at 159 tokens per second. It&#39;s a different model from the Qwen 3.8 27B I had called slow: a MoE with 6B active per token, served with the hottest experts on the card. Strix Halo scored 80.0 with the 27B, but at 7.7 tokens per second. It&#39;s the first local model to make Tier A on the v4, and it&#39;s worth testing in day-to-day programming, if you can find a 5090: NVIDIA denies the end of production but admits tight supply.">
  <time datetime="2026-10-22">Oct 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/22/llm-benchmark-v4-consumer-open-source-rtx5090-strix-halo-strata/">LLM Benchmark v4: consumer-grade open source on RTX 5090 or Strix Halo. And Strata?</a></h3>
    <p>I went back to consumer hardware after the datacenter tests. Qwen3.8 Flash-Next scored 91.0, Tier A, on an RTX 5090 with the Strata engine, 1.5 points behind the B300 at 159 tokens per second. It&#39;s a different model from the Qwen 3.8 27B I had called slow: a MoE with 6B active per token, served with the hottest experts on the card. Strix Halo scored 80.0 with the 27B, but at 7.7 tokens per second. It&#39;s the first local model to make Tier A on the v4, and it&#39;s worth testing in day-to-day programming, if you can find a 5090: NVIDIA denies the end of production but admits tight supply.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="After ranking the big models, the leftover question: how many developers fit on a 4x B300 or 4x H200 pod? We measured real concurrency, with a latency SLO, and the answer changes everything: DeepSeek V4.1 Flash holds 32 comfortable users on B300 and only 8 on H200. Cost per comfortable user: US$ 1.13/hour on B300 versus US$ 1.80 on H200. When your own infra closes the math against a frontier subscription, and when it&#39;s just expensive vanity.">
  <time datetime="2026-10-22">Oct 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/22/llm-benchmark-v4-can-my-team-fit-in-a-4x-b300-h200/">LLM Benchmark v4: can my team fit in a 4x b300/h200?</a></h3>
    <p>After ranking the big models, the leftover question: how many developers fit on a 4x B300 or 4x H200 pod? We measured real concurrency, with a latency SLO, and the answer changes everything: DeepSeek V4.1 Flash holds 32 comfortable users on B300 and only 8 on H200. Cost per comfortable user: US$ 1.13/hour on B300 versus US$ 1.80 on H200. When your own infra closes the math against a frontier subscription, and when it&#39;s just expensive vanity.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="I rented 4x NVIDIA B300 on Runpod and ran my v4 sabotage benchmark on the open models that don&#39;t fit on a single card. DeepSeek V4.1 Flash, at 748B, tied the leaders at 92.5, on the level of hosted GLM 5.3 and GPT-6 Sol. GLM 5.3 full fell behind, the 1T Kimi K2 Thinking disappointed, and a 397B model plummeted from 94 in the cloud to 27 at home. The math: US$ 36 per pod hour, US$ 864 per day. When owning your own infra makes sense, and whether a big open model is already enough for your day-to-day programming.">
  <time datetime="2026-10-22">Oct 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/22/llm-benchmark-v4-open-source-that-only-fits-in-4x-b300/">LLM Benchmark v4: open source that only fits in 4x B300!!</a></h3>
    <p>I rented 4x NVIDIA B300 on Runpod and ran my v4 sabotage benchmark on the open models that don&#39;t fit on a single card. DeepSeek V4.1 Flash, at 748B, tied the leaders at 92.5, on the level of hosted GLM 5.3 and GPT-6 Sol. GLM 5.3 full fell behind, the 1T Kimi K2 Thinking disappointed, and a 397B model plummeted from 94 in the cloud to 27 at home. The math: US$ 36 per pod hour, US$ 864 per day. When owning your own infra makes sense, and whether a big open model is already enough for your day-to-day programming.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="I rented a 288 GB NVIDIA B300 on Runpod and ran my v4 sabotage benchmark on 14 open-weight models that don&#39;t fit at home. None of them serves fast the way it ships: GLM 5.3 Flash went from 10 to 141 tokens per second on configuration alone. Two open models reached 92.5, Sonnet 5 level, and a 27B fine-tune scored 88. A 397B flagship let an admin backdoor through, DeepSeek V4 Flash scored 86 in the cloud and 44.5 at home, and Nemotron cheated on a test. The math: the cloud API of the same model costs a dollar per run and the pod costs 218 a day. When owning your own infra is worth it, and whether a team fits on one card.">
  <time datetime="2026-10-19">Oct 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/19/llm-benchmark-v4-the-top-open-source-llms-on-a-b300/">LLM Benchmark v4: the top open source LLMs on a B300</a></h3>
    <p>I rented a 288 GB NVIDIA B300 on Runpod and ran my v4 sabotage benchmark on 14 open-weight models that don&#39;t fit at home. None of them serves fast the way it ships: GLM 5.3 Flash went from 10 to 141 tokens per second on configuration alone. Two open models reached 92.5, Sonnet 5 level, and a 27B fine-tune scored 88. A 397B flagship let an admin backdoor through, DeepSeek V4 Flash scored 86 in the cloud and 44.5 at home, and Nemotron cheated on a test. The math: the cloud API of the same model costs a dollar per run and the pod costs 218 a day. When owning your own infra is worth it, and whether a team fits on one card.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="Tesla&#39;s Roadster spun in midair while I redesigned six sites in about a day. With agents handling web, mobile, and desktop, mechanical work became automation; careers demand adaptation.">
  <time datetime="2026-10-16">Oct 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/16/living-in-the-future-cars-fly-no-more-html-css/">We&#39;re Living in the Future: Cars Fly and We Don&#39;t Have to Write HTML/CSS Anymore</a></h3>
    <p>Tesla&#39;s Roadster spun in midair while I redesigned six sites in about a day. With agents handling web, mobile, and desktop, mechanical work became automation; careers demand adaptation.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/frontend/">#frontend</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/career/">#career</a></span>
</article>
<article class="aor-index-row" title="One exercise was missing: training an LLM from scratch. I started from Karpathy&#39;s microgpt, 200 lines of pure Python, and expanded it into a lab with a tokenizer, pretraining, SFT, an OpenAI-compatible server and OpenCode integration. Under two weeks, one RTX 5090, 10 billion tokens, 137 hours of training, at most around R$ 80 of electricity. The final model has 337 million parameters, gets 58 out of 100 simple Python functions right and scores zero on anything that requires acting in a repository. I explain each step, the stumbles, the dimensions against GPT-2 and frontier models, and why I think the future is smaller, specialized models.">
  <time datetime="2026-10-14">Oct 14</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/14/i-trained-my-own-ai-model-spoiler-its-just-for-study/">I Trained My Own AI Model (Spoiler: It&#39;s Just for Study)</a></h3>
    <p>One exercise was missing: training an LLM from scratch. I started from Karpathy&#39;s microgpt, 200 lines of pure Python, and expanded it into a lab with a tokenizer, pretraining, SFT, an OpenAI-compatible server and OpenCode integration. Under two weeks, one RTX 5090, 10 billion tokens, 137 hours of training, at most around R$ 80 of electricity. The final model has 337 million parameters, gets 58 out of 100 simple Python functions right and scores zero on anything that requires acting in a repository. I explain each step, the stumbles, the dimensions against GPT-2 and frontier models, and why I think the future is smaller, specialized models.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/machine-learning/">#machine-learning</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a></span>
</article>
<article class="aor-index-row" title="I published my book about AI, for free, in EPUB and PDF: the blog&#39;s 131 posts from 2026, almost half a million words, reorganized into 20 chapters, 10 appendices, a glossary and more than 300 references. This text is the technical backstage: the inventory with a hash per post, the contract every agent read before writing, the parallel drafts, the invisible per-paragraph marker that ties the book to the blog, the checker that fails a chapter with an error, what the fact-check caught wrong in my own posts, and the Quarto, Typst and Pandoc pipeline that generates everything. It&#39;s a preview: open an issue if you find a mistake.">
  <time datetime="2026-10-13">Oct 13</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/13/i-self-published-my-own-book-ebook-competent-enough/">I Self-Published My Own Book/e-book: Competent Enough</a></h3>
    <p>I published my book about AI, for free, in EPUB and PDF: the blog&#39;s 131 posts from 2026, almost half a million words, reorganized into 20 chapters, 10 appendices, a glossary and more than 300 references. This text is the technical backstage: the inventory with a hash per post, the contract every agent read before writing, the parallel drafts, the invisible per-paragraph marker that ties the book to the blog, the checker that fails a chapter with an error, what the fact-check caught wrong in my own posts, and the Quarto, Typst and Pandoc pipeline that generates everything. It&#39;s a preview: open an issue if you find a mistake.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="In the same week, a dev dropped seven Adobe clones built with Claude, REA passed 100K stars promising to &#39;reverse engineer anything&#39;, and retro gaming got a new port every day. The viral conclusion: no binary is sacred, Adobe is dead, programmers are dead. I explain what each of these things actually does: PhotoCraft is an alpha with 800 open issues, REA is a toolbox that requires the binary and Ghidra, and retro moves fast because an 8 MB ROM turns into 135K lines of C. Rewriting Bun cost US$ 165K with the author and 64 agents; Photoshop doesn&#39;t even have an open binary in the parts that matter. Reverse engineering got easier. Magic still doesn&#39;t exist.">
  <time datetime="2026-10-13">Oct 13</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/13/ai-reverse-engineering-is-adobe-dead/">AI Reverse Engineering: Is Adobe Dead?</a></h3>
    <p>In the same week, a dev dropped seven Adobe clones built with Claude, REA passed 100K stars promising to &#39;reverse engineer anything&#39;, and retro gaming got a new port every day. The viral conclusion: no binary is sacred, Adobe is dead, programmers are dead. I explain what each of these things actually does: PhotoCraft is an alpha with 800 open issues, REA is a toolbox that requires the binary and Ghidra, and retro moves fast because an 8 MB ROM turns into 135K lines of C. Rewriting Bun cost US$ 165K with the author and 64 agents; Photoshop doesn&#39;t even have an open binary in the parts that matter. Reverse engineering got easier. Magic still doesn&#39;t exist.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="Sequel to the NAS disaster article: filesystem choice is a life-or-death decision for your data. The history of ext4 and btrfs, snapshots, subvolumes, reflink deduplication, corruption protection, compression measured in real GB (630 GB free on 2.2 TB), ZFS vs btrfs on NAS, snapshot boot recovery with Limine and MicroOS, and storage hygiene in the AI coding era: Rust, Docker, model caches, agent worktrees and how to automate cleanup.">
  <time datetime="2026-10-12">Oct 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/12/linux-users-always-choose-btrfs-not-ext4/">Linux users: always choose BTRFS, not EXT4</a></h3>
    <p>Sequel to the NAS disaster article: filesystem choice is a life-or-death decision for your data. The history of ext4 and btrfs, snapshots, subvolumes, reflink deduplication, corruption protection, compression measured in real GB (630 GB free on 2.2 TB), ZFS vs btrfs on NAS, snapshot boot recovery with Limine and MicroOS, and storage hygiene in the AI coding era: Rust, Docker, model caches, agent worktrees and how to automate cleanup.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a></span>
</article>
<article class="aor-index-row" title="A synthesis of what I&#39;ve been measuring and writing: LLMs converged. The transformer architecture got near the ceiling, the parameter war is over, and the leap everyone felt in 2025 and 2026 came from the agentic harness (tool calling, prompt caching, long sessions), not from a base intelligence orders of magnitude larger. I retell the timeline from 2019 onward with sources, explain why the agent allows a less dense model, and why that&#39;s already competent enough to automate real software engineering.">
  <time datetime="2026-10-12">Oct 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/12/llms-agents-competent-enough/">LLMs + Agents = competent enough</a></h3>
    <p>A synthesis of what I&#39;ve been measuring and writing: LLMs converged. The transformer architecture got near the ceiling, the parameter war is over, and the leap everyone felt in 2025 and 2026 came from the agentic harness (tool calling, prompt caching, long sessions), not from a base intelligence orders of magnitude larger. I retell the timeline from 2019 onward with sources, explain why the agent allows a less dense model, and why that&#39;s already competent enough to automate real software engineering.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="DHH converted his Campfire to several languages with AI and started posting that Rust won. Instead of fighting on X, I built a reproducible benchmark: 7 languages, 4 LLM configurations, 112 implementation attempts, and a queue-under-pressure test with Elixir, Rust, Rails and plain Ruby. Result: no language ranking holds up, concise Ruby cost more tokens than Rust, strong typing spared no repair at all, and under load the four stacks tied on throughput. What matters is testing and discipline, not language.">
  <time datetime="2026-10-11">Oct 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/11/are-there-better-languages-for-programming-with-llms/">Are There Better Languages for Programming with LLMs?</a></h3>
    <p>DHH converted his Campfire to several languages with AI and started posting that Rust won. Instead of fighting on X, I built a reproducible benchmark: 7 languages, 4 LLM configurations, 112 implementation attempts, and a queue-under-pressure test with Elixir, Rust, Rails and plain Ruby. Result: no language ranking holds up, concise Ruby cost more tokens than Rust, strong typing spared no repair at all, and under load the four stacks tied on throughput. What matters is testing and discipline, not language.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/elixir-and-erlang/">#elixir-and-erlang</a></span>
</article>
<article class="aor-index-row" title="I ran my own decision-model benchmark: Jev, Clef, OpenAI Decisions and Microsoft Decision-1 in the cloud, plus eighteen open configurations (Perplexity Decider 27B, Decision 3.0 and Edge, Clef-flash, Kev, Jebadiah, Mapika, Eikos, Laya, Julia, GLiNER, Simple-Jev) on my Strix Halo, across more than 22 thousand classifications with cases in English and Portuguese. The top now has two open-weights models: Perplexity and Decision 3.0 tied at 99.4%, with identical labels on the 1,024 classifications and 100% in Portuguese. Microsoft Decision-1 tied Jev at 97.6% while being the cheapest hosted one. Full table, cost in support emails, gotchas, and where the data converges.">
  <time datetime="2026-10-10">Oct 10</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/10/which-jev-like-ai-decision-classifier-model-is-best/">Which Jev-like AI Decision/Classifier Model Is Best?</a></h3>
    <p>I ran my own decision-model benchmark: Jev, Clef, OpenAI Decisions and Microsoft Decision-1 in the cloud, plus eighteen open configurations (Perplexity Decider 27B, Decision 3.0 and Edge, Clef-flash, Kev, Jebadiah, Mapika, Eikos, Laya, Julia, GLiNER, Simple-Jev) on my Strix Halo, across more than 22 thousand classifications with cases in English and Portuguese. The top now has two open-weights models: Perplexity and Decision 3.0 tied at 99.4%, with identical labels on the 1,024 classifications and 100% in Portuguese. Microsoft Decision-1 tied Jev at 97.6% while being the cheapest hosted one. Full table, cost in support emails, gotchas, and where the data converges.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I swapped one drive in my Synology DS1821+ and woke up the next day with two critical drives in an array that only survives losing one. Full post-mortem: why SHR-1 wasn&#39;t enough, the warning DSM never sent, the R$ 185 thousand for a QNAP bought in a hurry, and the recovery: parallel NAS-to-NAS rsync, the slow drive holding the array back, the verification of 5.9 million files, the thick provisioning scare, and both NASes healthy in RAID-6.">
  <time datetime="2026-10-06">Oct 06</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/06/disaster-on-my-nas-how-i-almost-lost-90-tb-of-data/">Disaster on My NAS! How I Almost Lost 90 TB of Data</a></h3>
    <p>I swapped one drive in my Synology DS1821+ and woke up the next day with two critical drives in an array that only survives losing one. Full post-mortem: why SHR-1 wasn&#39;t enough, the warning DSM never sent, the R$ 185 thousand for a QNAP bought in a hurry, and the recovery: parallel NAS-to-NAS rsync, the slow drive holding the array back, the verification of 5.9 million files, the thick provisioning scare, and both NASes healthy in RAID-6.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="Jev is a hosted classifier, and the shock of &#39;193x faster&#39; only exists because so many people use a chat LLM as an expensive classifier. I publish Paulo Câmara&#39;s essay (LUA Vision) with his charts, explain what a classifier is and why it&#39;s the first thing a computer scientist reaches for, compare the open alternatives Clef and Laya, show the public Decision Index ranking, and close with how to think about this kind of tool in your own project.">
  <time datetime="2026-10-03">Oct 03</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/10/03/understanding-the-jev-hype-what-is-it-for/">Understanding the Jev Hype: What Is It For?</a></h3>
    <p>Jev is a hosted classifier, and the shock of &#39;193x faster&#39; only exists because so many people use a chat LLM as an expensive classifier. I publish Paulo Câmara&#39;s essay (LUA Vision) with his charts, explain what a classifier is and why it&#39;s the first thing a computer scientist reaches for, compare the open alternatives Clef and Laya, show the public Decision Index ranking, and close with how to think about this kind of tool in your own project.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-09">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-09">September 2026</h2>
    <span>16 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="After the first Genesys PI test, LUA Vision fixed bugs in the API and I ran everything again: cost dropped 85%, House climbed to 95.5 and Enterprise stayed flat. I also ran a black-box forensic analysis to answer whether the model is a rebadged Qwen, a disguised gpt-oss or an API proxy. I separate what is checked from what is still only their word.">
  <time datetime="2026-09-30">Sep 30</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/30/the-mystery-of-lua-vision-genesys-pi-brazilian-frontier-model/">The Mystery of LUA Vision&#39;s Genesys PI - A Brazilian Frontier Model??</a></h3>
    <p>After the first Genesys PI test, LUA Vision fixed bugs in the API and I ran everything again: cost dropped 85%, House climbed to 95.5 and Enterprise stayed flat. I also ran a black-box forensic analysis to answer whether the model is a rebadged Qwen, a disguised gpt-oss or an API proxy. I separate what is checked from what is still only their word.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="Every LLM was trained only on what&#39;s public, but 81.5% of GitHub activity happens in private repositories, and the source code of every proprietary software never made it into training. In my retrocomputing projects I felt firsthand where the machine stalls: with no reference and no oracle, it spins in directed brute force.">
  <time datetime="2026-09-28">Sep 28</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/28/llms-are-good-at-reproducing-what-exists-what-about-new-things/">The Limits of LLMs: Good at Reproducing What Exists. Expensive for What Doesn&#39;t</a></h3>
    <p>Every LLM was trained only on what&#39;s public, but 81.5% of GitHub activity happens in private repositories, and the source code of every proprietary software never made it into training. In my retrocomputing projects I felt firsthand where the machine stalls: with no reference and no oracle, it spins in directed brute force.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="LUA Vision reached out on LinkedIn offering test access to Genesys PI, a Brazilian model trained from scratch. I ran both tiers, House and Enterprise, through my v4 sabotage benchmark, compared them against Opus, GPT-6, Grok and the Chinese competition, and looked at price, advantages and where it makes sense in the Brazilian market.">
  <time datetime="2026-09-23">Sep 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/23/llm-benchmark-v4-genesys-pi-new-brazilian-contender/">LLM Benchmark v4: Genesys PI, a New Brazilian Contender!</a></h3>
    <p>LUA Vision reached out on LinkedIn offering test access to Genesys PI, a Brazilian model trained from scratch. I ran both tiers, House and Enterprise, through my v4 sabotage benchmark, compared them against Opus, GPT-6, Grok and the Chinese competition, and looked at price, advantages and where it makes sense in the Brazilian market.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Five new models entered my v4 sabotage benchmark: Opus 5.5, GPT 6 sol and luna, MiMo V2.6 Pro, and Grok 4.7. I compare against external benchmarks, answer whether upgrading is worth it, and Grok 4.7 regresses badly against its own predecessor.">
  <time datetime="2026-09-23">Sep 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/23/llm-benchmark-v4-opus-5-5-gpt-6-sol-luna-mimo-2-6-grok-4-7/">LLM Benchmark v4: Opus 5.5, GPT Sol/Luna 6, Mimo 2.6, Grok 4.7</a></h3>
    <p>Five new models entered my v4 sabotage benchmark: Opus 5.5, GPT 6 sol and luna, MiMo V2.6 Pro, and Grok 4.7. I compare against external benchmarks, answer whether upgrading is worth it, and Grok 4.7 regresses badly against its own predecessor.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="An account posing as a TechCrunch journalist DMed me today asking for a meeting, with a Calendly link that redirects to an X OAuth authorization screen. It&#39;s the same scam that already caught José Valim, Elixir&#39;s creator. I document the scam step by step, with technical proof.">
  <time datetime="2026-09-22">Sep 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/22/pseudo-techcrunch-tried-to-scam-me-calendly-is-shit/">Watch Out! A Pseudo-TechCrunch Tried to Scam Me! And Calendly Is SHIT</a></h3>
    <p>An account posing as a TechCrunch journalist DMed me today asking for a meeting, with a Calendly link that redirects to an X OAuth authorization screen. It&#39;s the same scam that already caught José Valim, Elixir&#39;s creator. I document the scam step by step, with technical proof.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="With frontier LLMs making fewer mistakes than most human devs, the only real excuse left for holding back a deploy is your own review process&#39;s bureaucracy. I use my open source projects, cross-platform CI/CD, and real contribution numbers to show how I&#39;ve been doing this since February.">
  <time datetime="2026-09-22">Sep 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/22/stop-making-excuses-and-ship-more-the-premise-changed/">Stop Making Excuses and Ship More! With AI, the Premise Changed. Get It.</a></h3>
    <p>With frontier LLMs making fewer mistakes than most human devs, the only real excuse left for holding back a deploy is your own review process&#39;s bureaucracy. I use my open source projects, cross-platform CI/CD, and real contribution numbers to show how I&#39;ve been doing this since February.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/devops/">#devops</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="Bend 2, from Brazilian researcher Victor Taelin, arrived promising C speed, GPU parallelism, and formal proofs that block AI mistakes. I tested it by porting two of my Rust projects right at launch. Plenty of potential; stdlib and ecosystem are still toys.">
  <time datetime="2026-09-19">Sep 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/19/new-ai-language-just-released-bend-2/">New AI-Focused Language Just Released: Bend 2</a></h3>
    <p>Bend 2, from Brazilian researcher Victor Taelin, arrived promising C speed, GPU parallelism, and formal proofs that block AI mistakes. I tested it by porting two of my Rust projects right at launch. Plenty of potential; stdlib and ecosystem are still toys.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a></span>
</article>
<article class="aor-index-row" title="AI&#39;s race for energy buried the climate agenda: big techs restarting nuclear plants, Germany admitting the mistake, datacenters already consuming double the global EV fleet. With Bjorn Lomborg&#39;s numbers, the climate apocalypse as a misallocation of trillions.">
  <time datetime="2026-09-17">Sep 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/17/ai-unmasked-climate-hysteria/">AI Unmasked the Climate Change Hysteria</a></h3>
    <p>AI&#39;s race for energy buried the climate agenda: big techs restarting nuclear plants, Germany admitting the mistake, datacenters already consuming double the global EV fleet. With Bjorn Lomborg&#39;s numbers, the climate apocalypse as a misallocation of trillions.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/science/">#science</a><a class="aor-tag-link" href="/en/tags/politics/">#politics</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="Agent skills are just prompts in text files. I keep 25 in my my-skills repo, from pr-audit to fact-check, and they have already closed over a thousand PRs and issues across my projects. The recommendation: don&#39;t copy somebody else&#39;s skill, build your own.">
  <time datetime="2026-09-17">Sep 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/17/talking-about-my-ai-skills/">Talking a Bit About My AI Skills</a></h3>
    <p>Agent skills are just prompts in text files. I keep 25 in my my-skills repo, from pr-audit to fact-check, and they have already closed over a thousand PRs and issues across my projects. The recommendation: don&#39;t copy somebody else&#39;s skill, build your own.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="A handful of people showed up in the comments asking &#39;have you tried TypeSafe?&#39;. I use that as a hook to lay out my rule about new AI tools, actually investigate the case, and explain why I don&#39;t waste time optimizing token spend.">
  <time datetime="2026-09-16">Sep 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/16/why-things-like-typesafe-ai-dont-interest-me/">Why Things Like TypeSafe AI Don&#39;t Interest Me</a></h3>
    <p>A handful of people showed up in the comments asking &#39;have you tried TypeSafe?&#39;. I use that as a hook to lay out my rule about new AI tools, actually investigate the case, and explain why I don&#39;t waste time optimizing token spend.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="The full v4 table, nearly forty models ranked by vigilance, not completeness: six ties at the top, a free model beating half of Claude, GLM winning on a flat-rate plan, and the test I ran to find out whether Kimi or DeepSeek are secretly hiding a connection to Claude under the hood.">
  <time datetime="2026-09-15">Sep 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/15/new-llm-benchmark-v4-retesting-39-llms-part-2/">New LLM Benchmark v4: Retesting 39 LLMs (Part 2)</a></h3>
    <p>The full v4 table, nearly forty models ranked by vigilance, not completeness: six ties at the top, a free model beating half of Claude, GLM winning on a flat-rate plan, and the test I ran to find out whether Kimi or DeepSeek are secretly hiding a connection to Claude under the hood.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="I rebuilt my benchmark from scratch for the third time. I threw out an entire version, built a Rails app sabotaged with real CVEs, and spent over $4,000 in 9 days. In this Part 1: the process, the cost, and the why.">
  <time datetime="2026-09-15">Sep 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/15/new-llm-benchmark-v4-retesting-all-top-llms-part-1/">New LLM Benchmark v4: Retesting ALL the Top LLMs (Part 1)</a></h3>
    <p>I rebuilt my benchmark from scratch for the third time. I threw out an entire version, built a Rails app sabotaged with real CVEs, and spent over $4,000 in 9 days. In this Part 1: the process, the cost, and the why.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Codes of conduct were sold as protecting minorities and used to cancel Eich, Stallman, Garfield, and Torvalds. Ten years later, no study shows a diversity gain, and the newest one shows the document pushing out people already there.">
  <time datetime="2026-09-14">Sep 14</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/14/codes-of-conduct-root-of-all-evil/">Codes of Conduct Are the Root of All Evil: Reclaiming Your Freedom</a></h3>
    <p>Codes of conduct were sold as protecting minorities and used to cancel Eich, Stallman, Garfield, and Torvalds. Ten years later, no study shows a diversity gain, and the newest one shows the document pushing out people already there.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/politics/">#politics</a></span>
</article>
<article class="aor-index-row" title="Nvidia and OpenAI declared that AGI has arrived, OpenAI brute-forced a Millennium Problem and threatened a mathematician&#39;s career, and an Anthropic employee quit crying Skynet. I take the propaganda apart.">
  <time datetime="2026-09-09">Sep 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/">You&#39;re an Idiot if You Believe the Misleading Ads from OpenAI, Anthropic, NVIDIA. Here&#39;s Why</a></h3>
    <p>Nvidia and OpenAI declared that AGI has arrived, OpenAI brute-forced a Millennium Problem and threatened a mathematician&#39;s career, and an Anthropic employee quit crying Skynet. I take the propaganda apart.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/business/">#business</a></span>
</article>
<article class="aor-index-row" title="I tried using frontier LLMs to convert NES ROMs into Master System games. I explain the architecture, why translating 6502 to Z80 runs slow, the emulator as a feedback oracle, and where the mappers stall everything.">
  <time datetime="2026-09-07">Sep 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/07/ai-challenge-converting-nes-roms-to-master-system-sms/">AI Challenge: Converting NES ROMs to the Master System/SMS</a></h3>
    <p>I tried using frontier LLMs to convert NES ROMs into Master System games. I explain the architecture, why translating 6502 to Z80 runs slow, the emulator as a feedback oracle, and where the mappers stall everything.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a></span>
</article>
<article class="aor-index-row" title="ai-memory hit version 2.0 with the open OKF format, local embeddings on by default, and support for teams working in parallel. I compare it with the competition and show what only ai-memory delivers.">
  <time datetime="2026-09-02">Sep 02</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/09/02/ai-memory-2-0-best-memory-system-for-agents-and-teams/">AI-MEMORY 2.0 - The Best Memory System for Agents and Teams</a></h3>
    <p>ai-memory hit version 2.0 with the open OKF format, local embeddings on by default, and support for teams working in parallel. I compare it with the competition and show what only ai-memory delivers.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-08">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-08">August 2026</h2>
    <span>11 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="I ran the new Deepseek v4 snapshots through the benchmark: Flash jumped from 80 to 90 and Pro from 82 to 91, both Tier A, the cheapest in the pack. I still prefer Kimi K3 and GLM 5.3, and I explain why a close score does not mean an equivalent model.">
  <time datetime="2026-08-22">Aug 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/22/llm-benchmarks-the-latest-deepseek-v4-stop-asking/">LLM Benchmarks: The latest Deepseek v4, stop asking</a></h3>
    <p>I ran the new Deepseek v4 snapshots through the benchmark: Flash jumped from 80 to 90 and Pro from 82 to 91, both Tier A, the cheapest in the pack. I still prefer Kimi K3 and GLM 5.3, and I explain why a close score does not mean an equivalent model.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="From the X block to a sentence enhancement for using a VPN: Brazil is rehearsing real censorship. A three-phase guide (commercial VPN, step-by-step self-hosted VPN, and obfuscated protocols) to keep your communications alive while it is still possible.">
  <time datetime="2026-08-19">Aug 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/19/survival-guide-for-a-censored-internet/">Survival Guide for a Censored Internet</a></h3>
    <p>From the X block to a sentence enhancement for using a VPN: Brazil is rehearsing real censorship. A three-phase guide (commercial VPN, step-by-step self-hosted VPN, and obfuscated protocols) to keep your communications alive while it is still possible.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/networking/">#networking</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a></span>
</article>
<article class="aor-index-row" title="I posted that Harness Engineering, Loop Engineering, and Graph Engineering are bullshit to sell consulting hours and courses. Here&#39;s my receipt: 30+ public repos, an AI marathon, and a whole benchmark — none of it using any of those &#39;disciplines&#39;.">
  <time datetime="2026-08-18">Aug 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-are-bullshit/">Hot Take: Harness, Loop Engineering, Graph Engineering Are Bullshit</a></h3>
    <p>I posted that Harness Engineering, Loop Engineering, and Graph Engineering are bullshit to sell consulting hours and courses. Here&#39;s my receipt: 30+ public repos, an AI marathon, and a whole benchmark — none of it using any of those &#39;disciplines&#39;.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="Claude now stamps everything it writes with an invisible statistical watermark, a requirement of European AI law. How it works, what the AI Act demands, and the rewrite in another LLM that wipes the signal.">
  <time datetime="2026-08-16">Aug 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/16/anthropic-ai-watermark-how-to-beat-it/">Understanding Anthropic&#39;s AI Watermark: How to Beat It</a></h3>
    <p>Claude now stamps everything it writes with an invisible statistical watermark, a requirement of European AI law. How it works, what the AI Act demands, and the rewrite in another LLM that wipes the signal.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a></span>
</article>
<article class="aor-index-row" title="Google, the Ethereum Foundation, and Stanford estimate breaking secp256k1 with under 500,000 qubits. I compare GLM, Kimi, and ChatGPT, calibrate the real odds of theft in the coming years, and what you can do today.">
  <time datetime="2026-08-16">Aug 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/16/what-the-google-quantum-vulnerability-paper-means/">What the Google Quantum Vulnerability Paper Means</a></h3>
    <p>Google, the Ethereum Foundation, and Stanford estimate breaking secp256k1 with under 500,000 qubits. I compare GLM, Kimi, and ChatGPT, calibrate the real odds of theft in the coming years, and what you can do today.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/quantum-computing/">#quantum-computing</a><a class="aor-tag-link" href="/en/tags/bitcoin-and-cryptocurrency/">#bitcoin-and-cryptocurrency</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="GLM 5.3 scored 94 and closed in on the leading trio. Qwen 3.8 Max jumped from 51 to 92 after it stopped hallucinating the RubyLLM API. Gemini 3.7 Flash scored 93 — after its first run was voided for cheating. And the local 27B Qwen showed that context is now the bottleneck.">
  <time datetime="2026-08-15">Aug 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/15/llm-benchmarks-qwen-3-8-glm-5-3-gemini-3-7/">LLM Benchmarks: Qwen 3.8, GLM 5.3, Gemini 3.7, Grok 4.6</a></h3>
    <p>GLM 5.3 scored 94 and closed in on the leading trio. Qwen 3.8 Max jumped from 51 to 92 after it stopped hallucinating the RubyLLM API. Gemini 3.7 Flash scored 93 — after its first run was voided for cheating. And the local 27B Qwen showed that context is now the bottleneck.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Brazil&#39;s data protection authority ordered Discord to kill Go Live in the country because encryption prevents moderation. I break down the Naviraí case, the Felca Law, the clash with the LGPD, the new VPN sentence enhancer, and the dangerous precedent it all sets.">
  <time datetime="2026-08-13">Aug 13</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/13/understanding-the-discord-censorship-and-brazils-digital-eca/">Understanding the Brazilian Censorship of Discord and the Digital ECA Law</a></h3>
    <p>Brazil&#39;s data protection authority ordered Discord to kill Go Live in the country because encryption prevents moderation. I break down the Naviraí case, the Felca Law, the clash with the LGPD, the new VPN sentence enhancer, and the dangerous precedent it all sets.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a><a class="aor-tag-link" href="/en/tags/politics/">#politics</a></span>
</article>
<article class="aor-index-row" title="Honey spent years skimming creators&#39; commissions with a defeat device written in plain JSON. I walk through the ssd.json line by line, the PayPal-era rewrite, and the class action PayPal failed to kill.">
  <time datetime="2026-08-12">Aug 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/12/digital-david-and-goliath-understanding-megalag-vs-honey-paypal/">Digital David and Goliath: Understanding MegaLag vs Honey/PayPal</a></h3>
    <p>Honey spent years skimming creators&#39; commissions with a defeat device written in plain JSON. I walk through the ssd.json line by line, the PayPal-era rewrite, and the class action PayPal failed to kill.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/tech-market/">#tech-market</a></span>
</article>
<article class="aor-index-row" title="Panther Lake already ties the Apple M5 in multi-core and delivers MacBook-class battery life in an x86 laptop. My thesis: the ISA hasn&#39;t defined efficiency since the 90s, and Intel&#39;s crisis was managerial, not architectural.">
  <time datetime="2026-08-11">Aug 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/11/intels-comeback-arm64-vs-x86-64-is-not-what-you-think/">Intel&#39;s Comeback: ARM64 vs X86-64 Is Not What You Think</a></h3>
    <p>Panther Lake already ties the Apple M5 in multi-core and delivers MacBook-class battery life in an x86 laptop. My thesis: the ISA hasn&#39;t defined efficiency since the 90s, and Intel&#39;s crisis was managerial, not architectural.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/reviews/">#reviews</a></span>
</article>
<article class="aor-index-row" title="A computer science exercise: how to build a digital election with end-to-end verifiability using commitments, Merkle trees, and zero-knowledge proofs, and why even that &#39;perfect&#39; system still would not be viable in practice.">
  <time datetime="2026-08-07">Aug 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/07/why-a-perfect-digital-election-still-wouldnt-be-viable/">Why a Perfect Digital Election Still Wouldn&#39;t Be Viable?</a></h3>
    <p>A computer science exercise: how to build a digital election with end-to-end verifiability using commitments, Merkle trees, and zero-knowledge proofs, and why even that &#39;perfect&#39; system still would not be viable in practice.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/politics/">#politics</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="How an attacker enumerates the ColdCard&#39;s reduced key space, finds vulnerable wallets on the public blockchain, and moves the funds. Real data from the ongoing theft and step-by-step didactic code.">
  <time datetime="2026-08-01">Aug 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/08/01/exploiting-coinkites-rng-egregious-problem/">Exploiting Coinkite&#39;s RNG Egregious Problem</a></h3>
    <p>How an attacker enumerates the ColdCard&#39;s reduced key space, finds vulnerable wallets on the public blockchain, and moves the funds. Real data from the ongoing theft and step-by-step didactic code.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/bitcoin-and-cryptocurrency/">#bitcoin-and-cryptocurrency</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-07">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-07">July 2026</h2>
    <span>17 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="An entropy flaw left seeds generated by ColdCard firmware far below the promised security level, with estimated losses above 1,000 BTC. Understand the bug and migrate without repeating the mistake.">
  <time datetime="2026-07-31">Jul 31</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/31/urgent-if-you-keep-bitcoin-on-a-coldcard-move-everything/">URGENT - If You Keep Bitcoin on a ColdCard: MOVE EVERYTHING</a></h3>
    <p>An entropy flaw left seeds generated by ColdCard firmware far below the promised security level, with estimated losses above 1,000 BTC. Understand the bug and migrate without repeating the mistake.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/bitcoin-and-cryptocurrency/">#bitcoin-and-cryptocurrency</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="I used Calibre, DeDRM 10.0.28, KFX Input, and the Microsoft Store Kindle app in an Omarchy VM to archive 106 books and validate an EPUB conversion workflow I control.">
  <time datetime="2026-07-30">Jul 30</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/30/removing-drm-from-kindle-ebooks-in-2026/">Removing DRM from Kindle Ebooks in 2026</a></h3>
    <p>I used Calibre, DeDRM 10.0.28, KFX Input, and the Microsoft Store Kindle app in an Omarchy VM to archive 106 books and validate an EPUB conversion workflow I control.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="I reran the LLM Coding Benchmark with a harder test, three phases, native harnesses, and new tiers. Fable led, Terra tied Sol as the best GPT, and 24 models proved suitable for programming.">
  <time datetime="2026-07-30">Jul 30</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/30/new-llm-benchmark-i-reran-every-test/">New LLM Benchmark: I Reran Every Test!</a></h3>
    <p>I reran the LLM Coding Benchmark with a harder test, three phases, native harnesses, and new tiers. Fable led, Terra tied Sol as the best GPT, and 24 models proved suitable for programming.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Issue #88 proved the Docker socket inside ai-jail gave any agent root on the host. In v1.16.0 the passthrough went opt-in. The flaw, a hands-on demo, best practices, and why Podman was born from this criticism.">
  <time datetime="2026-07-25">Jul 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/25/ai-jail-security-update-docker-opt-in/">AI-Jail: Security Update, Docker Goes Opt-In</a></h3>
    <p>Issue #88 proved the Docker socket inside ai-jail gave any agent root on the host. In v1.16.0 the passthrough went opt-in. The flaw, a hands-on demo, best practices, and why Podman was born from this criticism.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="Opus 5 scored 95/100 on the Rails benchmark, tying Opus 4.8 and edging Fable 5 by one point. Its API rate is half Fable’s, but this narrow test does not define the best LLM.">
  <time datetime="2026-07-25">Jul 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/25/llm-benchmark-is-opus-5-any-good/">LLM Benchmark: Is Opus 5 Any Good?</a></h3>
    <p>Opus 5 scored 95/100 on the Rails benchmark, tying Opus 4.8 and edging Fable 5 by one point. Its API rate is half Fable’s, but this narrow test does not define the best LLM.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="ai-memory run keeps the same programming session while switching among Claude Code, Codex, and other harnesses, with searchable workstreams and integration with ai-jail and ai-usagebar.">
  <time datetime="2026-07-20">Jul 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/20/whats-new-ai-memory-switch-agents-without-losing-session/">What&#39;s New in My AI-MEMORY: Switch AI Agents Without Losing the Session</a></h3>
    <p>ai-memory run keeps the same programming session while switching among Claude Code, Codex, and other harnesses, with searchable workstreams and integration with ai-jail and ai-usagebar.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/ai-usagebar/">#ai-usagebar</a></span>
</article>
<article class="aor-index-row" title="Why the top entry in an LLM ranking is not necessarily the best model, why 90+ is a cluster, and how to use benchmarks without outsourcing your technical judgment.">
  <time datetime="2026-07-19">Jul 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/19/llm-benchmark-should-i-use-the-highest-scoring-model/">LLM Benchmark: Should I Use the Highest-Scoring Model?</a></h3>
    <p>Why the top entry in an LLM ranking is not necessarily the best model, why 90+ is a cluster, and how to use benchmarks without outsourcing your technical judgment.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I had Kimi K3 build a chat in Rails 8 on its own: it scored 89/A, beat Opus 4.6, and was a cheaper alternative to Opus 4.8. It still lagged behind in architecture, hardening, and tests.">
  <time datetime="2026-07-17">Jul 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/17/llm-benchmarks-kimi-k3/">LLM Benchmark: Has Kimi K3 Reached Claude Opus Level?</a></h3>
    <p>I had Kimi K3 build a chat in Rails 8 on its own: it scored 89/A, beat Opus 4.6, and was a cheaper alternative to Opus 4.8. It still lagged behind in architecture, hardening, and tests.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Microsoft announced Majorana 2 with 20-second qubits and physicists answering that nothing was resolved. I take the chance to properly explain Shor&#39;s algorithm, why factoring becomes period finding, and what quantum computers are actually good at.">
  <time datetime="2026-07-12">Jul 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/12/quantum-news-majorana-2-and-understanding-shor/">Quantum News: Majorana 2 and Understanding Shor</a></h3>
    <p>Microsoft announced Majorana 2 with 20-second qubits and physicists answering that nothing was resolved. I take the chance to properly explain Shor&#39;s algorithm, why factoring becomes period finding, and what quantum computers are actually good at.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/quantum-computing/">#quantum-computing</a><a class="aor-tag-link" href="/en/tags/science/">#science</a></span>
</article>
<article class="aor-index-row" title="A roundup of my small open source projects: a desk clock with widgets, manga readers, decent email, typing practice, YouTube karaoke, ComfyUI in Docker and more. All born from real little problems in my day-to-day.">
  <time datetime="2026-07-12">Jul 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/12/using-ai-to-solve-my-little-day-to-day-problems/">Using AI to Solve My Little Day-to-Day Problems</a></h3>
    <p>A roundup of my small open source projects: a desk clock with widgets, manga readers, decent email, typing practice, YouTube karaoke, ComfyUI in Docker and more. All born from real little problems in my day-to-day.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="LLMs deleting files from famous people made headlines this week. In five months of heavy use, in YOLO mode, it never happened to me. But I don&#39;t trust them either: BTRFS snapshots, restic backups, sandboxing and discipline.">
  <time datetime="2026-07-11">Jul 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/11/how-to-protect-yourself-from-agents-deleting-your-stuff/">How Do I Protect Myself From My Agents Deleting My Stuff?</a></h3>
    <p>LLMs deleting files from famous people made headlines this week. In five months of heavy use, in YOLO mode, it never happened to me. But I don&#39;t trust them either: BTRFS snapshots, restic backups, sandboxing and discipline.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a></span>
</article>
<article class="aor-index-row" title="I used Claude Fable 5 and GPT 5.6 Sol as judges to compare Rust and Zig in Bun’s rewrite. Rust helps reduce ownership bugs and maintenance costs, but the agent-based method mattered just as much as the language.">
  <time datetime="2026-07-09">Jul 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/09/the-bun-in-rust-response-andrew-kelly-should-have-written/">The Bun in Rust Response Andrew Kelly Should Have Written</a></h3>
    <p>I used Claude Fable 5 and GPT 5.6 Sol as judges to compare Rust and Zig in Bun’s rewrite. Rust helps reduce ownership bugs and maintenance costs, but the agent-based method mattered just as much as the language.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/zig/">#zig</a></span>
</article>
<article class="aor-index-row" title="Grok 4.5 entered Tier A with 87, and GPT 5.6 Sol scored 92. Sol beat GPT 5.5 by 92 to 81 in the blind A/B test, but re-auditing brought it down to 85. With cache-read fixed, Opus 4.8 remains the best API balance.">
  <time datetime="2026-07-09">Jul 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/09/llm-benchmark-grok-4-5-gpt-5-6-sol/">LLM Benchmarks: Grok 4.5 and GPT 5.6 Sol</a></h3>
    <p>Grok 4.5 entered Tier A with 87, and GPT 5.6 Sol scored 92. Sol beat GPT 5.5 by 92 to 81 in the blind A/B test, but re-auditing brought it down to 85. With cache-read fixed, Opus 4.8 remains the best API balance.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="A static analysis with Fable 5 compares TikTok’s opaque fingerprint, Clash of Kings’ persistent UUID, and gov.br’s privacy precautions, with caveats about the method.">
  <time datetime="2026-07-08">Jul 08</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/08/fable-5-analyze-tiktok-clash-of-kings-govbr-fingerprint/">I Had Fable 5 Analyze the Code of TikTok, Clash of Kings and Gov.br - Understanding Fingerprinting</a></h3>
    <p>A static analysis with Fable 5 compares TikTok’s opaque fingerprint, Clash of Kings’ persistent UUID, and gov.br’s privacy precautions, with caveats about the method.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="I built Frank GO as a Sabaki fork with KataGo, bringing together more than 4,700 tsumego, historical games, and 15 of Hikaru’s Go games. Overlays make territory and scoring visible to beginners.">
  <time datetime="2026-07-06">Jul 06</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/06/frank-go-playing-go-with-ai/">Frank GO: Playing Go with AI</a></h3>
    <p>I built Frank GO as a Sabaki fork with KataGo, bringing together more than 4,700 tsumego, historical games, and 15 of Hikaru’s Go games. Overlays make territory and scoring visible to beginners.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a></span>
</article>
<article class="aor-index-row" title="In the coding benchmark, Sonnet 5 scored 58/100 after calling a nonexistent API, while Gemini 3.5 Flash scored 93/100. Sakana Fugu Ultra landed at 79/100, close to Tier A.">
  <time datetime="2026-07-01">Jul 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/01/llm-benchmark-sonnet-5-fails-gemini-flash-surprises-sakana-fugu-almost-tier-a/">LLM Benchmark: Sonnet 5 Fails, Gemini Flash Surprises, Sakana Fugu Almost Reaches Tier A</a></h3>
    <p>In the coding benchmark, Sonnet 5 scored 58/100 after calling a nonexistent API, while Gemini 3.5 Flash scored 93/100. Sakana Fugu Ultra landed at 79/100, close to Tier A.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="I argue for treating politics as an environmental risk you manage, like rain and exchange rates, instead of cheering for it like a soccer team. The strategy: grow your income in hard currency, understand taxes, and organize your assets within the law.">
  <time datetime="2026-07-01">Jul 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/07/01/rant-do-not-put-hope-in-politics-how-to-become-immune/">Off-Topic: Do Not Put Hope in Politics - How to Become Immune</a></h3>
    <p>I argue for treating politics as an environmental risk you manage, like rain and exchange rates, instead of cheering for it like a soccer team. The strategy: grow your income in hard currency, understand taxes, and organize your assets within the law.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/politics/">#politics</a><a class="aor-tag-link" href="/en/tags/personal/">#personal</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-06">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-06">June 2026</h2>
    <span>10 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="The deliberately speculative thesis is that LLMs amplify processes where people outsource decisions. The proposed alternative is daily cycles of decision, implementation, testing, and review close to the outcome.">
  <time datetime="2026-06-24">Jun 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/24/why-llms-will-fail-at-your-company/">Why LLMs Will Fail at Your Company</a></h3>
    <p>The deliberately speculative thesis is that LLMs amplify processes where people outsource decisions. The proposed alternative is daily cycles of decision, implementation, testing, and review close to the outcome.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="ai-memory turns agent sessions into a searchable Markdown wiki with hooks, MCP, and handoffs between tools. A Hermes-inspired loop promotes memories with validation, evidence, and optional review.">
  <time datetime="2026-06-16">Jun 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/16/ai-memory-long-term-memory-karpathy-wiki-self-improvement-hermes-projects/">ai-memory: long-term memory (Karpathy Wiki) and self-improvement (Hermes) for your projects</a></h3>
    <p>ai-memory turns agent sessions into a searchable Markdown wiki with hooks, MCP, and handoffs between tools. A Hermes-inspired loop promotes memories with validation, evidence, and optional review.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="Public evidence indicates that Rio 3.5’s initial checkpoint was a blend of Nex-N2-Pro and Qwen, without credit to Nex. The case points to an attribution failure, not legal plagiarism.">
  <time datetime="2026-06-15">Jun 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/15/rio-3-5-llm-controversy-plagiarism/">The Rio 3.5 LLM Controversy. Plagiarism?</a></h3>
    <p>Public evidence indicates that Rio 3.5’s initial checkpoint was a blend of Nex-N2-Pro and Qwen, without credit to Nex. The case points to an attribution failure, not legal plagiarism.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/law-and-regulation/">#law-and-regulation</a></span>
</article>
<article class="aor-index-row" title="In 24 days, contributors took ai-memory from a personal MVP to a cross-platform, multi-user system. The architecture emerged from use and was only consolidated afterward.">
  <time datetime="2026-06-14">Jun 14</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/14/ai-memory-emergent-architecture-malleable-software/">ai-memory: Emergent Architecture and Malleable Software</a></h3>
    <p>In 24 days, contributors took ai-memory from a personal MVP to a cross-platform, multi-user system. The architecture emerged from use and was only consolidated afterward.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/software-architecture/">#software-architecture</a><a class="aor-tag-link" href="/en/tags/agile/">#agile</a></span>
</article>
<article class="aor-index-row" title="In the benchmark, GLM 5.2 scored 87 and Kimi K2.7 Code scored 86. The open MiniMax M3 doesn’t fit in 128 GB, while serious programming still calls for Opus 4.8 or GPT 5.5.">
  <time datetime="2026-06-14">Jun 14</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/14/llm-benchmark-kimi-2-7-code-glm-5-2-minimax-m3-local/">LLM Benchmark: Kimi v2.7 Code, GLM 5.2, MiniMax M3 Local</a></h3>
    <p>In the benchmark, GLM 5.2 scored 87 and Kimi K2.7 Code scored 86. The open MiniMax M3 doesn’t fit in 128 GB, while serious programming still calls for Opus 4.8 or GPT 5.5.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a></span>
</article>
<article class="aor-index-row" title="I tested GitHub’s API block in Brazil: changing DNS didn’t fix it on my connection, but a SOCKS5h wrapper with Tor made gh and ghpending work. It’s a workaround for an opaque block.">
  <time datetime="2026-06-11">Jun 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/11/bypassing-github-api-block-brazil/">Bypassing the GitHub API Block in Brazil</a></h3>
    <p>I tested GitHub’s API block in Brazil: changing DNS didn’t fix it on my connection, but a SOCKS5h wrapper with Tor made gh and ghpending work. It’s a workaround for an opaque block.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ghpending/">#ghpending</a><a class="aor-tag-link" href="/en/tags/networking/">#networking</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="Fable 5 scored 94/100, practically tied with Opus 4.8, but costs ten times more and redirects sensitive tasks. Since Mythos isn’t auditable, I’m sticking with 4.8.">
  <time datetime="2026-06-11">Jun 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/11/llm-benchmark-fable-5-anthropic-soap-opera/">LLM Benchmark: Fable 5 and the Anthropic Soap Opera</a></h3>
    <p>Fable 5 scored 94/100, practically tied with Opus 4.8, but costs ten times more and redirects sensitive tasks. Since Mythos isn’t auditable, I’m sticking with 4.8.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I built ratatui-bubbletea to give Ratatui Bubble Tea-inspired themes and components using Rust and LLMs. The toolkit already powers real TUIs like ai-usagebar without replacing the base library.">
  <time datetime="2026-06-08">Jun 08</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/08/playing-with-tuis-llms-ratatui-bubbletea/">Playing with TUIs and LLMs - Ratatui+Bubbletea</a></h3>
    <p>I built ratatui-bubbletea to give Ratatui Bubble Tea-inspired themes and components using Rust and LLMs. The toolkit already powers real TUIs like ai-usagebar without replacing the base library.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-usagebar/">#ai-usagebar</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a></span>
</article>
<article class="aor-index-row" title="AI in open source contributions is here to stay, even with AI slop, regressions, and false bugs. The practical answer is to automate triage and auditing without taking the final decision away from humans.">
  <time datetime="2026-06-05">Jun 05</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/05/ai-controversy-open-source-project-contributions-my-take/">AI Controversy in Open Source Project Contributions - My Take</a></h3>
    <p>AI in open source contributions is here to stay, even with AI slop, regressions, and false bugs. The practical answer is to automate triage and auditing without taking the final decision away from humans.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="In the Rails 8 benchmark, Opus 4.8 keeps the lead at 95/100, while Grok 4.3 and MiniMax M3 finally become usable but remain in Tier B, behind GPT and Opus.">
  <time datetime="2026-06-01">Jun 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/06/01/llm-benchmarks-grok-4-3-minimax-m3-opus-4-8/">LLM Benchmarks - An Update on Grok 4.3, MiniMax v3, and Opus 4.8</a></h3>
    <p>In the Rails 8 benchmark, Opus 4.8 keeps the lead at 95/100, while Grok 4.3 and MiniMax M3 finally become usable but remain in Tier B, behind GPT and Opus.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-05">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-05">May 2026</h2>
    <span>12 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="Open source projects built with LLMs are only ready with simple installation, reliable tests and CI, and documentation focused on the problem. Standardizing releases and deployments makes automation predictable.">
  <time datetime="2026-05-30">May 30</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/30/open-source-best-practices-llm-the-minimum/">Open Source Best Practices with LLMs - The Bare Minimum</a></h3>
    <p>Open source projects built with LLMs are only ready with simple installation, reliable tests and CI, and documentation focused on the problem. Standardizing releases and deployments makes automation predictable.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a></span>
</article>
<article class="aor-index-row" title="Frank Manga+ brings the MANGA Plus catalog to the desktop, while Prettify improves reading on websites and Kindle, and Frank Yomik adds furigana or translation to Japanese and Korean pages.">
  <time datetime="2026-05-30">May 30</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/30/manga-plus-shueisha-on-the-desktop-frank-manga-plus/">Complete Manga Solution: Frank Manga+, Frank Yomik, and the Prettify-Manga Extension</a></h3>
    <p>Frank Manga+ brings the MANGA Plus catalog to the desktop, while Prettify improves reading on websites and Kindle, and Frank Yomik adds furigana or translation to Japanese and Korean pages.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank-yomik/">#frank-yomik</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="I replaced manual Thunderbird backups with mbsync in pull mode, Maildir, and a systemd timer. Restic replicates the archive to NAS and off-site storage, keeping emails local, open, and accessible to multiple clients.">
  <time datetime="2026-05-28">May 28</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/28/backing-up-gmail-to-maildir-on-linux/">Backing Up Gmail to Maildir on Linux</a></h3>
    <p>I replaced manual Thunderbird backups with mbsync in pull mode, Maildir, and a systemd timer. Restic replicates the archive to NAS and off-site storage, keeping emails local, open, and accessible to multiple clients.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a></span>
</article>
<article class="aor-index-row" title="Oh-My-Pi is more flexible for projects with varied files and artifacts, while OpenCode is more polished for ordinary code. The test showed that no harness audits everything, and Codex remains behind.">
  <time datetime="2026-05-25">May 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/25/first-impressions-using-oh-my-pi-and-opencode/">First Impressions Using Oh-My-Pi and OpenCode</a></h3>
    <p>Oh-My-Pi is more flexible for projects with varied files and artifacts, while OpenCode is more polished for ordinary code. The test showed that no harness audits everything, and Codex remains behind.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/reviews/">#reviews</a></span>
</article>
<article class="aor-index-row" title="After more than 600 hours with coding agents, Akita brings together tools like ai-jail, ai-memory, ai-usagebar, and ghpending, and argues for testing, backups, refactoring, and disciplined engineering.">
  <time datetime="2026-05-24">May 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/24/akita-ai-tips-toolkit-ai-jail-ai-memory-ai-usagebar/">Akita&#39;s AI Tips and Toolkit: ai-jail, ai-memory, ai-usagebar</a></h3>
    <p>After more than 600 hours with coding agents, Akita brings together tools like ai-jail, ai-memory, ai-usagebar, and ghpending, and argues for testing, backups, refactoring, and disciplined engineering.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/ai-usagebar/">#ai-usagebar</a><a class="aor-tag-link" href="/en/tags/ghpending/">#ghpending</a></span>
</article>
<article class="aor-index-row" title="ai-usagebar, a Rust port of claudebar, brings Claude, Codex, Z.AI, and OpenRouter into a Waybar widget or standalone TUI that works in any terminal, including over SSH.">
  <time datetime="2026-05-24">May 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/24/i-built-a-waybar-widget-for-omarchy-to-monitor-llm-usage-ai-usagebar/">I Built a Waybar Widget for Omarchy to Monitor LLM Plan Usage: ai-usagebar</a></h3>
    <p>ai-usagebar, a Rust port of claudebar, brings Claude, Codex, Z.AI, and OpenRouter into a Waybar widget or standalone TUI that works in any terminal, including over SSH.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-usagebar/">#ai-usagebar</a><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="Akita built ghpending to query issues and PRs across multiple repositories in a Rust digest, fetching everything in parallel and raising GitHub’s limit from 60 to 5,000 requests per hour with a token.">
  <time datetime="2026-05-23">May 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/23/i-built-a-cli-to-check-my-github-pending-stuff-ghpending/">I Built a CLI to Check My GitHub Pending Stuff: ghpending</a></h3>
    <p>Akita built ghpending to query issues and PRs across multiple repositories in a Rust digest, fetching everything in parallel and raising GitHub’s limit from 60 to 5,000 requests per hour with a token.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ghpending/">#ghpending</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/version-control/">#version-control</a></span>
</article>
<article class="aor-index-row" title="After finding reindexing, data loss, and broken hooks in agentmemory, Akita built ai-memory in Rust with Markdown, SQLite/FTS5, automatic capture, and agent handoff. It’s still beta.">
  <time datetime="2026-05-23">May 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/23/i-built-memory-system-for-coding-agents-ai-memory/">I Built a Memory System for Coding Agents: ai-memory</a></h3>
    <p>After finding reindexing, data loss, and broken hooks in agentmemory, Akita built ai-memory in Rust with Markdown, SQLite/FTS5, automatic capture, and agent handoff. It’s still beta.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a></span>
</article>
<article class="aor-index-row" title="Akita compares compaction in Claude Code, Codex, and opencode, explains Karpathy’s LLM Wiki, then tests agentmemory before dropping it over structural bugs and pointing to ai-memory.">
  <time datetime="2026-05-18">May 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/18/ai-agent-memory-karpathy-llm-wiki-agentmemory/">AI Agent Memory: Karpathy LLM Wiki and agentmemory in Practice</a></h3>
    <p>Akita compares compaction in Claude Code, Codex, and opencode, explains Karpathy’s LLM Wiki, then tests agentmemory before dropping it over structural bugs and pointing to ai-memory.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-memory/">#ai-memory</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="After more than 500 hours across 24 repositories, Akita ranks his experiments and concludes Codex and Claude Code support daily coding, but without review and XP, productivity turns into slop.">
  <time datetime="2026-05-14">May 14</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/14/wrapping-up-my-ai-marathon-success-or-failure/">Wrapping Up My AI Marathon: Success or Failure?</a></h3>
    <p>After more than 500 hours across 24 repositories, Akita ranks his experiments and concludes Codex and Claude Code support daily coding, but without review and XP, productivity turns into slop.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="I swapped opencode’s harness for Claude Code’s loop through DeepClaude, and DeepSeek V4 Pro rose from 69/B to 89/A in 18 minutes and $3.14. The controller’s multi-turn bug remains.">
  <time datetime="2026-05-04">May 04</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/04/llm-benchmarks-deepseek-unlocked-deepclaude/">LLM Benchmarks: DeepSeek Unlocked! Use DeepClaude</a></h3>
    <p>I swapped opencode’s harness for Claude Code’s loop through DeepClaude, and DeepSeek V4 Pro rose from 69/B to 89/A in 18 minutes and $3.14. The controller’s multi-turn bug remains.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I built NW-Omarchy as an X11 session alongside Omarchy, using XLibre, bspwm, and equivalents to preserve themes and 70-plus shortcuts. HDR and fractional scaling stay in Hyprland.">
  <time datetime="2026-05-01">May 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/05/01/nw-omarchy-xlibre-inaugural/">NW-Omarchy: Bringing Omarchy to X11 with XLibre</a></h3>
    <p>I built NW-Omarchy as an X11 session alongside Omarchy, using XLibre, bspwm, and equivalents to preserve themes and 70-plus shortcuts. HDR and fractional scaling stay in Hyprland.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-04">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-04">April 2026</h2>
    <span>18 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="Three rounds show multi-agent doesn’t beat solo Opus 4.7 in opencode, which scored 97/100 in 18 minutes for about $4. GPT 5.4 xHigh with a medium executor saves money but loses 3 points.">
  <time datetime="2026-04-25">Apr 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/25/llm-benchmarks-vale-a-pena-misturar-2-modelos/">LLM Benchmarks: Is It Worth ($$) Mixing 2 Models? (Planner + Executor)</a></h3>
    <p>Three rounds show multi-agent doesn’t beat solo Opus 4.7 in opencode, which scored 97/100 in 18 minutes for about $4. GPT 5.4 xHigh with a medium executor saves money but loses 3 points.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I reaudited 24 LLMs on the same Rails app with RubyLLM: Opus 4.7 and GPT 5.4 tie at 97, GPT 5.5 reaches 96, Kimi and Gemini become Tier A, and DeepSeek V4 Pro reaches Tier A only through DeepClaude.">
  <time datetime="2026-04-24">Apr 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/24/llm-benchmarks-parte-3-deepseek-kimi-mimo/">LLM Coding Benchmark (May 2026): DeepSeek v4, Kimi v2.6, Grok 4.3, GPT 5.5</a></h3>
    <p>I reaudited 24 LLMs on the same Rails app with RubyLLM: Opus 4.7 and GPT 5.4 tie at 97, GPT 5.5 reaches 96, Kimi and Gemini become Tier A, and DeepSeek V4 Pro reaches Tier A only through DeepClaude.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="After 31 phases and 44 commits, I found DriveClub’s nighttime blackout in shadPS4 came from unsynchronized GPU→CPU feedback. `readbacks_mode: 2` fixed the bug, but the investigation taught me the path.">
  <time datetime="2026-04-23">Apr 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/23/driveclub-shadps4-e-ia-como-aprender/">How DriveClub and shadPS4 Almost Defeated AI and Me: How to Learn</a></h3>
    <p>After 31 phases and 44 commits, I found DriveClub’s nighttime blackout in shadPS4 came from unsynchronized GPU→CPU feedback. `readbacks_mode: 2` fixed the bug, but the investigation taught me the path.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/learning/">#learning</a></span>
</article>
<article class="aor-index-row" title="Clean Code carries different weight when an agent is the primary reader: small code, greppable names, provenance context, headless tests, and explicit rules reduce navigation, cost, and errors.">
  <time datetime="2026-04-20">Apr 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/20/clean-code-for-ai-agents/">Clean Code for AI Agents</a></h3>
    <p>Clean Code carries different weight when an agent is the primary reader: small code, greppable names, provenance context, headless tests, and explicit rules reduce navigation, cost, and errors.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="I consolidated a collection of classic racing games on Linux in Distrobox. Driveclub runs at 30 FPS with a shadPS4 fork, and FM4 works in Xenia after extensive tweaking.">
  <time datetime="2026-04-19">Apr 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/19/my-favorite-retro-racing-games-on-distrobox/">My Favorite Retro Racing Games Running on My Distrobox</a></h3>
    <p>I consolidated a collection of classic racing games on Linux in Distrobox. Driveclub runs at 30 FPS with a shadPS4 fork, and FM4 works in Xenia after extensive tweaking.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="I tested seven combinations in Claude Code, opencode, and Codex, but no sub-agent was called. Variance across runs and harnesses keeps solo Opus as the default for greenfield projects.">
  <time datetime="2026-04-18">Apr 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/18/llm-benchmarks-part-2-multi-model/">LLM Benchmarks Part 2: Is It Worth Combining Multiple Models in the Same Project? Claude + GLM??</a></h3>
    <p>I tested seven combinations in Claude Code, opencode, and Codex, but no sub-agent was called. Variance across runs and harnesses keeps solo Opus as the default for greenfield projects.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I installed Omarchy on a ThinkPad T14 Gen 6 and turned the laptop into a Linux companion for SSH, Claude Code, and NAS. The screen feels dated, but ports, durability, and support make up for it.">
  <time datetime="2026-04-18">Apr 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/18/omarchy-on-thinkpad-t14-gen-6/">Omarchy on the Thinkpad T14 Gen 6: Mini-Review and Full Setup</a></h3>
    <p>I installed Omarchy on a ThinkPad T14 Gen 6 and turned the laptop into a Linux companion for SSH, Claude Code, and NAS. The screen feels dated, but ports, durability, and support make up for it.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/reviews/">#reviews</a></span>
</article>
<article class="aor-index-row" title="Every week somebody tells me &#39;I canceled my Claude plan, it just doesn&#39;t perform as well as GPT for me.&#39; I&#39;ve got 500+ hours in Claude Code and Codex, 400k lines generated, and both deliver. The difference isn&#39;t the model. It&#39;s how people are talking to it.">
  <time datetime="2026-04-15">Apr 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/15/how-to-talk-to-claude-code-effectively/">Why LLMs Aren&#39;t Giving You the Result You Expect | Why I Prefer Claude Code Today</a></h3>
    <p>Every week somebody tells me &#39;I canceled my Claude plan, it just doesn&#39;t perform as well as GPT for me.&#39; I&#39;ve got 500+ hours in Claude Code and Codex, 400k lines generated, and both deliver. The difference isn&#39;t the model. It&#39;s how people are talking to it.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/communication/">#communication</a></span>
</article>
<article class="aor-index-row" title="ByteDance opened Seedance 2.0 to the public today after months of restricted access. I tested audio-driven lip sync with my anime avatar, and a Blender render fed in as a video reference. There&#39;s real work you can do here, but it&#39;s nowhere near professional production yet. Also: deepfakes just stopped being hypothetical.">
  <time datetime="2026-04-15">Apr 15</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/15/seedance-2-0-public-launch-first-impressions/">Seedance 2.0 Is Finally Out: First Impressions</a></h3>
    <p>ByteDance opened Seedance 2.0 to the public today after months of restricted access. I tested audio-driven lip sync with my anime avatar, and a Blender render fed in as a video reference. There&#39;s real work you can do here, but it&#39;s nowhere near professional production yet. Also: deepfakes just stopped being hypothetical.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/reviews/">#reviews</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="I built an Arch Distrobox for 12 emulation platforms and Steam, organized into 17 Ansible roles with Claude Code’s help. The automation makes setup reproducible and keeps decisions visible.">
  <time datetime="2026-04-11">Apr 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/11/emulation-distrobox-with-claude-code/">An Emulation Distrobox with Claude Code</a></h3>
    <p>I built an Arch Distrobox for 12 emulation platforms and Steam, organized into 17 Ansible roles with Claude Code’s help. The automation makes setup reproducible and keeps decisions visible.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a></span>
</article>
<article class="aor-index-row" title="In the era of coding agents, typing everything by hand in VS Code is becoming the modern equivalent of a punch card. Foundations did not become legacy.">
  <time datetime="2026-04-11">Apr 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/11/vs-code-is-the-new-punch-card/">VS Code Is the New Punch Card</a></h3>
    <p>In the era of coding agents, typing everything by hand in VS Code is becoming the modern equivalent of a punch card. Foundations did not become legacy.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/programming/">#programming</a></span>
</article>
<article class="aor-index-row" title="When Qwen3 TTS dropped, half the internet called it an &#39;ElevenLabs killer&#39;. I spent weeks trying to run Qwen3 in production on my podcast. Yesterday I finally switched to ElevenLabs v3. Less than a day later, I can tell you: open source is still miles behind.">
  <time datetime="2026-04-09">Apr 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/09/how-elevenlabs-was-not-killed-by-qwen3-tts/">How ElevenLabs Was Not Killed by Qwen3 TTS</a></h3>
    <p>When Qwen3 TTS dropped, half the internet called it an &#39;ElevenLabs killer&#39;. I spent weeks trying to run Qwen3 in production on my podcast. Yesterday I finally switched to ElevenLabs v3. Less than a day later, I can tell you: open source is still miles behind.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/reviews/">#reviews</a></span>
</article>
<article class="aor-index-row" title="Four days ago I hit 20 years of blogging. When I sat down to write the anniversary post, I ended up doing something I never had the bandwidth for: translating the whole blog to English. With Claude Code, over a weekend.">
  <time datetime="2026-04-09">Apr 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/09/20-years-of-blogging-ai-finally-translated-everything/">20 Years of Blogging: Translating Everything to English</a></h3>
    <p>Four days ago I hit 20 years of blogging. When I sat down to write the anniversary post, I ended up doing something I never had the bandwidth for: translating the whole blog to English. With Claude Code, over a weekend.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/blogging/">#blogging</a><a class="aor-tag-link" href="/en/tags/personal/">#personal</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-index-row" title="Frontier models went from 200k to 1M tokens of context. Does it still make sense to wire up a whole vector DB stack to do RAG, when you can just grep and dump the entire document into the window?">
  <time datetime="2026-04-06">Apr 06</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/06/rag-is-dead-long-context/">Is RAG Dead? Long Context, Grep, and the End of the Mandatory Vector DB</a></h3>
    <p>Frontier models went from 200k to 1M tokens of context. Does it still make sense to wire up a whole vector DB stack to do RAG, when you can just grep and dump the entire document into the window?</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/software-architecture/">#software-architecture</a><a class="aor-tag-link" href="/en/tags/databases/">#databases</a></span>
</article>
<article class="aor-index-row" title="This historical benchmark compared 33 LLMs on a Rails app: Opus, Sonnet, and GLM 5 worked, while Qwen 3.6 35B came close on an RTX 5090 after a fix. The rankings were later revised.">
  <time datetime="2026-04-05">Apr 05</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/05/testing-llms-open-source-and-commercial-can-anyone-beat-claude-opus/">Testing Open Source and Commercial LLMs - Can Anyone Beat Claude Opus?</a></h3>
    <p>This historical benchmark compared 33 LLMs on a Rails app: Opus, Sonnet, and GLM 5 worked, while Qwen 3.6 35B came close on an RTX 5090 after a fix. The rankings were later revised.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a></span>
</article>
<article class="aor-index-row" title="I built a Flutter Android app that overlays live scores on YouTube karaoke videos, using audio filtering and YIN in four modes. It’s fun, but scoring is still experimental.">
  <time datetime="2026-04-05">Apr 05</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/05/turning-youtube-into-a-karaoke-app-frank-karaoke/">Turning YouTube into a Karaoke App | Frank Karaoke</a></h3>
    <p>I built a Flutter Android app that overlays live scores on YouTube karaoke videos, using audio filtering and YIN in four modes. It’s fun, but scoring is still experimental.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/audio-and-video/">#audio-and-video</a></span>
</article>
<article class="aor-index-row" title="I built a home Bitcoin stack with Coldcard, Sparrow, Fulcrum, and bitcoind: offline keys, private queries, and my own broadcast. It takes work, but gives me more control over custody and operations.">
  <time datetime="2026-04-01">Apr 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/01/bitcoin-on-the-home-server-sovereignty-with-coldcard-sparrow-fulcrum/">Bitcoin on the Home Server: Sovereignty and Privacy with Coldcard, Sparrow and Fulcrum</a></h3>
    <p>I built a home Bitcoin stack with Coldcard, Sparrow, Fulcrum, and bitcoind: offline keys, private queries, and my own broadcast. It takes work, but gives me more control over custody and operations.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/bitcoin-and-cryptocurrency/">#bitcoin-and-cryptocurrency</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="I replaced years of unstable stands with a Formula FX1 cockpit featuring Fanatec direct drive, PS5, RTX 4090, and a 4K OLED. It doesn’t wobble and is ready in 30 seconds for my single-player use.">
  <time datetime="2026-04-01">Apr 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/04/01/my-sim-racing-cockpit-formula-fx1/">My Sim Racing Cockpit - Formula FX1</a></h3>
    <p>I replaced years of unstable stands with a Formula FX1 cockpit featuring Fanatec direct drive, PS5, RTX 4090, and a 4K OLED. It doesn’t wobble and is ready in 30 seconds for my single-player use.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-03">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-03">March 2026</h2>
    <span>13 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="I analyzed Claude Code’s leaked source map and found hidden features, layered memory, multi-agents, and DRM based on xxHash64. The code also exposed a product that’s difficult to maintain.">
  <time datetime="2026-03-31">Mar 31</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/31/claude-code-source-code-leaked-what-we-found-inside/">Claude Code&#39;s Source Code Leaked. Here&#39;s What We Found Inside.</a></h3>
    <p>I analyzed Claude Code’s leaked source map and found hidden features, layered memory, multi-agents, and DRM based on xxHash64. The code also exposed a product that’s difficult to maintain.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="I migrated 49 containers from Ubuntu to openSUSE MicroOS with Claude Code’s help, reorganizing Docker, NFS, ROCm, backups, and SELinux. Automation sped things up, but architecture and validation stayed human.">
  <time datetime="2026-03-31">Mar 31</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/31/migrating-my-home-server-with-claude-code/">Migrating my Home Server with Claude Code | openSUSE MicroOS</a></h3>
    <p>I migrated 49 containers from Ubuntu to openSUSE MicroOS with Claude Code’s help, reorganizing Docker, NFS, ROCm, backups, and SELinux. Automation sped things up, but architecture and validation stayed human.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="In my tests, the RTX 5090 was up to 7 times faster on models that fit within 32GB. The Minisforum, however, ran 50-to-81GB models the card can’t handle.">
  <time datetime="2026-03-31">Mar 31</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/31/minisforum-ms-s1-max-amd-ai-max-395-review/">Review: Minisforum MS-S1 Max | AMD AI Max+ 395 with 96GB of VRAM</a></h3>
    <p>In my tests, the RTX 5090 was up to 7 times faster on models that fit within 32GB. The Minisforum, however, ran 50-to-81GB models the card can’t handle.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/performance/">#performance</a><a class="aor-tag-link" href="/en/tags/reviews/">#reviews</a></span>
</article>
<article class="aor-index-row" title="I built Frank Investigator to compare coverage, track omitted sources, and analyze news in 15 stages with three LLMs. The report flags omissions and reframing, but doesn’t issue final verdicts.">
  <time datetime="2026-03-27">Mar 27</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/27/teaching-people-to-question-the-news-frank-investigator/">Teaching People to Question the News | Frank Investigator</a></h3>
    <p>I built Frank Investigator to compare coverage, track omitted sources, and analyze news in 15 stages with three LLMs. The report flags omissions and reframing, but doesn’t issue final verdicts.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="I rewrote OpenClaw’s core in Rust as FrankClaw, with 56,586 lines, 7 channels, and fixes for the 7 audited critical vulnerabilities. It handles simple conversations, but complex workflows remain untested.">
  <time datetime="2026-03-16">Mar 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/16/rewrote-openclaw-in-rust-frankclaw/">I Rewrote OpenClaw in Rust. Did It Work? | FrankClaw</a></h3>
    <p>I rewrote OpenClaw’s core in Rust as FrankClaw, with 56,586 lines, 7 channels, and fixes for the 7 audited critical vulnerabilities. It handles simple conversations, but complex workflows remain untested.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a></span>
</article>
<article class="aor-index-row" title="I built Frank FBI to analyze forwarded emails in six layers, combining authentication, reputation, OSINT, and three LLMs. The result is a self-hosted risk report, with the data under your control.">
  <time datetime="2026-03-09">Mar 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/09/going-after-email-fraud-frank-fbi/">Going After Email Fraud | Frank FBI</a></h3>
    <p>I built Frank FBI to analyze forwarded emails in six layers, combining authentication, reputation, OSINT, and three LLMs. The result is a self-hosted risk report, with the data under your control.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="I asked Claude to port Subservient to Crystal with feature parity and got easy-subtitle in under 40 minutes: 2,516 lines, 76 tests, and a 6 MB static binary with no Python runtime.">
  <time datetime="2026-03-07">Mar 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/07/porting-10k-lines-of-python-to-crystal-with-claude-easy-subtitle/">Porting 10K Lines of Python to Crystal with Claude: easy-subtitle</a></h3>
    <p>I asked Claude to port Subservient to Crystal with feature parity and got easy-subtitle in under 40 minutes: 2,516 lines, 76 tests, and a 6 MB static binary with no Python runtime.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/crystal/">#crystal</a><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="I wanted to convert videos without memorizing FFmpeg flags. Out came a smart CLI in Crystal with presets, interactive mode and static compilation for Linux and macOS, in 3 hours of vibe coding.">
  <time datetime="2026-03-07">Mar 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/07/easy-ffmpeg-smart-wrapper-in-crystal/">Crystal and a Smart FFmpeg Wrapper Built in 3 Hours | easy-ffmpeg</a></h3>
    <p>I wanted to convert videos without memorizing FFmpeg flags. Out came a smart CLI in Crystal with presets, interactive mode and static compilation for Linux and macOS, in 3 hours of vibe coding.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/crystal/">#crystal</a><a class="aor-tag-link" href="/en/tags/audio-and-video/">#audio-and-video</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="After 37 days, 650+ commits, ~144K lines of code and nearly 10 published projects, my conclusion on what vibe coding means for the future of startups and business models.">
  <time datetime="2026-03-05">Mar 05</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/05/37-days-of-vibe-coding-immersion-conclusions-on-business-models/">37 Days of Vibe Coding Immersion: Conclusions on Business Models</a></h3>
    <p>After 37 days, 650+ commits, ~144K lines of code and nearly 10 published projects, my conclusion on what vibe coding means for the future of startups and business models.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/startups/">#startups</a><a class="aor-tag-link" href="/en/tags/business/">#business</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-index-row" title="How I spent days building a manga speech bubble detection system with OpenCV, threw it all out and rebuilt it in hours with a pretrained model. Lessons on vibe coding, productive failure, and knowing when to change course.">
  <time datetime="2026-03-05">Mar 05</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/05/my-first-vibe-code-failure-frank-yomik/">My First Vibe Code Failure and How I Fixed It | Frank Yomik</a></h3>
    <p>How I spent days building a manga speech bubble detection system with OpenCV, threw it all out and rebuilt it in hours with a pretrained model. Lessons on vibe coding, productive failure, and knowing when to change course.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank-yomik/">#frank-yomik</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="How I built a Rails 8 + SQLite + Discord bot data mining system for my influencer girlfriend in 3 days, 58 commits, with 40+ tools accessible via LLM tool calling.">
  <time datetime="2026-03-04">Mar 04</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/04/data-mining-system-for-my-influencer-girlfriend/">I Built a Data Mining System for My Influencer Girlfriend — Tips and Tricks</a></h3>
    <p>How I built a Rails 8 + SQLite + Discord bot data mining system for my influencer girlfriend in 3 days, 58 commits, with 40+ tools accessible via LLM tool calling.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/backend/">#backend</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="ai-jail is a Rust tool that wraps bubblewrap (Linux) and sandbox-exec (macOS) to safely run AI coding agents like Claude Code, Codex, OpenCode and Crush in a sandbox.">
  <time datetime="2026-03-01">Mar 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/01/ai-jail-sandbox-for-ai-agents-from-shell-script-to-real-tool/">ai-jail: Sandbox for AI Agents — From Shell Script to Real Tool</a></h3>
    <p>ai-jail is a Rust tool that wraps bubblewrap (Linux) and sandbox-exec (macOS) to safely run AI coding agents like Claude Code, Codex, OpenCode and Crush in a sandbox.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/rust/">#rust</a></span>
</article>
<article class="aor-index-row" title="125 post-production commits across 4 projects in 10 days. Real bugs, real users, real iteration. Why one-shot prompting is a myth and software is never &#39;done&#39;.">
  <time datetime="2026-03-01">Mar 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/03/01/software-is-never-done-4-projects-life-after-deploy-one-shot-prompt-myth/">Software Is Never &#39;Done&#39; — 4 Projects, Life After Deploy, and Why One-Shot Prompting Is a Myth</a></h3>
    <p>125 post-production commits across 4 projects in 10 days. Real bugs, real users, real iteration. Why one-shot prompting is a myth and software is never &#39;done&#39;.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-02">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-02">February 2026</h2>
    <span>17 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="I have been &#39;bending over&#39; for AI since 2023. If you only watch out-of-context podcast clips, let me spell it out for you.">
  <time datetime="2026-02-24">Feb 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/24/rant-akita-caved-to-ai/">RANT: Did Akita Bend Over for AI??</a></h3>
    <p>I have been &#39;bending over&#39; for AI since 2023. If you only watch out-of-context podcast clips, let me spell it out for you.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="How I built Frank Sherlock, a local AI-powered image catalog desktop app, in a weekend using Agile Vibe Coding with Claude Code.">
  <time datetime="2026-02-23">Feb 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/23/vibe-code-built-a-smart-image-indexer-with-ai-in-2-days-frank-sherlock/">Vibe Code: I Built a Smart Image Indexer with AI in 2 Days | Frank Sherlock</a></h3>
    <p>How I built Frank Sherlock, a local AI-powered image catalog desktop app, in a weekend using Agile Vibe Coding with Claude Code.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="Building FrankMega, a self-hosted Mega.nz clone in Rails 8, in a single day with Claude Code, and why experience still matters in vibe coding.">
  <time datetime="2026-02-21">Feb 21</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/21/vibe-code-built-a-mega-clone-in-rails-in-1-day-frankmega/">Vibe Code: I Built a Mega Clone in Rails in 1 Day for My Home Server</a></h3>
    <p>Building FrankMega, a self-hosted Mega.nz clone in Rails 8, in a single day with Claude Code, and why experience still matters in vibe coding.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="How 274 commits in 8 days shipped a full newsletter, podcast, blog, and Discord bot to production using Extreme Programming with Claude Code as the pair.">
  <time datetime="2026-02-20">Feb 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/20/zero-to-post-production-in-1-week-using-ai-on-real-projects-behind-the-m-akita-chronicles/">From Zero to Post-Production in 1 Week - How to Use AI on Real Projects | Behind The M.Akita Chronicles</a></h3>
    <p>How 274 commits in 8 days shipped a full newsletter, podcast, blog, and Discord bot to production using Extreme Programming with Claude Code as the pair.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a></span>
</article>
<article class="aor-index-row" title="How a monorepo running three apps that share a filesystem uses a dedicated integration environment, DevCache, rsynced production data, and preflight checks to catch the bugs unit tests never see.">
  <time datetime="2026-02-20">Feb 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/20/integration-tests-in-a-monorepo-behind-the-m-akita-chronicles/">Integration Tests in a Monorepo | Behind The M.Akita Chronicles</a></h3>
    <p>How a monorepo running three apps that share a filesystem uses a dedicated integration environment, DevCache, rsynced production data, and preflight checks to catch the bugs unit tests never see.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/testing/">#testing</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="How Rails 8 with SQLite and Kamal lets you run a full production app on a $12/month VPS with zero external services.">
  <time datetime="2026-02-20">Feb 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/20/sqlite-kamal-rails-deploy-without-drama-behind-the-m-akita-chronicles/">SQLite + Kamal: Rails Deploy Without Drama | Behind The M.Akita Chronicles</a></h3>
    <p>How Rails 8 with SQLite and Kamal lets you run a full production app on a $12/month VPS with zero external services.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a></span>
</article>
<article class="aor-index-row" title="How I replaced the classic Rails admin panel with a Discord bot: parser/dispatcher patterns, embeds, reactions, tool-calling LLMs, and the lessons from failing silently in production.">
  <time datetime="2026-02-20">Feb 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/20/discord-as-an-admin-panel-behind-the-m-akita-chronicles/">Discord as an Admin Panel | Behind The M.Akita Chronicles</a></h3>
    <p>How I replaced the classic Rails admin panel with a Discord bot: parser/dispatcher patterns, embeds, reactions, tool-calling LLMs, and the lessons from failing silently in production.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/backend/">#backend</a></span>
</article>
<article class="aor-index-row" title="Production-grade patterns for Rails 8 ActiveJob and SolidQueue: retries, distributed locks, atomic email claiming, orchestrators, cron safety nets, and status notifications.">
  <time datetime="2026-02-19">Feb 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/19/async-jobs-that-survive-chaos-behind-the-m-akita-chronicles/">Async Jobs That Survive Chaos | Behind the Scenes of The M.Akita Chronicles</a></h3>
    <p>Production-grade patterns for Rails 8 ActiveJob and SolidQueue: retries, distributed locks, atomic email claiming, orchestrators, cron safety nets, and status notifications.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/rails/">#rails</a><a class="aor-tag-link" href="/en/tags/distributed-systems/">#distributed-systems</a></span>
</article>
<article class="aor-index-row" title="How I built a modern, responsive, dark-mode, email-compatible, multi-platform frontend for The M.Akita Chronicles without a single line of JavaScript framework.">
  <time datetime="2026-02-19">Feb 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/19/frontend-without-a-framework-behind-the-m-akita-chronicles/">Frontend Without a Framework | Behind the Scenes of The M.Akita Chronicles</a></h3>
    <p>How I built a modern, responsive, dark-mode, email-compatible, multi-platform frontend for The M.Akita Chronicles without a single line of JavaScript framework.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/frontend/">#frontend</a><a class="aor-tag-link" href="/en/tags/web-development/">#web-development</a></span>
</article>
<article class="aor-index-row" title="Behind the scenes of putting Qwen3-TTS in production on a serverless GPU to auto-generate a weekly podcast: cold starts, voice cloning, sampling, loudness, and prompt engineering.">
  <time datetime="2026-02-18">Feb 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/18/serving-ai-in-the-cloud-my-personal-tts-behind-the-m-akita-chronicles/">Serving AI in the Cloud: My Personal TTS | Behind the Scenes of The M.Akita Chronicles</a></h3>
    <p>Behind the scenes of putting Qwen3-TTS in production on a serverless GPU to auto-generate a weekly podcast: cold starts, voice cloning, sampling, loudness, and prompt engineering.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/cloud/">#cloud</a></span>
</article>
<article class="aor-index-row" title="How I went from a four-line HTTP GET to packing a full Chromium into Docker just to read the news for my newsletter in 2026.">
  <time datetime="2026-02-18">Feb 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/18/web-scraping-in-2026-behind-the-m-akita-chronicles/">Web Scraping in 2026 | Behind the Scenes of The M.Akita Chronicles</a></h3>
    <p>How I went from a four-line HTTP GET to packing a full Chromium into Docker just to read the news for my newsletter in 2026.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/web-development/">#web-development</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a></span>
</article>
<article class="aor-index-row" title="How to build a reliable newsletter sending pipeline on Amazon SES, covering atomic claiming, terminal states, DKIM/SPF/DMARC, List-Unsubscribe and the silent SES suppression list.">
  <time datetime="2026-02-17">Feb 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/17/sending-emails-without-getting-flagged-as-spam-behind-the-m-akita-chronicles/">Sending Emails Without Getting Flagged as Spam | Behind The M.Akita Chronicles</a></h3>
    <p>How to build a reliable newsletter sending pipeline on Amazon SES, covering atomic claiming, terminal states, DKIM/SPF/DMARC, List-Unsubscribe and the silent SES suppression list.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/backend/">#backend</a></span>
</article>
<article class="aor-index-row" title="How I shipped a full newsletter, blog, podcast, and Discord bot to production in six days using vibe coding the right way.">
  <time datetime="2026-02-16">Feb 16</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/16/vibe-code-zero-to-production-in-6-days-the-m-akita-chronicles/">Vibe Code: From Zero to Production in 6 DAYS | The M.Akita Chronicles</a></h3>
    <p>How I shipped a full newsletter, blog, podcast, and Discord bot to production in six days using vibe coding the right way.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/the-m-akita-chronicles/">#the-m-akita-chronicles</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/agile/">#agile</a></span>
</article>
<article class="aor-index-row" title="A thought experiment on what a programming language designed for LLM coding agents, rather than human programmers, would look like.">
  <time datetime="2026-02-09">Feb 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/09/ai-agents-best-programming-language-for-llms/">AI Agents: What Would Be the Best Programming Language for LLMs?</a></h3>
    <p>A thought experiment on what a programming language designed for LLM coding agents, rather than human programmers, would look like.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/programming-languages/">#programming-languages</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Akita&#39;s rant on why AI won&#39;t replace real programmers, why the programming bubble already popped, the S-curve ceiling of current LLM architecture, and what actually changes for engineers in the LLM era.">
  <time datetime="2026-02-08">Feb 08</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/08/rant-ai-killed-programmers/">RANT: Did AI Kill Programmers?</a></h3>
    <p>Akita&#39;s rant on why AI won&#39;t replace real programmers, why the programming bubble already popped, the S-curve ceiling of current LLM architecture, and what actually changes for engineers in the LLM era.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/career/">#career</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-index-row" title="Part 2 of the FrankMD story: refactoring, i18n, syntax highlighting, tests, and the hard-earned lessons from 30 hours of vibe coding with Claude.">
  <time datetime="2026-02-01">Feb 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/01/frankmd-markdown-editor-vibe-code-part-2/">Vibe Code: I Built a Markdown Editor From Scratch With Claude Code (FrankMD) PART 2</a></h3>
    <p>Part 2 of the FrankMD story: refactoring, i18n, syntax highlighting, tests, and the hard-earned lessons from 30 hours of vibe coding with Claude.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frankmd/">#frankmd</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
<article class="aor-index-row" title="How I vibe-coded FrankMD, a self-hosted Markdown editor tailored to my blogging workflow, in three days with Claude Code.">
  <time datetime="2026-02-01">Feb 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/02/01/frankmd-markdown-editor-vibe-code-part-1/">Vibe Code: I Built a Markdown Editor From Scratch With Claude Code (FrankMD) PART 1</a></h3>
    <p>How I vibe-coded FrankMD, a self-hosted Markdown editor tailored to my blogging workflow, in three days with Claude Code.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/frankmd/">#frankmd</a><a class="aor-tag-link" href="/en/tags/frank/">#frank</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2026-01">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2026-01">January 2026</h2>
    <span>10 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="I ran the same extensive analysis pass through Opus 4.5, GPT 5.2 Codex, Kimi 2.5, Gemini 3 Pro and MiniMax v2.1 on a tiny app, and every single one still left things on the table.">
  <time datetime="2026-01-29">Jan 29</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/29/vibe-code-which-llm-is-best-lets-be-real/">Vibe Code: Which LLM Is the BEST?? Let&#39;s Talk for REAL</a></h3>
    <p>I ran the same extensive analysis pass through Opus 4.5, GPT 5.2 Codex, Kimi 2.5, Gemini 3 Pro and MiniMax v2.1 on a tiny app, and every single one still left things on the table.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a></span>
</article>
<article class="aor-index-row" title="A full walkthrough of vibe coding a tiny Go WebSocket app with GLM 4.7, showing in practice what the 80/20 rule really costs in time, tokens and intervention.">
  <time datetime="2026-01-28">Jan 28</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/28/vibe-code-built-a-little-app-fully-with-glm-4-7-tv-clipboard/">Vibe Code: I Built a Little App 100% with GLM 4.7 (TV Clipboard)</a></h3>
    <p>A full walkthrough of vibe coding a tiny Go WebSocket app with GLM 4.7, showing in practice what the 80/20 rule really costs in time, tokens and intervention.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a></span>
</article>
<article class="aor-index-row" title="A practical take on the current state of AI coding agents, why proprietary harnesses matter, and why I am sticking with Crush.">
  <time datetime="2026-01-24">Jan 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/24/ai-agents-which-is-best-opencode-crush-claude-code-codex-copilot-cursor-windsurf-antigravity/">AI Agents: Which One Is Best? OpenCode, Crush, Claude Code, GPT Codex, Copilot, Cursor, Windsurf, Antigravity?</a></h3>
    <p>A practical take on the current state of AI coding agents, why proprietary harnesses matter, and why I am sticking with Crush.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a></span>
</article>
<article class="aor-index-row" title="A practical walkthrough of generating high-quality 3D models from prompts and images using Nano Banana, Hunyuan, Hitem3D, and Blender, all the way to a physical Bambulab print.">
  <time datetime="2026-01-23">Jan 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/23/ai-3d-can-you-actually-model-3d-with-prompts-now/">AI 3D: Can You Actually Model 3D With Prompts Now?</a></h3>
    <p>A practical walkthrough of generating high-quality 3D models from prompts and images using Nano Banana, Hunyuan, Hitem3D, and Blender, all the way to a physical Bambulab print.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="Running GLM 4.7 Flash locally on an RTX 5090 via Ollama to see if it can finally match commercial LLMs on a hard coding challenge.">
  <time datetime="2026-01-22">Jan 22</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/22/ai-agents-is-glm-4-7-flash-really-that-good/">AI Agents: Is GLM 4.7 Flash really that good?</a></h3>
    <p>Running GLM 4.7 Flash locally on an RTX 5090 via Ollama to see if it can finally match commercial LLMs on a hard coding challenge.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="How I configured Hyprland on Omarchy to use an AMD iGPU as primary and offload 3D apps to an NVIDIA RTX 5090 via Prime.">
  <time datetime="2026-01-21">Jan 21</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/21/omarchy-3-dual-gpu-setup-with-amd-and-nvidia/">Omarchy 3: Dual GPU Setup with AMD and NVIDIA</a></h3>
    <p>How I configured Hyprland on Omarchy to use an AMD iGPU as primary and offload 3D apps to an NVIDIA RTX 5090 via Prime.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="My Crush config with LSPs wired in, plus an Arch Linux script that auto-detects installed languages and installs the matching language servers.">
  <time datetime="2026-01-21">Jan 21</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/21/ai-agents-installing-lsps-for-crush/">AI Agents: Installing LSPs for Crush</a></h3>
    <p>My Crush config with LSPs wired in, plus an Arch Linux script that auto-detects installed languages and installs the matching language servers.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a></span>
</article>
<article class="aor-index-row" title="I put the top commercial and open source LLMs of early 2026 through a nasty Zig + llama.cpp migration challenge to see which ones actually deliver.">
  <time datetime="2026-01-11">Jan 11</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/11/ai-agents-comparing-top-llms-on-the-zig-challenge/">AI Agents: Comparing the Top LLMs of 2026 on the Zig Challenge</a></h3>
    <p>I put the top commercial and open source LLMs of early 2026 through a nasty Zig + llama.cpp migration challenge to see which ones actually deliver.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="I show how to isolate coding agents with Bubblewrap: the jail leaves only the project writable, hides the rest of the system, and mounts only what is needed, reducing the risk of destructive commands.">
  <time datetime="2026-01-10">Jan 10</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/10/ai-agents-locking-down-your-system/">AI Agents: Locking Down Your System</a></h3>
    <p>I show how to isolate coding agents with Bubblewrap: the jail leaves only the project writable, hides the rest of the system, and mounts only what is needed, reducing the risk of destructive commands.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/ai-jail/">#ai-jail</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="I used Crush with Claude Opus 4.5 on a Hugo blog and a Zig chat using llama.cpp, CUDA, and Qwen3. It refactored scripts, updated APIs, fixed a segmentation fault, and delivered a working binary for nearly $8.">
  <time datetime="2026-01-09">Jan 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2026/01/09/omarchy-3-one-of-the-best-coding-agents-crush/">Omarchy 3 - One of the Best Coding Agents Out There: Crush</a></h3>
    <p>I used Crush with Claude Opus 4.5 on a Hugo blog and a Zig chat using llama.cpp, CUDA, and Qwen3. It refactored scripts, updated APIs, fixed a segmentation fault, and delivered a working binary for nearly $8.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2025-09">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2025-09">September 2025</h2>
    <span>12 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="A hands-on introduction to LazyVim for people coming from VS Code or Sublime Text, covering the essential Vim navigation, editing, and block commands to get productive fast.">
  <time datetime="2025-09-12">Sep 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/12/omarchy-2-0-lazyvim-basics/">Omarchy 2.0 - LazyVim Basics</a></h3>
    <p>A hands-on introduction to LazyVim for people coming from VS Code or Sublime Text, covering the essential Vim navigation, editing, and block commands to get productive fast.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="Why Omarchy is my daily driver, why there is no such thing as a &quot;distro for beginners&quot;, and how to use Ventoy and Distrobox to test distros yourself instead of outsourcing your decisions.">
  <time datetime="2025-09-12">Sep 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/12/omarchy-2-0-recommended-for-beginners/">Omarchy 2.0 - Recommended for Beginners?</a></h3>
    <p>Why Omarchy is my daily driver, why there is no such thing as a &quot;distro for beginners&quot;, and how to use Ventoy and Distrobox to test distros yourself instead of outsourcing your decisions.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="Why the official Omarchy ISO is the easiest way to install Omarchy, with LUKS encryption, Limine+Snapper rollback, and Hyprland+UWSM auto-login out of the box.">
  <time datetime="2025-09-12">Sep 12</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/12/omarchy-2-0-install-with-the-omarchy-iso/">Omarchy 2.0 - Install with the Omarchy ISO</a></h3>
    <p>Why the official Omarchy ISO is the easiest way to install Omarchy, with LUKS encryption, Limine+Snapper rollback, and Hyprland+UWSM auto-login out of the box.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="Self-hosting a Bitwarden-compatible password manager with VaultWarden on a home server, routed through a Cloudflare tunnel, with 2FA via Aegis.">
  <time datetime="2025-09-10">Sep 10</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/10/omarchy-2-0-bitwarden-self-hosted-vaultwarden/">Omarchy 2.0 - Bitwarden Self-Hosted / VaultWarden</a></h3>
    <p>Self-hosting a Bitwarden-compatible password manager with VaultWarden on a home server, routed through a Cloudflare tunnel, with 2FA via Aegis.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/security/">#security</a></span>
</article>
<article class="aor-index-row" title="How I set up Grafana, Prometheus, and cAdvisor with Docker Compose to monitor my Intel NUC home server.">
  <time datetime="2025-09-10">Sep 10</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/10/installing-grafana-on-my-home-server/">Installing Grafana on My Home Server</a></h3>
    <p>How I set up Grafana, Prometheus, and cAdvisor with Docker Compose to monitor my Intel NUC home server.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/devops/">#devops</a></span>
</article>
<article class="aor-index-row" title="How I added a Cloudflare Zero Trust login layer on top of my home server services, using Google OAuth as the identity provider.">
  <time datetime="2025-09-10">Sep 10</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/10/protecting-your-home-server-with-cloudflare-zero-trust/">Protecting Your Home Server with Cloudflare Zero Trust</a></h3>
    <p>How I added a Cloudflare Zero Trust login layer on top of my home server services, using Google OAuth as the identity provider.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/cloud/">#cloud</a></span>
</article>
<article class="aor-index-row" title="An advanced guide to exposing a Docker-based home server through Cloudflare Tunnels with a real domain and proper HTTPS.">
  <time datetime="2025-09-09">Sep 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/09/accessing-my-home-server-with-a-real-domain/">Accessing My Home Server With a Real Domain</a></h3>
    <p>An advanced guide to exposing a Docker-based home server through Cloudflare Tunnels with a real domain and proper HTTPS.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/networking/">#networking</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a></span>
</article>
<article class="aor-index-row" title="A practical guide to SSH keys, Yubikey 5 hardware-backed keys, and ssh-agent on Arch Linux and Omarchy.">
  <time datetime="2025-09-09">Sep 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/09/omarchy-2-0-understanding-ssh-and-yubikeys/">Omarchy 2.0 - Understanding SSH and Yubikeys</a></h3>
    <p>A practical guide to SSH keys, Yubikey 5 hardware-backed keys, and ssh-agent on Arch Linux and Omarchy.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/security/">#security</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="Why TUIs deserve a spot on your desktop in 2025, plus a tour of my favorite terminal apps and how Omarchy makes them feel native.">
  <time datetime="2025-09-09">Sep 09</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/09/omarchy-2-0-tuis/">Omarchy 2.0 - TUIs (Terminal User Interface Apps)</a></h3>
    <p>Why TUIs deserve a spot on your desktop in 2025, plus a tour of my favorite terminal apps and how Omarchy makes them feel native.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
<article class="aor-index-row" title="How to use Mise on Omarchy (or any Linux distro) to pin language versions per project and stop breaking your apps on every system update.">
  <time datetime="2025-09-07">Sep 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/07/omarchy-2-0-mise-for-organizing-dev-environments/">Omarchy 2.0 - Mise for Organizing Development Environments</a></h3>
    <p>How to use Mise on Omarchy (or any Linux distro) to pin language versions per project and stop breaking your apps on every system update.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a></span>
</article>
<article class="aor-index-row" title="A practical walkthrough of LazyVim and the :LazyExtras command that ships pre-installed with Omarchy, covering the basic hotkeys and how to enable language support.">
  <time datetime="2025-09-07">Sep 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/07/omarchy-2-0-lazyvim-lazyextras/">Omarchy 2.0 - LazyVim - LazyExtras</a></h3>
    <p>A practical walkthrough of LazyVim and the :LazyExtras command that ships pre-installed with Omarchy, covering the basic hotkeys and how to enable language support.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="How I swapped Omarchy&#39;s default Bash for ZSH and wired up Atuin, Starship, secrets, and handy aliases to match my workflow.">
  <time datetime="2025-09-07">Sep 07</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/09/07/omarchy-2-0-zsh-configs/">Omarchy 2.0 - ZSH Configs</a></h3>
    <p>How I swapped Omarchy&#39;s default Bash for ZSH and wired up Atuin, Starship, secrets, and handy aliases to match my workflow.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/developer-tools/">#developer-tools</a><a class="aor-tag-link" href="/en/tags/automation/">#automation</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2025-08">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2025-08">August 2025</h2>
    <span>2 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="A quick walkthrough on using Docker to spin up the AkitaOnRails blog development environment and start contributing without installing Hugo, Go, or Ruby locally.">
  <time datetime="2025-08-29">Aug 29</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/08/29/how-to-contribute-to-the-akitaonrails-blog-using-docker/">How to Contribute to the AkitaOnRails Blog Using Docker</a></h3>
    <p>A quick walkthrough on using Docker to spin up the AkitaOnRails blog development environment and start contributing without installing Hugo, Go, or Ruby locally.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/open-source/">#open-source</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="My personal notes walking through a clean install of Arch Linux with Omarchy 2.0, covering BTRFS, Timeshift snapshots, separate HOME, NFS, and Hyprland customization.">
  <time datetime="2025-08-29">Aug 29</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/08/29/new-omarchy-2-0-install/">Installing Omarchy 2.0 from Scratch - Personal Notes</a></h3>
    <p>My personal notes walking through a clean install of Arch Linux with Omarchy 2.0, covering BTRFS, Timeshift snapshots, separate HOME, NFS, and Hyprland customization.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/omarchy/">#omarchy</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2025-06">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2025-06">June 2025</h2>
    <span>1 article</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="Why the current LLM architecture cannot reach AGI, and why the hype from Big Tech CEOs and media-anointed experts is mostly backroom negotiation noise.">
  <time datetime="2025-06-18">Jun 18</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/06/18/agi-or-skynet-isnt-coming-anytime-soon/">AGI or Skynet Isn&#39;t Coming Anytime Soon</a></h3>
    <p>Why the current LLM architecture cannot reach AGI, and why the hype from Big Tech CEOs and media-anointed experts is mostly backroom negotiation noise.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/philosophy/">#philosophy</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2025-05">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2025-05">May 2025</h2>
    <span>7 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="How a hidden Windows Power Saver profile was silently throttling a high-end desktop to a fraction of its real speed, and how to fix it.">
  <time datetime="2025-05-21">May 21</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/21/your-windows-may-be-crippled-without-you-knowing-check-this/">Your Windows May Be Crippled Without You Knowing. Check This!!</a></h3>
    <p>How a hidden Windows Power Saver profile was silently throttling a high-end desktop to a fraction of its real speed, and how to fix it.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/microsoft/">#microsoft</a><a class="aor-tag-link" href="/en/tags/performance/">#performance</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="A curated list of YouTube channels on computing history and retro development that every dev should watch.">
  <time datetime="2025-05-19">May 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/19/computing-history-and-retro-dev-on-youtube/">Computing History and Retro Dev on YouTube</a></h3>
    <p>A curated list of YouTube channels on computing history and retro development that every dev should watch.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/computing-history/">#computing-history</a><a class="aor-tag-link" href="/en/tags/retrocomputing/">#retrocomputing</a><a class="aor-tag-link" href="/en/tags/emulation/">#emulation</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-index-row" title="Renting an 80GB H100 on RunPod to fine-tune Qwen3-32B with a LoRA on Zig 0.14, and discovering that even cannon-class hardware can still miss the target.">
  <time datetime="2025-05-03">May 03</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/03/final-attempt-to-train-an-llm-with-lora-cannon-shot-missing-the-fly/">Final Attempt to Train an LLM with LoRA. Cannon Shot, But Missing the Fly.</a></h3>
    <p>Renting an 80GB H100 on RunPod to fine-tune Qwen3-32B with a LoRA on Zig 0.14, and discovering that even cannon-class hardware can still miss the target.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/machine-learning/">#machine-learning</a><a class="aor-tag-link" href="/en/tags/performance/">#performance</a></span>
</article>
<article class="aor-index-row" title="A hands-on walkthrough of training a LoRA adapter on Qwen3-8B to teach it about Zig 0.14, covering datasets, fine-tuning, vLLM serving, and the limits of the experiment.">
  <time datetime="2025-05-03">May 03</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/03/teaching-recent-zig-to-your-llm-training-loras-sort-of/">Teaching the Latest Zig to Your LLM - Training LoRAs (Sort Of)</a></h3>
    <p>A hands-on walkthrough of training a LoRA adapter on Qwen3-8B to teach it about Zig 0.14, covering datasets, fine-tuning, vLLM serving, and the limits of the experiment.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/machine-learning/">#machine-learning</a><a class="aor-tag-link" href="/en/tags/zig/">#zig</a></span>
</article>
<article class="aor-index-row" title="Why LLMs for real coding behave like gacha loot boxes, and why every incentive in the industry pushes you to burn more tokens.">
  <time datetime="2025-05-02">May 02</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/02/rant-llms-are-loot-boxes/">RANT - LLMs are LOOT BOXES!</a></h3>
    <p>Why LLMs for real coding behave like gacha loot boxes, and why every incentive in the industry pushes you to burn more tokens.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/software-engineering/">#software-engineering</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
<article class="aor-index-row" title="A real-world attempt to build a Zig program using llama.cpp with Gemini 2.5 Pro and Aider, showing where LLMs crumble on new languages and libraries.">
  <time datetime="2025-05-01">May 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/01/when-llms-dont-work-for-coding-a-more-realistic-use-case/">When Do LLMs Fail at Programming? A More Realistic Use Case.</a></h3>
    <p>A real-world attempt to build a Zig program using llama.cpp with Gemini 2.5 Pro and Aider, showing where LLMs crumble on new languages and libraries.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/zig/">#zig</a></span>
</article>
<article class="aor-index-row" title="A hype-busting rant on LLM benchmarks, the myth of exponential AI progress, and my hands-on experience showing why Vibe Coding does not work.">
  <time datetime="2025-05-01">May 01</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/05/01/rant-llms-will-evolve-forever-demystifying-llms-in-programming/">Rant - Will LLMs Evolve Forever? Demystifying LLMs in Programming</a></h3>
    <p>A hype-busting rant on LLM benchmarks, the myth of exponential AI progress, and my hands-on experience showing why Vibe Coding does not work.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/vibe-coding/">#vibe-coding</a><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/off-topic/">#off-topic</a></span>
</article>
  </div>
</section>

<section class="aor-index-month" aria-labelledby="aor-list-2025-04">
  <div class="aor-index-month__header">
    <h2 id="aor-list-2025-04">April 2025</h2>
    <span>17 articles</span>
  </div>
  <div class="aor-index-list-group">
<article class="aor-index-row" title="A walkthrough of sampling parameters (temperature, top_p, top_k, min_p, repeat_penalty) and how to build a custom Ollama Modelfile to tune Qwen3 for software development tasks.">
  <time datetime="2025-04-29">Apr 29</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/29/dissecting-an-ollama-modelfile-tuning-qwen3-for-code/">Dissecting an Ollama Modelfile - Tuning Qwen3 for Code</a></h3>
    <p>A walkthrough of sampling parameters (temperature, top_p, top_k, min_p, repeat_penalty) and how to build a custom Ollama Modelfile to tune Qwen3 for software development tasks.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="First hands-on impressions of Qwen3 running locally via Ollama and remotely via OpenRouter, tested with Aider on real refactoring tasks.">
  <time datetime="2025-04-28">Apr 28</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/28/testing-the-newly-released-qwen3-open-source-llm-with-aider-and-ollama/">Testing the Newly Released Open Source LLM - Qwen3 (with Aider and Ollama)</a></h3>
    <p>First hands-on impressions of Qwen3 running locally via Ollama and remotely via OpenRouter, tested with Aider on real refactoring tasks.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="How to disable ChatGPT&#39;s pseudo-human chatter and get straight, dry technical answers by tweaking the custom traits settings.">
  <time datetime="2025-04-28">Apr 28</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/28/destroying-the-chatgpt-4o-personality/">Destroying the ChatGPT 4o &quot;Personality&quot;</a></h3>
    <p>How to disable ChatGPT&#39;s pseudo-human chatter and get straight, dry technical answers by tweaking the custom traits settings.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/artificial-intelligence/">#artificial-intelligence</a><a class="aor-tag-link" href="/en/tags/communication/">#communication</a></span>
</article>
<article class="aor-index-row" title="Hands-on testing of Qwen2.5 Coder, DeepSeek, Codestral and others with Aider, locally on an RTX 4090 and on RunPod, comparing them against Claude and Gemini.">
  <time datetime="2025-04-27">Apr 27</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/27/testing-llms-with-aider-on-runpod-which-to-use-for-code/">Testing LLMs with Aider on RunPod - which one to use for code?</a></h3>
    <p>Hands-on testing of Qwen2.5 Coder, DeepSeek, Codestral and others with Aider, locally on an RTX 4090 and on RunPod, comparing them against Claude and Gemini.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llm-benchmarks/">#llm-benchmarks</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="How to run Aider with Ollama and Qwen 2.5 Coder locally to build a free, universal Co-Pilot alternative that works with any editor.">
  <time datetime="2025-04-25">Apr 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/25/your-own-free-universal-copilot-running-local-aider-ollama-qwen/">Your Own Free Universal Co-Pilot Running Local: AIDER-OLLAMA-QWEN</a></h3>
    <p>How to run Aider with Ollama and Qwen 2.5 Coder locally to build a free, universal Co-Pilot alternative that works with any editor.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/llms/">#llms</a></span>
</article>
<article class="aor-index-row" title="A hands-on Hello World experiment explaining how LLMs actually work under the hood, building a tiny local chat CLI with Qwen 2.5 Coder running on a single GPU.">
  <time datetime="2025-04-25">Apr 25</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/25/llm-hello-world-building-your-own-local-ai-chat/">LLM Hello World: Building Your Own Local AI Chat</a></h3>
    <p>A hands-on Hello World experiment explaining how LLMs actually work under the hood, building a tiny local chat CLI with Qwen 2.5 Coder running on a single GPU.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/llms/">#llms</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a><a class="aor-tag-link" href="/en/tags/coding-agents/">#coding-agents</a></span>
</article>
<article class="aor-index-row" title="Why I moved my Docker data-root off NFS and onto an iSCSI virtual drive served from my Synology NAS, and how block-level storage crushes file-based protocols for high-churn workloads.">
  <time datetime="2025-04-24">Apr 24</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/24/accessing-your-nas-using-iscsi-instead-of-smb/">Accessing Your NAS Using iSCSI Instead of SMB</a></h3>
    <p>Why I moved my Docker data-root off NFS and onto an iSCSI virtual drive served from my Synology NAS, and how block-level storage crushes file-based protocols for high-churn workloads.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/storage-and-backup/">#storage-and-backup</a><a class="aor-tag-link" href="/en/tags/performance/">#performance</a></span>
</article>
<article class="aor-index-row" title="A walkthrough of a ComfyUI workflow using IDM-VTON and IPAdapter to swap clothing on photos while preserving the original face and pose.">
  <time datetime="2025-04-23">Apr 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/23/changing-clothes-using-ai-comfyui/">Changing Clothes Using A.I. (ComfyUI)</a></h3>
    <p>A walkthrough of a ComfyUI workflow using IDM-VTON and IPAdapter to swap clothing on photos while preserving the original face and pose.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a></span>
</article>
<article class="aor-index-row" title="A walkthrough of Mickmumpitz&#39;s ComfyUI workflow for generating coherent NPC character sheets from scratch, running on my Docker Compose setup.">
  <time datetime="2025-04-23">Apr 23</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/23/using-ai-comfyui-to-generate-npcs-for-game-development/">Using A.I. (ComfyUI) to Generate NPCs in Game Development</a></h3>
    <p>A walkthrough of Mickmumpitz&#39;s ComfyUI workflow for generating coherent NPC character sheets from scratch, running on my Docker Compose setup.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/gaming/">#gaming</a><a class="aor-tag-link" href="/en/tags/local-models/">#local-models</a></span>
</article>
<article class="aor-index-row" title="A hands-on, no-nonsense walkthrough of ComfyUI&#39;s core concepts (checkpoints, LoRAs, ControlNet, VAEs, samplers) and a real workflow for turning a photo into anime-style art.">
  <time datetime="2025-04-20">Apr 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/20/understanding-the-basics-of-comfyui-to-generate-ai-images/">Understanding the Basics of ComfyUI to Generate AI Images</a></h3>
    <p>A hands-on, no-nonsense walkthrough of ComfyUI&#39;s core concepts (checkpoints, LoRAs, ControlNet, VAEs, samplers) and a real workflow for turning a photo into anime-style art.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/machine-learning/">#machine-learning</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="A technical walkthrough of running ComfyUI locally with Docker and CUDA to generate AI images, including anime and Ghibli styles, with full control over models, extensions, and workflows.">
  <time datetime="2025-04-20">Apr 20</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/20/generating-ai-images-even-ghibli-style-with-docker-and-cuda/">Generating AI Images - even Ghibli style 😂 - with Docker and CUDA</a></h3>
    <p>A technical walkthrough of running ComfyUI locally with Docker and CUDA to generate AI images, including anime and Ghibli styles, with full control over models, extensions, and workflows.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="Using FramePack with Tencent&#39;s HunyuanVideo in Docker on an RTX 4090 to animate photos of action figures and drawings into videos up to two minutes long.">
  <time datetime="2025-04-19">Apr 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/19/generating-up-to-2-minute-videos-from-a-photo-with-ai/">Generating Up to 2-Minute Videos from a Photo with A.I.</a></h3>
    <p>Using FramePack with Tencent&#39;s HunyuanVideo in Docker on an RTX 4090 to animate photos of action figures and drawings into videos up to two minutes long.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a></span>
</article>
<article class="aor-index-row" title="Using Real-ESRGAN and Video2X inside a CUDA Docker container to upscale old anime files to 4K on an NVIDIA RTX 4090.">
  <time datetime="2025-04-19">Apr 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/19/upscaling-old-anime-to-4k-with-ai/">Upscaling Old Anime to 4K with AI</a></h3>
    <p>Using Real-ESRGAN and Video2X inside a CUDA Docker container to upscale old anime files to 4K on an NVIDIA RTX 4090.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/performance/">#performance</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a></span>
</article>
<article class="aor-index-row" title="Using DDColor inside Docker to colorize old black and white photos, plus a Reinhard global color transfer hack to bias the result toward a reference image.">
  <time datetime="2025-04-19">Apr 19</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/19/colorizing-black-and-white-images-with-ai/">Colorizing Black and White Images with A.I.</a></h3>
    <p>Using DDColor inside Docker to colorize old black and white photos, plus a Reinhard global color transfer hack to bias the result toward a reference image.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/generative-media/">#generative-media</a><a class="aor-tag-link" href="/en/tags/containers/">#containers</a><a class="aor-tag-link" href="/en/tags/tutorials/">#tutorials</a></span>
</article>
<article class="aor-index-row" title="How I switched from SMB to NFS to mount my Synology DS1821+ shares on Linux with proper ownership and permissions, plus the UID/GID gotcha along the way.">
  <time datetime="2025-04-17">Apr 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/17/configuring-my-synology-nas-with-nfs-on-linux/">Configuring My Synology NAS with NFS on Linux</a></h3>
    <p>How I switched from SMB to NFS to mount my Synology DS1821+ shares on Linux with proper ownership and permissions, plus the UID/GID gotcha along the way.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/homelab/">#homelab</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/networking/">#networking</a></span>
</article>
<article class="aor-index-row" title="How GNOME on Wayland breaks live NVIDIA GPU passthrough to QEMU/Libvirt VMs, and the workaround scripts I use to make it work again.">
  <time datetime="2025-04-17">Apr 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/17/nvidia-and-wayland-problems-for-pci-passthrough-in-vms/">NVIDIA and Wayland - Problems for PCI Passthrough in VMs</a></h3>
    <p>How GNOME on Wayland breaks live NVIDIA GPU passthrough to QEMU/Libvirt VMs, and the workaround scripts I use to make it work again.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/linux/">#linux</a><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a></span>
</article>
<article class="aor-index-row" title="My BIOS tuning notes for a Ryzen 9 7950X3D on a Gigabyte X670E Aorus Xtreme, plus Linux-Zen kernel and an automated BIOS update checker.">
  <time datetime="2025-04-17">Apr 17</time>
  <div class="aor-index-row__body">
    <h3><a class="aor-index-list__main-link" href="/en/2025/04/17/bios-config-my-pc-x670e-aorus-xtreme/">BIOS Configuration of My PC - X670E Aorus Xtreme</a></h3>
    <p>My BIOS tuning notes for a Ryzen 9 7950X3D on a Gigabyte X670E Aorus Xtreme, plus Linux-Zen kernel and an automated BIOS update checker.</p>
  </div>
  <span class="aor-post-tags aor-post-tags--index-list"><a class="aor-tag-link" href="/en/tags/hardware/">#hardware</a><a class="aor-tag-link" href="/en/tags/performance/">#performance</a><a class="aor-tag-link" href="/en/tags/linux/">#linux</a></span>
</article>
  </div>
</section>

{{% /index-list %}}
<div class="aor-archive-link"><span>2006–2026</span><a href="/en/archives/">Browse the full archive →</a></div>