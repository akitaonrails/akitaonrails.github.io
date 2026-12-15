---
title: "Orchestrating with Claude/GPT and Delegating to Qwen 4 35B: Is It Worth It?"
date: '2026-12-15T19:00:00-03:00'
slug: orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it
translationKey: orchestrando-com-claude-gpt-e-delegando-pra-qwen-4-35bi-vale-a-pena
description: "I ran a controlled A/B experiment on ai-memory pairing Claude Opus 5.5 as orchestrator with local Qwen4-35B-A3B on an RTX 5090: code quality parity, 37.9% lower cost, and 46.4% fewer cached reads."
tags:
- llm-benchmarks
- local-models
- coding-agents
- llms
draft: false
---

As a general rule, I am against wiring multi-agent delegation pipelines by default. I made that point loud and clear when I pushed back against over-engineered [Harness, Loop Engineering, and Graph Engineering setups](/en/2026/08/18/hot-take-harness-loop-engineering-graph-engineering-are-bullshit/): if your sole goal is trimming API bills inside commercial clouds, stock harnesses like **Claude Code** and **Codex** already orchestrate under the hood, with Opus routinely handing mechanical searches and trivial edits down to smaller models like Sonnet or Haiku out of the box.

Over the past thirty days, though, two big pieces shifted on the local side of the board. On the open-weights front, we saw genuine jumps in coding capability first with [**Inkling 2 Mini**](/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/) (a 26.4B-total / 3.4B-active looped MoE scoring `94.3` on `benchmark-v3` at `250 to 346 tok/s` with zero system-RAM offload) and right after with [**Qwen4-35B-A3B**](/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/) (a 35B MoE with 3B active parameters, a built-in 2B MTP head, and a 20B CPU Engram table, hitting an unprecedented **`99.9 / 100`** across all 18 multi-language tasks in our suite at `~204 tok/s` with a **380K context window** on an RTX 5090).

