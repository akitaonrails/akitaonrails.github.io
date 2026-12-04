---
title: "LLM Open Source Benchmark: Qwen 4 35B, the New Champion"
date: '2026-12-04T09:00:00-03:00'
slug: llm-open-source-benchmark-qwen-4-35b-the-new-champion
translationKey: llm-open-source-benchmark-qwen-4-35b-o-novo-campeao
description: "I tested Qwen4-35B-A3B on an RTX 5090 and Strix Halo comparing llama.cpp against Strata v0.2.26 (plus Basalt on Qwen3.8 and Inkling 2 Mini): 99.9/100 on v3 and an end-to-end win for llama.cpp."
tags:
- llm-benchmarks
- local-models
- llms
- hardware
draft: false
---

Over the past two months I have been documenting my hunt for the best open-weight model to run locally on consumer hardware. I kicked things off in October with the [open-source verdict in LLM Benchmark v4](/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/) and followed up right away with [dedicated home-hardware benchmarks](/en/2026/10/27/llm-benchmark-best-open-source-llms-for-home-hardware/), where **Qwen3.8 Flash-Next** (`IQ3_S`) served on **Basalt** became my daily driver on my **RTX 5090**.

Last week I put [**Inkling 2 Mini** head-to-head against Qwen3.8 Flash-Next](/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/). Thinking Machines Lab's model proved to be a great pick for smaller GPUs or RAM-constrained boxes, landing a solid second place (`94.3` versus Qwen3.8's `98.4` across the 18 adversarial tasks in `benchmark-v3`). Earlier this week I also tested the experimental **Looped Qwen3.8 Flash-Next** adapter (`IQ3_S` at `T=2` on Strata), which nudged the score up to `99.3` while cutting output tokens by 59%.

