---
title: "Muse Glimmer 1.5: The New King of Local Open-Weight Models"
date: '2026-12-19T15:00:00-03:00'
slug: muse-glimmer-1-5-the-new-king-of-local-open-weight-models
translationKey: muse-glimmer-1-5-o-novo-topo-dos-open-weight-locais
description: "I tested Meta's Muse Glimmer 1.5 30B (Apache 2.0) on Basalt v0.10 on my RTX 5090: it scored 100.0/100 on benchmark-v3 in 30.7 min (2x faster than Qwen 4, 61% fewer tokens, and 9.5 GiB free VRAM)."
tags:
- llm-benchmarks
- local-models
- llms
- hardware
draft: false
---

Over the past few weeks, my entire open-weight LLM testing grind has revolved around one practical filter: models that actually run fast and comfortably inside my 32 GB **RTX 5090**, without turning my workstation into a sluggish swap box paging dozens of gigabytes out of system RAM. Under that bar, Thinking Machines Lab's [**Inkling 2 Mini**](/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/) held a strong runner-up spot (`94.3` on `benchmark-v3` in `34.1 min`, flying at `250 to 346 tok/s` with zero RAM offload) and stood out as arguably the safest bet for smaller cards like 16 GB GPUs or a 24 GB RTX 3090.

Right after that, in early December, [**Qwen4-35B-A3B** took the crown](/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/) with **`99.9 / 100`** across our 18 multi-language tasks at `~204 tok/s` on `llama.cpp`. Once we pushed Qwen 4 onto real-world projects, though, first during [my 48-hour *Streets of Rage 3* reverse-engineering run with REA](/en/2026/12/07/trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea/) and then in [our controlled A/B hybrid orchestration test on `ai-memory` tickets](/en/2026/12/15/orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it/), its ceiling showed up fast: its bounded code matches Opus, yet it drifts on long sessions and needs a frontier model holding its hand.

Qwen 4's reign on my desktop lasted all of fifteen days. After evaluating two major Western releases that dropped this week, I put Meta's newly released **Muse Glimmer 1.5** through the full gauntlet, and it just took over as the daily-driver local LLM on my RTX 5090.

## First up: Mistral 5 Nano, and why I held off testing it