On the inference-engine front, local loaders matured just as fast. Engines like [**Strata**](https://github.com/Niko1221/Strata) and its Blackwell-focused fork [**Basalt**](https://github.com/jesdga95/basalt) introduced activation-sorted expert packs with elastic pinned-RAM offloading, while mainline [**`llama.cpp`**](https://github.com/ggml-org/llama.cpp) added native selective RAM offload flags (`--cpu-moe`, `--n-cpu-moe`, and `-ot` tensor overrides) alongside its new dynamic GPU expert cache ([`--moe-cache-mib` / `--moe-cache-fit`](https://github.com/ggml-org/llama.cpp/pull/34318) with [async layer `l+1` expert prefetching](https://github.com/ggml-org/llama.cpp/pull/32066)). Keeping only the always-active trunk layers and hottest experts inside VRAM has turned **RTX 5090 (32 GB)**, **RTX 4090 / 3090 (24 GB)**, and even **16 GB cards (RTX 5080 / 4080)** into far more practical workhorses for real coding agents.

![Diagram showing how modern loaders like llama.cpp, Strata, and Basalt keep active trunk layers and a 380K KV cache inside 16 GB to 32 GB GPU VRAM while parking cold experts and the 20B Engram table in RAM or NVMe](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/15/hybrid-qwen4/hybrid-vram-ram-split-en.png)

With a local model scoring `99.9` on isolated coding tasks at zero marginal API cost right under my desk, it was finally worth putting a hybrid setup to a proper test.

## Why Qwen 4 still stumbles on long-horizon runs alone

Before getting into hybrid orchestration, it is worth recapping the hard ceiling we hit last week when [I left Qwen 4 35B porting *Streets of Rage 3* with REA for 48 hours](/en/2026/12/07/trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea/). In AI-assisted software engineering, a **long-horizon run** means sustaining a complex goal across dozens of turns, multiple tickets, or hours of autonomous execution: the agent has to hold global architecture in its head, reprioritize on the fly when a test breaks mid-flight, untangle cross-branch dependencies, and survive context compaction without losing the plot.

The telemetry gathered across both that reverse-engineering run and my [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark) repository paints a sharp split:

* **Rock-solid inside a tight box:** hand `Qwen4-35B-A3B` (`UD-IQ4_NL`) a self-contained, single-objective problem and it writes clean code, sweeps `36/36` hidden assertions across all three rounds of our 64k-token hard canary, and finishes 16 of the 18 adversarial `benchmark-v3` tasks with perfect 100s and zero timeouts.
* **Shaky as an executive planner:** the moment a session spans 5 to 20 mixed tickets, competing priorities, or branch routing across `main` and `release/*`, a 3B-active model starts drifting, drops earlier constraints once history compaction kicks in, and demands constant human babysitting to stay pointed at the goal.

For that reason, I still cannot recommend Qwen 4 for running end-to-end projects solo. Its raw code output on focused tasks, however, is genuinely strong.

> Small models execute well inside tight boundaries; frontier models plan, stay skeptical, and hold the course over long horizons.

On paper, the division of labor felt obvious: keep a commercial deep-thinking model (**Claude Opus 5.5**, **GPT/Codex**, **Gemini/Antigravity**) in charge of planning, security auditing, reprioritizing, and branch routing, let it hold Qwen 4's hand one tightly scoped Work Order at a time, and let the local GPU grind through reading multi-thousand-line files, writing code, and running repetitive compiler and test loops. Theory is cheap, so I built a lab experiment to measure how well that actually holds up.

## The controlled A/B lab test on real `ai-memory` tickets

To stay away from toy benchmarks, I ran a head-to-head experiment on real maintenance tickets from [**ai-memory**](/en/2026/09/02/ai-memory-2-0-best-memory-system-for-agents-and-teams/) ([GitHub repository](https://github.com/akitaonrails/ai-memory)). As I covered in [my article on AI Skills](/en/2026/09/17/talking-about-my-ai-skills/), I maintain over 40 open-source repositories by running my custom skill set (`pr-audit`, `iss-audit`, and `github-resolution`) every morning to audit untrusted contributor PRs skeptically, verify regression tests, and land commits on the right branches.

`ai-memory` makes a tough proving ground because it is a heavy multi-crate Rust workspace carrying roughly **4,300 tests**, active `main` and `release/3.8` branches, strict `CHANGELOG.md` freeze scripts, and large files like a **16,000-line `hook.rs`** module. Out of 50 open PRs and 29 open issues, I picked **7 real tickets forming 4 logical work items** that mirror an everyday maintainer batch:

| Logical Item | GitHub Tickets | Branch Routing | Workload Type Required |
| --- | --- | --- | --- |
| **1** | Issue `#2909` + PR `#2910` (`+51/-1`, 2 files) | `main` -> `release/3.8` | Paired bug + external PR (`ai-memory search` printed raw `<mark>` HTML tags in terminal output) |
| **2** | Issue `#2948` + PR `#2949` (`+76/-4`, 4 files) | `main` -> `release/3.8` | Paired bug + external PR (`[slots] per_user` wrote `scope: "profile"` under `u-<me>/` while reads and deletes hit the plain path) |
| **3** | Issue `#2920` + PR `#2921` (`+105/-8`, 5 files) | `release/3.8` only | Paired bug + external PR on a `release/3.8`-only route (`/messages/pop` overrode the recorded session harness) |
| **4** | Issue `#2890` (no open PR) | `main` -> `release/3.8` | Standalone bug needing root-cause diagnosis, Rust fix inside 16k-line `hook.rs`, and test authoring (`catch_up_over_4096_events` flaking on loaded Windows runners at 3,584 events) |

To keep the A/B comparison airtight (every raw log and agent report is published in [`docs/hybrid-orchestration.md`](https://github.com/akitaonrails/llm-opensource-benchmark/blob/main/docs/hybrid-orchestration.md)), we enforced four isolation controls:

* **Byte-identical Btrfs CoW clones:** we cloned the repo once (`main` at `c50cb2706` and `release/3.8` at `cc5c4f559`), pre-compiled test dependencies (`cargo t --no-run`), and snapped two identical CoW copies (`cp -a --reflink=auto`) on NVMe for **Arm A** (`Claude Opus 5.5` solo, my normal daily workflow) and **Arm B** (`Claude Opus 5.5` orchestrating local `Qwen4-35B-A3B` on the RTX 5090).
* **OS-level dry-run network shims:** wrapper scripts at the front of `PATH` allowed read-only inspection (`gh pr view`, `gh pr diff`, `gh issue view`, local commits and merges) while hard-blocking `git push` and mutating `gh` subcommands (`merge`, `close`, `comment`, `review`) identically across both arms.
* **MCP, hook, and CPU isolation:** both runs executed on my flat-rate **Claude Max** subscription (`claude-opus-5-5`) with an empty `--strict-mcp-config` and hooks disabled so zero state leaked between runs, and Arm A ran to completion before Arm B started so `cargo` builds never competed for CPU cores.

## The numbers: wall time, tokens, savings, and code quality

Both arms received the exact same base prompt to run `pr-audit` and `iss-audit`, execute `github-resolution` across the proper local branches, pass `cargo test`, `cargo fmt`, and pinned `clippy` gates, and write a final maintainer report (Arm B simply appended 6 lines enabling the local Qwen 4 worker). Look at the head-to-head scoreboard:

![Measured A/B comparison chart on ai-memory pitting Arm A with Claude Opus 5.5 alone against Arm B with Opus 5.5 orchestrating local Qwen4-35B-A3B on an RTX 5090](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/15/hybrid-qwen4/hybrid-ab-results-en.png)

Lining up every metric pulled straight from the run telemetry:

| Measured Metric | Arm A: Opus 5.5 Alone | Arm B: Opus 5.5 + Local Qwen 4 | Delta (B vs. A) |
| --- | ---: | ---: | ---: |
| **End-to-end wall-clock duration** | `17.1 min` (`1,028.7 s`) | `20.6 min` (`1,238.0 s`) | `+3.5 min` (`+20.3%`) |
| **Claude active API duration** | `5.6 min` (`334.1 s`) | `3.7 min` (`220.7 s`) | **`-1.9 min` (`-33.9%`)** |
| **Local Qwen 4 worker time on RTX 5090** | `0 s` | `8.2 min` (`492.2 s`, 1 dispatch) | `42` steps / `48` tools |
| **Claude assistant frames / tool calls** | `152` frames / `71` tools | `91` frames / `46` tools | **`-40.1%` / `-35.2%`** |
| **Claude cache-creation tokens (1h)** | `151,332` | `108,667` | **`-28.2%`** |
| **Claude cache-read input tokens** | `8,210,550` | `4,404,648` | **`-46.4%` (`-3.81M`)** |
| **Claude output tokens (incl. thinking)** | `30,884` (`7,507` think) | `20,241` (`4,453` think) | **`-34.5%` (`-40.7%` think)** |
| **Claude peak single-turn prompt context** | `163,172` tokens | `120,507` tokens | **`-26.1%` (`-42.7k`)** |
| **Commercial list-price API equivalent** | `$3.47` | `$2.16` | **`-37.9%` (`-$1.32`)** |
| **Claude Max 5-hour window burn** | `+3%` (`0.00 -> 0.03`) | `+2%` (`0.04 -> 0.06`) | **`-33.3%` quota burn** |
| **Local Qwen 4 tokens (in / cache / out)** | `0` | `44,215` / `1,863,870` / `20,718` | **`$0.00` API cost** |

### Why delegating just 1 of 4 items cut commercial cost by 37.9%

At first glance, shaving **37.9%** off commercial cost and **46.4%** off cached input reads while delegating only one of the four logical items (`#2890`) looks weirdly lopsided. Opening the per-turn token stream makes the math obvious: auditing and merging three clean contributor PRs (`#2910`, `#2949`, and `#2921`) is cheap for an orchestrator (`gh pr diff`, `git merge`, resolving a 6-line `CHANGELOG.md` conflict, and running targeted checks).

The real token furnace is the **iterative coding and compiler-verification loop**. Fixing Issue `#2890` from scratch inside a 16,000-line Rust file in Arm A took Claude Opus roughly **45 iterative tool calls** late in the session, when its prompt context had already swollen to `120k to 163k` tokens: 45 turns re-reading `~140k` cached tokens per step burned **`3.8 million` cache-read tokens and `10.6k` Opus output tokens (`~$1.32`)** on that single ticket alone.

In Arm B, Opus spent one ~650-token Bash heredoc sending the Work Order to Qwen 4 and read back a ~700-token digest, capping Opus's peak context at `120.5k` while the RTX 5090 chewed through `1.86 million` cached reads and `20.7k` output tokens locally for free. Extrapolating those measured per-ticket numbers to an implementation-heavy batch (say, 4 standalone bug fixes or 4 PRs needing code rework and test cycles), Opus solo climbs to `$7.00 to $8.50` and crosses `250k+` context tokens (triggering mid-batch auto-compaction), whereas the hybrid workflow lands at **`$2.80 to $3.50` (55% to 65% savings)** while keeping the orchestrator's context comfortably below `150k`.

### Was Qwen 4's Rust code actually on par with Opus?

Across both arms, 7-ticket deduplication and final branch ancestry came out identical (`#2910`, `#2949`, and `#2890` on `main`, a clean forward-merge of `main` into `release/3.8`, and `#2921` landed strictly on `release/3.8`). On Issue `#2890`, the real Rust coding stress test, Opus traced the flake to `sync_attached_claude_transcript` posting 512-event batches with `handoff_timeout()` (a fixed 3-second default read from live process env) while ignoring the test's injected `RuntimeEnv`, timing out on the seventh batch (`7 x 512 = 3,584` events) on loaded Windows runners.

Lining up the final diff written by **Opus solo** (`+40/-3` lines in commit `ebdb43d2f`) against the diff written by **local Qwen 4** (`+44/-3` lines in commit `661ba7efb`):

* **Same structural fix on the first pass:** Qwen 4 added the private `attach_request_timeout(&RuntimeEnv)` helper backed by `handoff_timeout_from`, updated the exact same 4 call sites inside the async state machine without touching external callers, wired the override into the 4,096-event catch-up test, and added a unit test locking in both the 3-second default and minute overrides.
* **Senior-level discipline on sandbox noise and toolchain mismatches:** when the full `cargo t -p ai-memory-cli` run (3,300+ tests) hit 94 pre-existing sandbox failures due to blocked git remotes, Qwen 4 stashed its patch on its own initiative, ran a clean `main` baseline, and diffed the failure list byte-for-byte to prove zero regressions. Right after, when `cargo clippy` failed on an untouched crate because the machine's active `mise` shim defaulted to Rust `1.100.1`, Qwen 4 read `rust-toolchain.toml`, re-ran clippy under `RUSTUP_TOOLCHAIN=1.95`, left out-of-scope files alone, and flagged the mismatch under `NOTES`. When Opus inspected `git show 661ba7efb`, it signed off with **zero rework edits**.

One subtle catch made the lab test doubly worthwhile: the only rigor gap showed up on PR `#2949`, a ticket Qwen 4 **never touched**. In Arm A, Opus added a 16-line maintainer commit (`089c2333e`) strengthening the contributor's test with a positive project-scope control assertion; in Arm B, Opus verified the existing namespace guards and merged `#2949` unchanged. Part of that came down to an unfortunate line in our prototype skill asking for *"Token Discipline Before Delegating"*: tell an LLM to conserve tokens, and that thriftiness bleeds straight into its review phase! Fixing that became Rule 1 of the production skill: **never skimp on audit rigor, and route `[SHOULD-FIX]` polish commits to Qwen 4 instead of dropping them**.

## What benefits, what loses, and the new `local-qwen` skill

The biggest takeaway from the telemetry is that **selectivity makes or breaks hybrid orchestration**. Had Opus delegated the three clean contributor PRs (`#2910`, `#2949`, and `#2921`) as well, writing three 500-token Work Orders and waiting through three `opencode --standalone` cold starts would have tacked on 6 to 10 extra minutes and burned *more* commercial tokens than running `git merge` directly.

![Architectural flow of the local-qwen skill showing the frontier model's audit firewall, the selective ROI gate splitting direct merges from RTX 5090 delegation, and mandatory git show sign-off](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/15/hybrid-qwen4/hybrid-orchestration-flow-en.png)

Breaking down where local delegation pays off versus where it backfires:

* **High ROI when delegated to Qwen 4:** standalone bug fixes and bounded feature slices needing failing-first regression tests plus `cargo` / `pytest` / `go test` loops; contributor PR rework and `[SHOULD-FIX]` audit follow-up commits; diverged `release/*` backports that require adapting surrounding code and recompiling; and mechanical multi-file refactors taking `>= 3` edit/compile cycles or `> 15` new lines.
* **Net loss if delegated (keep in the orchestrator):** clean `"merge-as-is"` contributor PRs (including trivial keep-both `CHANGELOG.md` conflicts); tiny `< 15`-line single-file edits when those lines are already sitting in the orchestrator's context; initial inspection of untrusted external diffs for prompt injection, architectural judgment calls, and every remote action (`git push`, `gh pr merge/close`, cutting releases).

Taking all four engineering lessons from the experiment, I packaged this workflow into a new [**`local-qwen`**](https://github.com/akitaonrails/my-skills/tree/master/local-qwen) skill inside my `my-skills` repository (documented in [`docs/local-qwen-orchestration.md`](https://github.com/akitaonrails/my-skills/blob/master/docs/local-qwen-orchestration.md)), which I plan to start using on my daily maintenance batches. It acts as a composable execution modifier you prepend to any normal prompt in Claude Code (`/local-qwen ...`), Codex (`$local-qwen ...`), or Antigravity (`use local-qwen: ...`), backed by four guards in `delegate_qwen.py` (pure Python stdlib):

1. **1-second preflight with transparent fallback (`--preflight`):** pings `http://127.0.0.1:8080/v1/models` without waking sleeping models; if the 5090 container is stopped or I am working from a laptop away from my desk, the orchestrator runs everything directly without missing a beat.
2. **Isolated OpenCode (`--standalone --archived --auto`) with `mcp: {}`:** bypasses the global daemon loaded with heavy Ghidra, Godot, and `ai-memory` MCP schemas, slashing Qwen 4's cold system prompt from **`19,025` down to `~3,500` tokens**, disabling web/subagent tools inside the worker, and keeping scripted runs out of interactive session history.
3. **Single-slot GPU serialization via `fcntl.flock`:** because `llama-server` on the RTX 5090 runs `--parallel 1` to fit the full **380K context window** inside 32 GB of VRAM (`reasoning-budget = 12288`), the file lock enforces strictly one Work Order at a time so workers never evict each other's prefix cache.
4. **Out-of-repo secret-scrubbed logs plus `--resume-session`:** writes full NDJSON telemetry under `/tmp/local-qwen/` with regex redaction for API keys and tokens, returns a compact `< 2.2 KB` digest plus `git status` so Opus's context stays lean, and lets Opus resume Qwen 4's warm KV cache whenever `git show <sha>` review calls for deeper rework.

## Verdict: is this hybrid setup actually worth it today?

The short answer comes down entirely to **whether a capable GPU is already sitting under your desk**. If you are thinking about buying an RTX 5090 or building a pricey workstation purely to save $1.30 to $4.00 per batch of API tokens, forget it: the hardware payback math makes zero financial sense on token discounts alone, and stock commercial harnesses already cover most developers by routing easy subtasks to cheaper cloud models automatically.

On the other hand, if you **already own solid local hardware** (an RTX 5090, a 24 GB 4090/3090, or a 16 GB 5080 tuned with modern MoE loaders) and regularly bump into flat-rate subscription ceilings like Claude Max's 5-hour quota window or Codex limits while maintaining busy repositories, **selective hybrid orchestration finally pulls its weight**. Trading 3.5 extra minutes of unattended background test compilation for **33% to 65% less commercial quota burn** and a **26%+ leaner orchestrator context window** (dodging mid-batch auto-compaction slump), while shipping audited Rust commits at 1:1 quality, easily justified building the skill.

That pretty much sums up where local LLMs stand at the close of 2026: open-weight 35B/A3B models still lack the long-horizon executive brain to retire Claude Opus or GPT on hard judgment calls, yet they have graduated past benchmark toys. Pair one with a frontier model holding the blueprint and auditing every commit at the exit gate, and the local GPU on your desk can shoulder the heavy coding grind with zero babysitting.