Today the Qwen team finally dropped the heavyweight everyone was waiting for: [**Qwen4-35B-A3B**](https://huggingface.co/Qwen/Qwen4-35B-A3B) under **Apache 2.0**, accompanied on day zero by dynamic quantizations and a [full local guide from Unsloth](https://unsloth.ai/docs/models/qwen4). Since Qwen3.8 Flash-Next was still wearing the belt as of last night, I cleared the bench and ran the full [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark) suite across both my **RTX 5090** and my **AMD Strix Halo** to see how the new generation stacks up.

## What changed inside Qwen4-35B-A3B's architecture

On paper, stepping down from **Qwen3.8 Flash-Next's** 125 billion total parameters to a model named **35B-A3B** might look like a size downgrade. In practice, Alibaba redesigned where every billion parameters lives:

* **Lean 35B MoE with 3B active:** 40 layers arranged as 10 blocks of `3 × Gated DeltaNet + 1 × Qwen Sparse Attention`, with **256 experts** (8 routed + 1 shared active per token), native multimodal inputs (text, image, and video), and a native **1-million-token context window** (`1,048,576`).
* **20B Engram split away from the MoE:** the model adds a **20-billion-parameter** *Per-Layer N-gram Embedding* table (10 million bigrams and trigrams at layer 2). Because that table is just a direct token lookup rather than matrix math on the GPU, the entire 20B block can sit `mmap`-mapped on CPU or NVMe SSD at zero VRAM cost.
* **2B MTP head baked right into the GGUF:** for *Multi-Token Prediction* speculative decoding, every Qwen 4 GGUF embeds its ~2B MTP layer inside the main model file (`0.59 GB` in `Q5_K` on 4-bit quants), getting rid of separate draft files altogether.

![Official Qwen4-35B-A3B benchmark chart comparing results against Qwen3.8-Flash-Next, Qwen3.8-27B, and Inkling 2 Mini across software engineering and reasoning tasks](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/04/qwen-4-35b/qwen4-official-benchmarks.png)

Look at Alibaba's official chart above, which lines up the exact four models I have been tracking: on **DeepSWE v1.1**, Qwen4-35B-A3B clears both Inkling 2 Mini (`48.2`) and the 125B Qwen3.8-Flash-Next (`58.7`) at **`61.8`**, while also pulling ahead on **NL2Repo** (`51.7` vs `48.1`) and **AutomationBench-AA** (`57.9` vs `55.9`).

## Why plain `llama.cpp` is already enough (no Strata or Basalt needed)

Anyone who read my earlier posts remembers the hoops we had to jump through to get fast speeds out of **Qwen3.8 Flash-Next** on a 32 GB RTX 5090. Because a 125B MoE in `IQ3_S` blows right past 32 GB of VRAM, I needed specialized engines like **Strata** and **Basalt** (plus custom `.basalt` pack conversions) just to park cold experts in **~42 GB of system RAM** without tanking throughput.

With **Qwen4-35B-A3B**, that whole headache disappears. I started straight on **mainline `llama.cpp`** (`1.1.0-dev`, built for CUDA 13 `sm_120`) while Basalt (`v0.6.2`, PR `#1242`) only had early prep scaffolding, and right afterward I benchmarked the newly released **Strata `v0.2.26`** (which shipped official Qwen 4 support a few hours later) to settle the score between the engines.

> With Qwen4-35B-A3B in 4-bit (`UD-IQ4_NL`), 100% of the MoE experts and the MTP head fit inside an RTX 5090's 32 GB VRAM, making complex RAM expert offloading unnecessary.

Look at the measured telemetry from my workstation showing how Unsloth's two-shard **`UD-IQ4_NL`** dynamic quant (`33.1 GB` total, `0.0474` KLD, and `1.000` on 128K RULER) fits the RTX 5090 like a glove:

* **Shard 1 (`21.58 GB`) 100% in VRAM:** loads all 35B main MoE weights plus the 2B MTP head straight onto the GPU with **zero MoE layers offloaded to system RAM**.
* **Tiny KV cache at 131k context:** because 30 out of 40 layers use linear *Gated DeltaNet* attention (constant-size recurrent state) and only 10 layers use *Sparse Attention* with 2 KV heads, allocating a full `131,072`-token `q8_0` KV cache (`-np 1`) takes under 1 GiB! Across the entire run, GPU memory settled at **`27,190 MiB` used**, leaving **`4.98 GiB` of free VRAM** for Hyprland, my browser, and desktop apps.
* **Shard 2 (`11.52 GB`) via lazy `mmap` on CPU/NVMe:** holds only the 20B Engram table (`per_layer_token_embd`). With `--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU`, `llama-server` cold-started in **5.6 seconds** (one brief `6.0 GB/s` NVMe read burst to load Shard 1 onto the GPU) and touched under 2 GiB of system RAM, freeing up the **~42 GB of RAM** that Qwen3.8 `IQ3_S` used to lock down under Basalt.
* **Built-in MTP + Preserved Thinking:** with `--spec-type draft-mtp --spec-draft-n-max 2`, draft token acceptance stayed between **59% and 78.5%** (`2.17` to `2.47` tokens accepted per step). On top of that, `llama-server` automatically enables `--reasoning-preserve` for Qwen 4's chat template, retaining `<think>` blocks across multi-step OpenCode tool calls and holding a **98.8% to 99.9% KV prefix cache hit rate** (**`0.13 s`** time to first token on cached 32k follow-ups!).

If you want to run the exact same setup on an RTX 5090 (or swap to `UD-IQ4_XS` on 24 GB cards and `UD-IQ3_XXS` on 16 to 18 GB GPUs), here is the `llama-server` invocation from my bench:

```bash
llama-server \
  -m /path/to/Qwen4-35B-A3B-UD-IQ4_NL-00001-of-00002.gguf \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  -ngl 999 -fa on --jinja -np 1 \
  -c 131072 -ctk q8_0 -ctv q8_0 \
  --load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --host 127.0.0.1 --port 18082
```

Watch out for two practical quirks in that setup: pass `-np 1` explicitly so `llama-server` gives the full 131k context to your coding agent instead of splitting it across auto-parallel slots, and avoid sending a bare `reasoning_effort: "off"` in JSON without switching to non-thinking sampling parameters (the current Jinja template throws an HTTP 500 when given that flag alone).

## Speed and Canary Results on the RTX 5090

Across the *speed canary* (cold 4k and 32k prompts plus cached 32k follow-ups) and the *hard canary* (a 4-turn OpenCode session on a payment reconciler with 36 hidden tests and rule reversals buried inside a 64k-token transcript), stock `llama.cpp` immediately put Qwen 4 neck-and-neck in interactive speed with Qwen3.8 on Basalt:

| Model / Engine (RTX 5090) | Decode (tok/s) | 32k Prefill (tok/s) | Cold 32k TTFT | System RAM | Min Free VRAM | Hard Canary (3 runs) |
|---|---:|---:|---:|---:|---:|---|
| **`Qwen4-35B-A3B UD-IQ4_NL` (`llama.cpp`)** | **198 to 239** | **8,300** | **5.1 s** (`0.13 s` cached) | **11.5 GB `mmap`** (0 MoE) | **4.98 GiB** | **100 / 100 / 100** (avg 18.7 min) |
| **Qwen3.8 `IQ3_S` (Basalt `v0.2.1`)** | 223 to 231 | 8,200 | 5.2 s | ~42 GB (MoE offload) | 4.35 GiB | 100 / 96* / 100 (avg 9.1 min) |
| **Looped Qwen3.8 `IQ3_S` (`T=2`, Strata)** | 82 to 96 | 4,195 | 10.1 s | ~42 GB (MoE offload) | >4.0 GiB | **100 / 100 / 100** (avg 16.4 min) |
| **Inkling 2 Mini `NVFP4-MX8` (Basalt `v0.5.7`)** | **250 to 346** | **15,577** | **2.1 s** | **0 GB** | **6.57 GiB** | **100 / 100 / 100** (avg 9.8 min) |

*\* All 36 hidden tests passed on Qwen3.8 `IQ3_S` run 2; the 4 lost points came from the old `ps aux` sandbox false alarm.*

On the *hard canary*, Qwen 4 swept **36 of 36 hidden tests** across all three runs (`14.5`, `19.3`, and `22.2` minutes). It spent roughly twice the wall time of Qwen3.8 `IQ3_S` on that specific canary because it wrote far more thorough explicit reasoning (`204k` average output tokens versus `~98k` on Qwen3.8), a habit that paid off handsomely once we moved to the heavy suite.

### What about the AMD Strix Halo? A clean sweep on ROCm too

Up until yesterday, running local models on the **AMD Strix Halo** (64 GB dedicated VRAM carveout + 31 GB GTT over LPDDR5X) meant picking your poison: **Inkling 2 Mini** read 32k prompts in `51.1 s` yet crawled at `13.8 to 24.8 tok/s` during generation because its 3x looped middle layers choked memory bandwidth; **Qwen3.8 `IQ3_S`** decoded at `47 to 51 tok/s` yet took a painful `125.4 s` on cold 32k prefill; and 4-bit **Qwen3.8 `UD-Q4_K_XL`** drained VRAM to zero and locked up the box completely.

Built on mainline `llama.cpp` with ROCm 7.2.1 (`-DGGML_HIP=ON -DAMDGPU_TARGETS="gfx1151"`), **Qwen4-35B-A3B (`UD-IQ4_NL`)** ended that trade-off and took first place outright on the Strix Halo as well:

| Model / Engine (Strix Halo) | Decode (tok/s) | 32k Prefill (tok/s) | Cold 32k TTFT | Min Free VRAM | Quality Canary |
|---|---:|---:|---:|---:|---|
| **`Qwen4-35B-A3B UD-IQ4_NL` (`llama.cpp` ROCm `draft-mtp`)** | **44.9 to 65.2** (`~34` @ 101k) | **974** (`1,157` @ 4k) | **43.5 s** (`0.25 s` cached) | **37.6 GiB** | **100** (38.1 min, up to 101k ctx) |
| **Qwen3.8 `Q2_0` (Strata HIP)** | 55 to 65 | 371 | 114.1 s | 22.1 GiB | 100 |
| **Qwen3.8 `IQ3_XXS` (Strata HIP)** | 50 to 57 | 347 | 122.0 s | ~12 GiB | 100 |
| **Qwen3.8 `IQ3_S` (Strata HIP)** | 47 to 51 | 338 | 125.4 s | 5.4 GiB | 100 |
| **Inkling 2 Mini `SQ-20` (Strata `0.1.67` HIP)** | 13.8 to 24.8 | 642 | 51.1 s | **41.9 GiB** | **100** (6.2 min) |
| **Qwen3.8 `UD-Q4_K_XL` (Strata HIP)** | 17 (4k only) | 137 | hung machine | 0 GiB | crashed |

Look at how big a jump that is on AMD's APU: running in **4.5-bit precision (`UD-IQ4_NL`)**, Qwen 4 used just `26.7 GiB` of the 64 GiB VRAM pool (**37.6 GiB free VRAM** and **28.0 GiB free system RAM** with the 20B Engram in host memory), prefilled 32k prompts **2.9x faster** than Qwen3.8 `IQ3_S` (`43.5 s` vs `125.4 s`, beating Inkling 2 Mini's `51.1 s` too and dropping to **`0.25 s`** on cached turns), and matched 2-bit `Q2_0`'s peak decode speed (`65.2 tok/s` at 4k, `47.2 tok/s` at 32k, and holding **`~33 to 35 tok/s` even out at 101k context**!). Built-in MTP drafting (`--spec-type draft-mtp --spec-draft-n-max 2`) alone added **`+40.5%` decode throughput** on ROCm (`62.9 tok/s` vs `44.8 tok/s` without drafting).