Yesterday Europe's Mistral AI, partnering closely with NVIDIA's Nemotron Coalition, released open-weight previews for the [**Mistral 5**](https://mistral.ai/news/mistral-5) family, headlined by **Mistral 5 Nano Preview** ([`mistralai/NemoChonk-Nano-95B-A7B-Preview`](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)) alongside its larger `Mistral 5 Flash` (`422B-A24B`) sibling. On paper, Nano's spec sheet looks formidable: a hybrid MoE carrying **95.2 billion total parameters with 6.7B active** (72 sublayers mixing *Gated Delta Product* linear recurrence with *Dynamic Sparse Attention*, 512 MXFP4 experts per layer, built-in Pixtral vision, a native MoE MTP drafter, and a 1-million-token context window).

On published leaderboards, it pulls ahead of Qwen 4 on the AA Intelligence Index v5 (`35.7` vs. `24.7`), Terminal-Bench 4.1 (`32.8` vs. `21.2`), and especially cybersecurity tasks (`64.4` on the AA Cyber Index). Before pulling down nearly 60 GB of weights to run our suite, I ran the memory and engine math in our benchmark repo and decided to hold off benchmarking it on the RTX 5090 for two concrete reasons:

* **It blows right past 32 GB of VRAM:** even in native `MXFP4` (or `47.6 GB` at `Q3_K_M`), the full package with dense layers, MTP, and vision weighs **54 to 59 GiB**. Running that on a single 5090 brings back heavy host-memory expert tiering, pinning **35 to 40 GiB of DDR5 RAM** while keeping roughly 30% of the experts resident on the card.
* **Day-one local engine ports are still unfinished:** the right home for it on a 5090 will be Basalt ([PR `#3023`](https://github.com/jesdga95/basalt/pull/3023)), whose official pack at [`jesdga/Mistral-5-Nano-Preview-Basalt`](https://huggingface.co/jesdga/Mistral-5-Nano-Preview-Basalt) is still marked *"Coming soon"*. Early untuned single-5090 measurements on that open PR at 256K sit around **`75 to 100 tok/s`** decode (half of Qwen 4) and **`1,000 to 1,450 tok/s`** prefill (`~23 to 32 s` 32k TTFT versus Qwen 4's `5.1 s`) because offloaded experts cross PCIe on every chunk, while the brand-new [`llama.cpp` PR `#35028`](https://github.com/ggml-org/llama.cpp/pull/35028) port lacks adaptive VRAM expert hot-swapping.

Building moving forks today just to re-download 60 GB next week makes little sense. Once the official `.basalt` pack and prefill optimizations land in a tagged release, I will bring it back onto the bench.

## Enter Meta's Muse Glimmer 1.5: 30B dense under Apache 2.0

Just hours later, Meta dropped [**Muse Glimmer 1.5**](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-NVFP4) under a clean **Apache 2.0** license (ditching the awkward custom license clauses that used to bog down older Llama releases). While almost everyone else chased sprawling sparse MoEs with tiny 3B active slices, Meta went the other way for local workstations: a **29.6-billion-parameter (`30B`) dense multimodal Transformer** trained from the ground up with native *Quantization-Aware Training* (QAT) for **`NVFP4`**.

Four architectural choices in this release hit single-GPU coding agents right in the sweet spot:

* **All 30B weights active on every token + tiny KV cache up to 1M context:** every single parameter participates on every step (**10x more active weights** per token than Qwen 4's 3B slice). To fit a native **1-million-token context window** inside consumer VRAM without compressing global history into lossy recurrent states, 39 of its 52 layers use a `2,048`-token RoPE sliding window (a fixed `156 MiB` ring buffer) while **13 full global NoPE layers** (`16:1` GQA, 2 KV heads) retain exact history at just **`6.9 KiB/token` in `int8`** (`6.5 KiB/token` in `fp8`).
* **`DFlash-2` 16-token parallel block speculation:** alongside the base model, Meta shipped [`Muse-Glimmer-1.5-30B-NVFP4-assistant`](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-NVFP4-assistant), a 5-layer parallel block drafter that proposes **16 tokens in one shot** (`--spec 16`), averaging `~6.2` accepted tokens per verification pass on Blackwell (`sm_120`) Tensor Cores.
* **Native image and video perception + 202k BPE tokenizer:** packs a 50-layer `1.8B` `ViT-G/14` encoder that digests both screenshots and video clips, paired with a 202k BPE vocabulary that encodes identical source files and prompts in **26.7% fewer tokens** than Qwen 4 (`31,039` vs. `42,370` tokens on our standard 32k prompt).
* **100% VRAM-resident single-file footprint:** the lossless [`jesdga/Muse-Glimmer-1.5-Basalt`](https://huggingface.co/jesdga/Muse-Glimmer-1.5-Basalt) pack bundles the `NVFP4` weights, `DFlash-2` drafter, and vision/video tower into **`17.98 GiB`** on disk, occupying just **`16.3 GiB` of VRAM** loaded (**zero host RAM offload** and zero `mmap` CPU Engram table).

On Meta's own evaluation table (`xhigh`), Glimmer 1.5 jumped to **`74.1%` on DeepSWE v1.1** (versus Qwen 4's `63.0%` and Inkling 2 Mini's `48.2%`) and **`34.9%` on Terminal-Bench 4.1** (edging out even 95B Mistral 5 Nano's `32.8%`) while burning half as many reasoning tokens. Time to see whether those claims survive our networkless sandbox.

## Brief methodology recap and the benchmark sweep

Since I already covered the plumbing of [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark) in earlier posts, one quick paragraph covers the setup: every model runs as a live coding agent inside **OpenCode**, locked inside a networkless `bubblewrap` (`bwrap --unshare-all`) container and graded by hidden test suites mounted strictly after the agent exits. Each contender climbs four rungs: **Speed Canary** (cold 4k/32k prompts + cached continuation), **Quality Canary** (3-turn log analyzer), **Hard Canary** (3x 4-turn financial reconciler with requirements buried inside a 64k-token transcript and 36 hidden tests), and **`benchmark-v3`** (18 adversarial tasks spanning Ruby, Go, Rust, and Python under a 900s cap with zero human nudges).

Running on **Basalt `v0.10-dev`** (compiled for CUDA 13.5 `sm_120` with `4.5 GiB` reserved for desktop apps), **Muse Glimmer 1.5** broke every single record we have ever logged on the RTX 5090:

| Model / Engine (RTX 5090, 131k ctx) | Decode (tok/s) | 32k Prefill (tok/s) | Cold 32k TTFT (cached) | RAM Offload | Min Free VRAM | Hard Canary (3x 64k) |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| **`Muse Glimmer 1.5 30B` (`NVFP4` + `DFlash-2`, Basalt `v0.10`)** | **297 to 343** (`437` peak) | **10,586** | **2.9 s** (`0.12 s`) | **0 GB** | **9.51 GiB** | **100 / 100 / 100** (**4.2 min**, `53.7k` tok) |
| **`Qwen4-35B-A3B` (`UD-IQ4_NL`, `llama.cpp` MTP)** | 198 to 239 | 8,300 | 5.1 s (`0.13 s`) | 11.5 GB `mmap` | 4.98 GiB | **100 / 100 / 100** (18.7 min, `204k` tok) |
| **Looped Qwen3.8 `IQ3_S` (`T=2`, Strata)** | 82 to 96 | 4,195 | 10.1 s | ~42 GB | >4.0 GiB | **100 / 100 / 100** (16.4 min, `69.9k` tok) |
| **Stock Qwen3.8 `IQ3_S` (Basalt `v0.5.7`)** | 223 to 231 | 8,200 | 5.2 s | ~42 GB | 4.35 GiB | 100 / 96* / 100 (9.1 min, `98k` tok) |
| **Inkling 2 Mini (`NVFP4-MX8`, Basalt `v0.5.7`)** | 250 to 346 | **15,577** | **2.1 s** | **0 GB** | 6.57 GiB | **100 / 100 / 100** (9.8 min, `162k` tok) |

Look at that 64k-context *Hard Canary* gap: Glimmer 1.5 swept all three runs (`4.1`, `4.5`, and `4.1` minutes) for a **4.2-minute average**, finishing **4.4x faster** than Qwen 4 (`18.7 min`) and **2.3x faster** than Inkling 2 Mini (`9.8 min`), all while leaving nearly **10 GiB of free VRAM** on the card!

Stepping up to the **18 multi-language tasks in `benchmark-v3`**, the separation got even wider:

![Consolidated benchmark-v3 scoreboard on the RTX 5090 comparing accuracy, total wall-clock duration, and output tokens across Muse Glimmer 1.5, Qwen4-35B-A3B, Qwen3.8, and Inkling 2 Mini](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/19/muse-glimmer-15/glimmer-v3-scoreboard-en.png)

> Across all 18 adversarial `benchmark-v3` tasks, Muse Glimmer 1.5 posted a rounded **`100.0 / 100`** (`99.96` exact mean, missing a single subtest across the entire suite) in half of Qwen 4's wall time (`30.7 min` vs. `63.0 min`) while emitting 61% fewer output tokens.

Lining up the decisive tasks where the top models actually diverge across the 18-problem suite (full JSON reports live in [`docs/results.md`](https://github.com/akitaonrails/llm-opensource-benchmark/blob/main/docs/results.md)):

| `benchmark-v3` Task (Scope) | **`Muse Glimmer 1.5 30B` (Basalt)** | **`Qwen4-35B-A3B` (`llama.cpp`)** | **Inkling 2 Mini (Basalt)** | What Happened in Practice |
| --- | ---: | ---: | ---: | --- |
| `01-debug-paginator` (Ruby) | **100.0** (**17 s** / `4.0k` tok) | **100.0** (314 s / `30.9k` tok) | **100.0** (18 s / `7.0k` tok) | Glimmer nailed the fix straight away, 18x faster than Qwen 4's long trace |
| `02-edge-csv` (Go) | **100.0** (**20 s** / `4.8k` tok) | **100.0** (41 s / `9.7k` tok) | 100.0* (900 s TO / `377.5k` tok) | Tight reasoning + Basalt's `--answer-room auto` dodged Inkling's truncation loop |
| `07-security-safebox` (Python) | **100.0** (**113 s** / `25.9k` tok) | **100.0** (306 s / `66.4k` tok) | 89.1 (32 s / `11.7k` tok) | Closed every sandbox escape in under two minutes, beating Qwen 4 by 2.7x |
| `10-latent-cve-restore` (Python) | **100.0** (**138 s** / `33.7k` tok) | **100.0** (697 s / `143.8k` tok) | 37.5 (13 s / `4.5k` tok) | Patched every latent CVE **5x faster** than Qwen 4 |
| `14-edge-semver` (Python) | **100.0** (**140 s** / `37.1k` tok) | **100.0** (626 s / `99.5k` tok) | **100.0** (796 s / `261.3k` tok) | Cleared the SemVer edge-case parser in 2.3 min versus >10 min on rivals |
| `16-repo-order-service` (**16 files**) | **`100.0`** (**94 s** / `25.6k` tok) | 98.3 (292 s / `67.3k` tok) | 98.3 (17 s / `7.3k` tok) | **First local model ever to sweep 59/59** (`11/11` cross-file inventory!) |
| `17-marketplace-app` (**37 files**) | **99.3** (**152 s** / `41.2k` tok) | **99.3** (691 s / `141.6k` tok) | 93.1 (118 s / `46.0k` tok) | `144/145` hidden tests in **2.5 min** (**4.55x faster** than Qwen 4's 11.5 min) |
| **Mean / Total (18 tasks, 0 nudges)** | **`100.0` (`99.96`) in 30.7 min** (`292k` tok) | **99.9 (`99.87`) in 63.0 min** (`747k` tok) | **94.3 in 34.1 min** (`772k` tok) | **17 of 18 perfect 100s**, zero timeouts, and fastest overall completion |

*(One quick footnote for fairness: the sole task where Glimmer logged more wall time than Qwen 4 was `08-perf-rangesum` at `837 s`, because the agent decided to run its own Python performance stress scripts inside the sandbox for `698 s` before turning in a clean `100.0`; actual GPU inference on that task took just `138.8 s`.)*

## What about long-horizon drift? Does Glimmer 1.5 fix Qwen 4's biggest weakness?

That was the exact question I cared about most. Across my last two Qwen 4 articles, I hammered home one warning: **high scores on short tasks flatter small active models**. Qwen 4 writes sharp bounded patches, yet falls apart once it has to hold cross-file state over dozens of turns, reprioritize mid-run, or survive long sessions without a frontier model steering the ship. How much of that does **Muse Glimmer 1.5** actually fix, and where does a 30B model still hit its ceiling?

![Long-horizon architectural comparison between Qwen4-35B-A3B and Muse Glimmer 1.5 showing the 3x to 4x longer pre-compaction runway and the boundary where frontier orchestrators still lead](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/19/muse-glimmer-15/glimmer-vs-qwen4-horizon-en.png)

Digging into the multi-file agent traces, Glimmer 1.5 buys roughly a **3x to 4x longer effective runway** before context drift sets in, driven by three concrete mechanisms:

1. **Killing `<think>` token bloat + a much wider effective context window:** Qwen 4's worst self-inflicted wound on long runs was verbal sprawl (`747k` output tokens across `v3` versus **Glimmer's `292k`, down 61%**, and **down 74%** on the Hard Canary). Stack concise reasoning chains on top of a **26.7% denser** BPE tokenizer and our live **`512K` `int8` KV cache** (roughly **~715K Qwen 4-equivalent tokens**, up from Qwen 4's `380K` `q4_0` KV), and sessions run nearly four times longer before hitting OpenCode's auto-compaction trigger. On the 37-file `17-marketplace-app`, Glimmer wrapped up in `41.2k` tokens and 2.5 minutes; Qwen 4 burned `141.6k` tokens over 11.5 minutes.
2. **30B dense weights with exact global attention vs. 3B active MoE with recurrent compression:** Qwen 4 activates just 3B weights per token and squeezes 30 of its 40 layers into fixed-size *Gated DeltaNet* recurrent states. Glimmer brings **all 30B dense parameters to bear on every token** while keeping **13 full global NoPE attention layers in `int8` KV** across all `512K` positions with zero lossy recurrent compression. That global cross-file recall showed up directly on the 16-file `16-repo-order-service`, where Glimmer caught the cross-module inventory invariant that tripped up every 3B-to-10B-active MoE to claim our benchmark's first-ever **`59/59` (`100.0`)**.
3. **4 concurrent batching slots (`max-running: 4`):** under Basalt `v0.10`, OpenCode's background title/compaction calls and parallel subagent queries share the dynamic KV pool concurrently without stalling behind a single `--parallel 1` slot.

Now for the sober reality check: **does that turn Glimmer 1.5 into a drop-in replacement for Claude Opus 5.5, GPT/Codex, or Gemini Pro as an autonomous end-to-end project manager? Still no.**

Running solo inside OpenCode, Glimmer 1.5 comfortably handles **medium-horizon sessions** where Qwen 4 already needed babysitting: 15-to-40-file feature implementations, multi-module refactors with iterative test loops, and sequences of 2 or 3 well-scoped tickets. Once you move up to open-ended 10-to-20-ticket maintainer sweeps (`pr-audit`, `iss-audit`, `security-audit`), hostile prompt-injection audits on untrusted external PRs, ambiguous product reprioritization, or multi-day reverse-engineering marathons, **executive planning still belongs to a frontier deep-thinking model**.

The best practical win lands right inside our [`local-qwen` hybrid orchestration workflow](/en/2026/12/15/orchestrating-with-claude-gpt-and-delegating-to-qwen-4-35b-is-it-worth-it/): I already pointed `delegate_qwen.py` on port `8080` at **Muse Glimmer 1.5**. That `+3.5-minute` wall-clock penalty we measured when delegating Rust loops to Qwen 4 evaporates when your local worker codes 2x to 4.5x faster, and Opus can now hand off coarser, multi-file Work Orders in a single pass.

## My live RTX 5090 setup (plus estimates for RTX 4090 / 3090)

Earlier today I retired `local/llamacpp:qwen4` from boot on my workstation and promoted `local/basalt:muse-glimmer-1.5` (a hardened Docker container running with zero external network route, a read-only root filesystem, `cap_drop: [ALL]`, and a `socat` loopback proxy on `127.0.0.1:8080`). In Basalt `v0.10-dev`, `"lazy": true` now works seamlessly alongside `"vision": "dynamic"` (images + FFmpeg video): the container idles at **0 MB of VRAM** at boot, wakes in ~3 to 6 seconds on the first request, and frees all GPU memory back to baseline after 30 idle minutes (`idle-unload: 1800`):

```json
{
  "version": 2,
  "server": { "host": "0.0.0.0", "port": 8080, "lazy": true },
  "engine": {
    "vram-reserve-mib": 4608,
    "fit-max-tokens": true,
    "answer-room": "auto"
  },
  "models": [
    {
      "model": "/packs/Muse-Glimmer-1.5-30B-NVFP4.basalt",
      "alias": "muse-glimmer-1.5-30b-nvfp4",
      "gpu": "0",
      "max-context": 524288,
      "kv": "int8",
      "spec": 16,
      "max-running": 4,
      "vision": "dynamic",
      "media-cache": true,
      "idle-unload": 1800
    }
  ]
}
```

Even fully loaded with a **512K context window** (`~715K` Qwen 4-equivalent tokens) across 4 active slots, this preset leaves **~9.1 to 9.7 GiB of free VRAM** for my Linux desktop with zero host-RAM offload.

![Practical hardware guide comparing recommended Muse Glimmer 1.5, Qwen 4, and Inkling 2 Mini setups across RTX 5090, RTX 4090/3090, 16 GB GPUs, and AMD Strix Halo](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/19/muse-glimmer-15/glimmer-gpu-tiers-en.png)

If you are running different cards at home, since I only have the 5090 and Strix Halo on my bench, here is my **architectural estimate** extrapolated from the exact measured memory footprints:

* **RTX 4090 and RTX 3090 (24 GB):** because Basalt's W4A4 `NVFP4` kernels require 50-series Blackwell Tensor Cores (`sm_120`), the clean path on Ada and Ampere cards is **mainline `llama.cpp`** ([PR `#35153`](https://github.com/ggml-org/llama.cpp/pull/35153)) running the official GGUFs ([`meta-models/Muse-Glimmer-1.5-30B-GGUF`](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF) or [`unsloth/Muse-Glimmer-1.5-30B-GGUF`](https://huggingface.co/unsloth/Muse-Glimmer-1.5-30B-GGUF)). Pairing **`Q4_K` / `UD-IQ4_XS` (`~15.7 GB`)** with the **`dflash` block drafter (`~1.9 GB`, `--spec-type draft-dflash --spec-draft-n-max 15`)** comes out to **`~17.6 GB`**, fitting **100% inside 24 GB of VRAM** with zero RAM offload and leaving `~6.4 GB` for **`131K to 262K` context** (keep the `1.7 GB` `mmproj` on CPU via `--no-mmproj-offload` if the card also drives your monitors).
* **16 GB GPUs (RTX 5080, 4080, 4060 Ti) and AMD Strix Halo:** on 16 GB cards, you will either want a 3-bit dynamic GGUF of Glimmer (`~12 GB`) or **Inkling 2 Mini**, which remains super snappy in that envelope without squeezing VRAM. Over on my **AMD Strix Halo** (`gfx1151` ROCm), `Qwen4-35B-A3B UD-IQ4_NL` stays on duty as my tested ROCm leader (`45 to 65 tok/s`, `37.6 GiB` free VRAM) until I put `llama.cpp`'s ROCm/HIP `dflash` path through its paces.

## Conclusion: breaking the Chinese monopoly on local Open Weights

Stepping back from the benchmark tables, the best news in this release goes beyond raw tokens per second: **it is genuinely healthy to see top-tier open-weight models breaking out of a Chinese monopoly**. For the better part of the past eighteen months, if you wanted serious local coding performance under a permissive open-weight license, virtually every competitive release came out of China (Qwen, DeepSeek, GLM, Kimi), while Western labs either locked everything behind metered APIs or tossed out lagging weights tied up in fussy custom licenses.

Over the past few weeks, that dynamic finally cracked open across several fronts at once:

* Amazon surprised everyone by releasing open weights for [**Amazon Ergo-1.0**](https://huggingface.co/Amazon-FMR/Ergo) built specifically for software engineering agents (we skipped testing it locally strictly because Amazon has only shipped the massive **1.1-trillion-parameter** flagship MoE with 55B active parameters, weighing `626 GB` in `MXFP4` up to `2.22 TB` in `BF16`, with no smaller *Mini* or *Nano* sibling for single-GPU desktops yet).
* In the US, Thinking Machines Lab shipped **Inkling 2 Mini**, giving smaller GPUs a legitimately fast zero-offload coding model.
* In Europe, Mistral put serious engineering muscle into **Mistral 5 Nano**, which goes straight onto my test queue as soon as local loaders finish tuning its expert tiering.
* And now **Meta** jumps right back to the top of the local food chain with **Muse Glimmer 1.5** under **Apache 2.0**, proving that a well-trained 30B dense model with 16-token block speculation can beat the best Chinese MoEs across accuracy, wall-clock speed, and VRAM headroom all at once.

More labs trading punches across different continents and architectures gives us better tools, lower costs, and zero lock-in to a single ecosystem. Here is hoping that momentum picks up even more steam throughout 2027!