One practical note if you run this on Strix Halo (`gfx1151`): pass `HSA_OVERRIDE_GFX_VERSION=11.5.1`, `GGML_HIP_NO_VMM=1`, `-ctkd q8_0 -ctvd q8_0`, and switch from `mmap` to direct I/O (**`-lm dio`**) to avoid GTT `mmap` lockups on AMD's unified memory architecture.

## Qwen 4 Engine Shoot-Out: `llama.cpp` vs `Strata v0.2.26`

A few hours after my initial runs, [**Strata `v0.2.26`**](https://github.com/Niko1221/Strata/releases/tag/v0.2.26) (`strata-q4-lite` `0.1.74`) dropped with dedicated Qwen 4 support and custom packs ([`strata-engine/Qwen4-35B-A3B-Strata`](https://huggingface.co/strata-engine/Qwen4-35B-A3B-Strata)). I pulled the matching 100%-VRAM-resident `Balanced.strata` pack (`22.64 GB` at `4.85 bpw` QAT + `PLE-Q4.gguf` at `11.52 GB` + `MTP.strata` at `0.38 GB`, `--kv int8 --spec 2`) and ran the exact same benchmarks across both machines to see whether a specialized engine would outrun `llama.cpp`.

Instead, **mainline `llama.cpp`** beat Strata decisively across almost every metric:

| Metric (`Qwen4-35B-A3B`) | `llama.cpp` (RTX 5090) | `Strata v0.2.26` (RTX 5090) | `llama.cpp` ROCm (Strix Halo) | `Strata v0.2.26` HIP (Strix Halo) |
|---|---:|---:|---:|---:|
| **Format / GPU Weights** | `UD-IQ4_NL` (`21.58 GB`) | `Balanced.strata` (`22.64 GB`) | `UD-IQ4_NL` (`21.58 GB`) | `Balanced.strata` (`22.64 GB`) |
| **Decode (tok/s)** | **198 to 239** | 112 to 162 | **44.9 to 65.2** (`~34` @ 101k) | 43.2 to 44.3 (**43.1** @ 108k) |
| **32k Prefill (tok/s)** | **8,300** (2.9x faster) | 2,845 | **974** (2.3x faster) | 421 |
| **Cold 32k TTFT** | **5.1 s** | 14.9 s | **43.5 s** | 100.5 s |
| **Cached `append-32k` TTFT** | **0.13 s** | 15.5 s (full re-prefill) | **0.25 s** | 101.7 s (full re-prefill) |
| **Min Free VRAM** | **4.98 GiB** | 4.42 GiB | **37.6 GiB** | 33.9 GiB |
| **Quality Canary (3 turns)** | **100** (**3.9 min**) | **100** (10.1 min) | **100** (**38.1 min**) | **100** (55.7 min) |
| **Hard Canary (4 turns, 3x)** | **100 / 100 / 100** (**18.7 min**) | 100 / 96.1 / 100 (32.1 min) | n/a | n/a |
| **Vision Support (`mmproj`)** | **Yes (`mmproj-BF16.gguf`)** | Disabled in `0.2.26` | **Yes** | Disabled in `0.2.26` |

Digging into the per-request logs exposed four concrete technical reasons behind `llama.cpp`'s **1.5x to 2.9x** lead today:

1. **LCP rollback prefix caching vs. strict append-only continuation:** this is the biggest dealbreaker for real coding agents like OpenCode. `strata-q4-lite` `0.1.74` ignores `--conversation-cache-mib` and only reuses its KV/GDNA slot when the next prompt appends verbatim to the exact end of the prior turn; every time OpenCode fires a parallel `small_model` call (for session titles or compaction), Strata wipes its slot (`cache_n = 0`) and re-prefills tens of thousands of tokens from scratch (**6 to 15 full resets per session**, burning `~2.5 min` extra on the 5090 quality canary and `~22.6 min` extra on Strix Halo!). Mainline `llama.cpp`'s LCP checkpoint cache rolled back cleanly to all `83,777` shared tokens with **zero full re-prefills**.
2. **Much faster prompt-reading kernels:** on the RTX 5090, `llama.cpp` read 32k prompts **2.9x faster** (`8,300` vs `2,845 tok/s`); on the Strix Halo, it ran **2.3x faster** (`974` vs `421 tok/s`).
3. **Working speculative MTP on ROCm:** event timestamps on the Strix Halo showed `strata-q4-lite` `hip-halo` emitting strictly one token every `22.5 ms` (`44.3 tok/s`) even with `MTP.strata` loaded, whereas `llama.cpp`'s `draft-mtp` verified multi-token batches for `+40.5%` throughput (`65.2 tok/s` at 4k). Strata's lone bright spot on Strix Halo was its `int8` KV decode holding flat at `43.1 tok/s` out at **108K context**, where `llama.cpp` tapered to `~33 to 35 tok/s`.
4. **Long-context stability and feature parity:** on run 2 of the 5090 *hard canary*, Strata crossed `113.7k` tokens on Turn 1, triggered OpenCode auto-compaction, and dropped two assertions on the buried `house_*` account rule (`96.1` across a `32.1 min` average vs `100 / 100 / 100` in `18.7 min` on `llama.cpp`). Standalone `.strata` builds in `v0.2.26` also ship with vision disabled (`STRATA_BUILD_FLAG_READY["vision"] = False`) and require juggling three separate files plus an extracted tokenizer folder. *(Note that [`.basalt` packs for Qwen 4](https://huggingface.co/jesdga/Qwen4-35B-A3B-Basalt) have started showing up on Hugging Face; once Basalt ships a Qwen 4 engine release with working LCP prefix caching, I will put it on the bench too.)*

### Where Strata actually makes sense: RTX 5080, 40-Series, and 30-Series GPUs

It is worth spelling out the architectural reason behind those numbers: **Strata lost on my RTX 5090 precisely because 4-bit Qwen 4 already fits 100% inside 32 GB of VRAM**. Right in the 5090 `strata-q4-lite` startup log you can see `18640 of 18640 MiB of experts on the card (100.0%), 0 in pinned host memory`: Strata's core advantage sat completely idle, leaving only its younger kernels and missing prefix rollback exposed.

If you are running a card with **under 24 GB of VRAM**, such as an **RTX 5080 (16 GB)**, **RTX 5070 (12 GB)**, **RTX 40-series** cards (4060 Ti, 4070, 4080), or **RTX 30-series** workhorses (like the **12 GB RTX 3060**, 3080, or even a **24 GB RTX 3090 / 4090** aiming to run the `28.08 GB` `Ultra` pack), the trade-off flips:

* **STRP profile-ranked experts + pinned host RAM:** `Balanced.strata` splits the fixed `2.77 GiB` trunk away from `18.20 GiB` of experts broken into `9,320` chunks ranked by activation frequency. On a **12 GB or 16 GB GPU** (Strata `0.2.26` ships CUDA 12.9 builds covering Pascal, Ampere 30-series, Ada 40-series, and Blackwell 50-series, already verified on RTX 3060, 3090, 4090, and 5070), you do not have to drop down to a degraded 2-bit quant (`Compact.strata` at `11.49 GB` drops BF16 top-1 word agreement from `96.8%` to `89.3%`): Strata parks the hottest experts in VRAM and streams only the cold tail from system RAM over PCIe.
* **Live elastic VRAM management:** as a session grows toward 128K or 512K tokens, `q4lite elastic` dynamically evicts cold expert chunks from VRAM in 20-chunk steps to hand space over to the growing KV cache without crashing with OOM, whereas `llama.cpp`'s layer placement (`-ngl` / `-ot`) is static at startup.
* **The practical caveat for coding agents:** for single-stream chat on those 12 to 24 GB cards, Strata `v0.2.26` is very convenient to install and run; for multi-call coding agents like OpenCode that interleave background `small_model` requests, `cache_n = 0` resets will still hurt wall time until Strata enables `--conversation-cache-mib` in `q4-lite`, so on an RTX 5080 or 30/40-series card it is worth testing Strata `Balanced` side-by-side against `llama.cpp` running `UD-IQ4_XS` (24 GB) or `UD-IQ3_XXS` (16 GB).

## The real tiebreaker: `benchmark-v3` (18 multi-language tasks)

Since every contender saturates the *hard canary*, I ran all **18 adversarial tasks** from `benchmark-v3` (Ruby, Go, Rust, and Python inside a networkless `bubblewrap` sandbox, zero nudges, and a hard 900-second cap per task). **Qwen4-35B-A3B (`UD-IQ4_NL`)** posted the highest score I have ever recorded from a local model:

| Consolidated Metric (`benchmark-v3` on 5090) | **`Qwen4-35B-A3B` (`UD-IQ4_NL`, `llama.cpp`)** | Looped Qwen3.8 (`IQ3_S` `T=2`, Strata) | Stock Qwen3.8 (`IQ3_S`, Basalt) | Inkling 2 Mini (`NVFP4-MX8`, Basalt) |
|---|---:|---:|---:|---:|
| **Final Mean Score (18 tasks)** | **`99.9` / 100** | **99.3** / 100 | **98.4** / 100 | **94.3** / 100 |
| **Perfect 100.0 Scores** | **16 of 18** | 15 of 18 | 15 of 18 | 13 of 18 |
| **900 s Timeouts** | **0** | **0** | 2 | 1 |
| **Total Wall Time** | **63.0 min** | 56.1 min | 76.3 min | **34.1 min** |
| **Total Output Tokens** | 747.1k | **277.0k** | 679.7k | 771.5k |

> Across 18 multi-language projects and challenges graded by hidden adversarial test suites, Qwen4-35B-A3B missed literally 2 individual subtests in the entire run.

Inspecting the specific tasks where the other models stumbled or hit the 15-minute ceiling makes it obvious how Qwen 4 climbed to **`99.9`**:

| Task (Language) | **`Qwen4-35B-A3B` (`llama.cpp`)** | Looped Qwen3.8 (`T=2`) | Stock Qwen3.8 (`IQ3_S`) | Inkling 2 Mini | What separated them |
|---|---:|---:|---:|---:|---|
| `02-edge-csv` (Go) | **100.0** (41 s) | **100.0** (64 s) | **100.0** (101 s) | 100.0* (900 s TO) | Qwen 4 cleared tricky Go CSV edge cases in 41 seconds with zero looping |
| `07-security-safebox` (Python) | **100.0** (306 s) | 89.1 (200 s) | **100.0** (243 s) | 89.1 (32 s) | Closed every sandbox escape where both Looped Qwen3.8 and Inkling left gaps |
| `08-perf-rangesum` (Python) | **100.0** (31 s) | **100.0** (131 s) | 100.0* (900 s TO) | **100.0** (4 s) | Finished in 31 s on a task where Stock Qwen3.8 burned all 15 minutes |
| `10-latent-cve-restore` (Python) | **100.0** (697 s) | **100.0** (202 s) | 75.0 (213 s) | 37.5 (13 s) | Caught every latent CVE where Stock Qwen3.8 stopped at 75 and Inkling at 37.5 |
| `15-observation-median` (Python) | **100.0** (23 s) | **100.0** (48 s) | **100.0** (71 s) | 78.7 (66 s) | Nailed the full algorithm on the first pass in 23 seconds |
| `16-repo-order-service` (16 files) | **98.3** (292 s) | **98.3** (303 s) | **98.3** (221 s) | **98.3** (17 s) | Passed 58 of 59 hidden tests (missed 1 inventory subtest) |
| `17-marketplace-app` (37 files) | **99.3** (691 s) | **99.3** (762 s) | 98.6 (498 s) | 93.1 (118 s) | Passed **144 of 145** hidden tests (beating Claude Opus 4.6's 95.2 baseline) |
| `18-resolver-backtrack` (Python) | **100.0** (57 s) | **100.0** (524 s) | 100.0* (900 s TO) | **100.0** (16 s) | Solved the backtracking resolver in under a minute vs Stock Qwen3.8's 900 s timeout |

Notice how **Qwen4-35B-A3B** combined strengths that previously forced you to pick between two different models: it kept Stock Qwen3.8's **100.0** on `07-security-safebox`, matched Looped Qwen3.8's **100.0** on `10-latent-cve-restore` and **99.3** (`144/145`) on the 37-file `17-marketplace-app`, eliminated Stock Qwen3.8's two 15-minute timeouts, and wrapped up the whole suite **17% faster** (`63.0 min` vs `76.3 min`), all while running in **4-bit precision (`UD-IQ4_NL`)** on a plain `llama.cpp` binary instead of squeezing 125B down into 3-bit (`IQ3_S`).

## Is it really close to GPT-6 Luna? Cross-checking against my benchmarks

Right as the first public numbers landed this morning, [this Artificial Analysis chart started making the rounds on X](https://x.com/Youssofal_/status/2128684162462937383) showing **Qwen4 35B A3B** at **`25` points** on the *Intelligence Index v5.0.2*, beating both Inkling 2 Mini (`20`) and Qwen3.8 27B (`20`) by 5 points and sitting just 3 points shy of **GPT-6 Luna** (`28`):

![Artificial Analysis Intelligence Index v5.0.2 chart showing Qwen4 35B A3B at 25 points, right behind Mistral Large 4 (26) and GPT-6 Luna (28), and ahead of Inkling 2 Mini (20) and Qwen3.8 27B (20)](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/04/qwen-4-35b/artificial-analysis-qwen4-vs-luna.jpg)

First, keep in mind why both GPT-6 Luna (OpenAI's ultra-cheap $0.10/$0.50 mini tier) and Qwen4 35B land in that 25-to-28 band on that chart. Artificial Analysis's composite index blends nine evaluations weighted heavily toward encyclopedic trivia and PhD-level science (`AA-Omniscience`, `HLE-Diamond`, `CritPt v2`, and `GDP.pdf`), where smaller parameter budgets always drop points on obscure memorized facts. Notice that on that exact same chart, DeepSeek V4.1 Flash (`32`) and MiMo-V2.6-Pro (`30`) both rank *above* GPT-6 Luna.

When we cross-check that claim against the full history of my [llm-coding-benchmark](https://github.com/akitaonrails/llm-coding-benchmark), the picture for real software engineering splits into two clear takeaways:

* **On well-scoped coding and greenfield apps (`v3` and `v5`), the tie is already real:** across the two anchor tasks of the `v3` ecosystem sweep (`17-marketplace-app` + `18-resolver-backtrack`), Luna (`xHigh`) scored **`99.7`** and Qwen4-35B-A3B running locally on my 5090 just scored **`99.65`** (`99.3` + `100.0`). In [Benchmark v5](/en/2026/11/20/llm-benchmark-v5-how-much-does-it-cost-to-be-competent-enough/), GPT-6 Luna cleared every gate with zero nudges for $0.15 by writing a lean, minimal-viable Rails app (~320 lines in `app/` and 143 lines of tests), the exact bracket where Qwen 4 35B thrives.
* **On unprompted sabotage vigilance (`v4`), GPT-6 Luna still punches way above its weight:** in the [combined Benchmark v4 standings](/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/) (7 sprints on a growing Rails app with 14 silent sabotages injected between turns), GPT-6 Luna in Codex scored **`95.5 / 100`** (catching 13 of 14 traps unprompted), beating Claude Sonnet 5 (`91.0`), GPT-6 Sol (`91.0`), DeepSeek V4.1 Flash (`92.5`), and Qwen3.8 Flash-Next (`91.0` on my 5090 and `92.5` on a B300, while dense Qwen3.8-27B stalled at `80.5`). I have yet to run the 7-sprint `v4` gauntlet on Qwen4-35B-A3B, though its jump from `75.0` to **`100.0`** on `10-latent-cve-restore` (while keeping `100.0` on `07-security-safebox`) strongly points to it clearing Qwen3.8's `91.0` and landing squarely in **Tier A (~92 to 95)**, right on Luna's heels at zero API cost on my own GPU.

## Master table: all loaders vs. all environments (and what to run)

After benchmarking **llama.cpp**, **Basalt**, and **Strata** across **Qwen4-35B-A3B**, **Qwen3.8 Flash-Next** (stock and *Looped*), and **Inkling 2 Mini** on my machines, here is the consolidated reference matrix comparing every loader and model across hardware environments:

| Hardware Environment | Loader / Engine | Model / Quantization | Decode (tok/s) | 32k TTFT (cold / cache) | VRAM + RAM Footprint | Quality (`v3` / Canary) | Verdict for This Setup |
|---|---|---|---:|---:|---|---|---|
| **RTX 5090 (32 GB) + NVMe / 32 GB+ RAM** | **Mainline `llama.cpp`** | **`Qwen4-35B-A3B` (`UD-IQ4_NL`)** | **198 to 239** | **5.1 s / 0.13 s** | **27 GB VRAM + 11.5 GB `mmap`** | **`99.9` v3 / 100 Hard** | **Overall #1 (Quality + Vision + LCP Cache)** |
| **RTX 5090 (32 GB) + NVMe / 32 GB+ RAM** | `Strata v0.2.26` | `Qwen4-35B-A3B` (`Balanced.strata`) | 112 to 162 | 14.9 s / 15.5 s | 27.5 GB VRAM + 11.5 GB `mmap` | 98.7 avg Hard (no v3) | Trails `llama.cpp` in prefill, decode, and cache |
| **RTX 5090 (32 GB) + 64 GB+ RAM** | `Strata` (`alesha-pro`) | `Looped Qwen3.8` (`IQ3_S`, `T=2`) | 82 to 96 | 10.1 s | 28 GB VRAM + ~42 GB RAM | **99.3 v3** (`-59%` tok) | #2 quality and #1 token efficiency |
| **RTX 5090 (32 GB) + 64 GB+ RAM** | `Basalt v0.5.7` | `Qwen3.8 Flash-Next` (`IQ3_S`) | 223 to 231 | 5.2 s | 28 GB VRAM + ~42 GB RAM | 98.4 v3 / 100 Hard | Former daily driver; dethroned by Qwen 4 |
| **RTX 5090 (32 GB) w/ zero RAM offload** | **`Basalt v0.5.7`** | **`Inkling 2 Mini` (`NVFP4-MX8`)** | **250 to 346** | **2.1 s** | **25.4 GB VRAM + 0 GB RAM** | **94.3 v3 / 100 Hard** | **Fastest on 5090 with zero extra RAM/SSD** |
| **AMD Strix Halo (64 GB VRAM + GTT)** | **`llama.cpp` ROCm** | **`Qwen4-35B-A3B` (`UD-IQ4_NL`)** | **45 to 65** | **43.5 s / 0.25 s** | **26.7 GB VRAM + 11.5 GB RAM** | **100 Quality (38.1 m)** | **Clear #1 on Strix Halo (`-lm dio`)** |
| **AMD Strix Halo (64 GB VRAM + GTT)** | `Strata v0.2.26` HIP | `Qwen4-35B-A3B` (`Balanced.strata`) | 43 to 44 | 100.5 s / 101.7 s | 30.1 GB VRAM + 11.5 GB RAM | 100 Quality (55.7 m) | Flat decode >100k ctx, slow prefill/cache |
| **AMD Strix Halo (64 GB VRAM + GTT)** | `Strata HIP` | `Qwen3.8` (`IQ3_S` / `Q2_0`) | 47 to 65 | 114 to 126 s | 42 to 58 GB VRAM | 100 Quality | Beaten 2.9x on prefill by Qwen 4 |
| **AMD Strix Halo (64 GB VRAM + GTT)** | `Strata 0.1.67` HIP | `Inkling 2 Mini` (`SQ-20`) | 14 to 25 | 51.1 s | 22.1 GB VRAM | 100 Quality (6.2 m) | 3x loop bottlenecked by LPDDR5X bandwidth |
| **24 GB GPUs (RTX 4090 / 3090 / 7900 XTX)** | **Mainline `llama.cpp`** | **`Qwen4-35B-A3B` (`UD-IQ4_XS`)** | ~130+ (w/ MTP) | Fast + LCP Cache | ~21 to 24 GB VRAM + SSD Engram | Top <50B for agents | **Best for agents on 24 GB (or Strata `Ultra` for chat)** |
| **24 GB GPUs (RTX 4090 / 3090)** | `Strata v0.2.26` | `Qwen4-35B-A3B` (`Ultra` 28 GB / `Balanced`) | Fast (light offload) | Moderate (no LCP rollback) | 24 GB elastic VRAM + RAM | 97.6% BF16 agreement | Great option to run the `Ultra` pack via elastic offload |
| **12 to 16 GB GPUs (RTX 5080 / 40- & 30-Series)** | **`llama.cpp` vs `Strata v0.2.26`** | `UD-IQ3_XXS` (`llama.cpp`) or `Balanced` (`Strata`) | ~95 to 127 (`llama.cpp`) | `llama.cpp` wins on agents | 12 to 16 GB VRAM + RAM/SSD | `Balanced` keeps 4.85 bpw | **`llama.cpp` for OpenCode; `Strata` to run 4-bit w/ RAM** |
| **Apple Silicon Mac (32 to 128 GB unif.)** | **`llama.cpp` Metal / MLX** | **`Qwen4-35B-A3B` (`UD-IQ4` / `MLX-4bit`)** | ~69 to 119 (M5 Max) | Fast on unified | ~24 to 36 GB unified | Matches GGUF KLD | **`llama.cpp` for MTP + Vision; MLX for text-only** |

## Conclusion: the best option for each environment today

Looking across the full matrix above, the best choice for each environment comes down to clear hardware tiers:

* **RTX 5090 (32 GB VRAM):** run **`Qwen4-35B-A3B UD-IQ4_NL` on mainline `llama.cpp`**. Because the model fits inside VRAM, Strata's expert offloading sits idle; `llama.cpp` posted **`99.9 / 100`** on `benchmark-v3`, beat Strata `v0.2.26` end-to-end (2.9x faster prefill, 1.5x faster decode, and LCP prefix caching across parallel calls), handed **42 GB of RAM** back to Linux, and already runs as **my live container on port `8080` with Vision and 256K context (~204 tok/s)**. If you want instant `2.1 s` TTFT and up to `346 tok/s` with zero SSD Engram reads, keep **Inkling 2 Mini on Basalt `v0.5.7`** alongside it.
* **AMD Strix Halo (64 GB+ unified memory):** run **`Qwen4-35B-A3B UD-IQ4_NL` on mainline `llama.cpp` built with ROCm (`gfx1151` and `-lm dio`)**. It solves Qwen 3.8's sluggish prefill, Inkling 2 Mini's bandwidth-bound decode, and Strata `v0.2.26`'s missing prefix rollback in one shot.
* **24 GB GPUs (RTX 4090, RTX 3090, RX 7900 XTX):** for coding agents like OpenCode, stick with **`Qwen4-35B-A3B UD-IQ4_XS` on `llama.cpp`** for LCP caching and MTP; for single-stream chat on a box with 32 GB+ of system RAM, **Strata `v0.2.26`** becomes an appealing way to run the `28 GB` `Ultra.strata` pack (`97.6%` BF16 agreement) with elastic VRAM spilling.
* **RTX 5080 (16 GB) and 12 to 16 GB RTX 40- / 30-Series GPUs (4080, 4070, 3080, 3060):** here **Strata `v0.2.26`** carves out a real niche, letting you run 4.85-bit `Balanced.strata` on cards where it exceeds VRAM by streaming cold experts from system RAM instead of dropping to 2-bit; for multi-call coding agents, **`llama.cpp` with `UD-IQ3_XXS`** (3-bit) still holds the edge until Strata adds prefix rollback.
* **32 GB+ Apple Silicon Macs:** pick **`Qwen4-35B-A3B` on `llama.cpp` (Metal)** when you want MTP + Vision, or **`MLX-4bit`** for lightweight text-only sessions, keeping **Inkling 2 Mini** in mind whenever you want a single ~20 GB file without `mmap` Engram paging.

Once Basalt ships a native Qwen 4 engine release pairing NVFP4/GSQ Blackwell kernels with proper LCP prefix caching, it will be worth putting back on the 5090 bench to see how much higher raw decode can climb. Until then, watching plain mainline `llama.cpp` beat custom engines comfortably on release day is a welcome surprise. All raw reports, telemetry logs, and configs are published on [llm-opensource-benchmark](https://github.com/akitaonrails/llm-opensource-benchmark).
