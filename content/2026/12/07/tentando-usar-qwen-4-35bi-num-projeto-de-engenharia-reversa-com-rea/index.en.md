---
title: "Trying to Use Qwen 4 35B on a Reverse Engineering Project with REA"
date: '2026-12-07T14:00:00-03:00'
slug: trying-qwen-4-35b-on-a-reverse-engineering-project-with-rea
translationKey: tentando-usar-qwen-4-35bi-num-projeto-de-engenharia-reversa-com-rea
description: "I left Qwen4-35B-A3B porting Streets of Rage 3 to Godot on an RTX 5090 for 48 hours. It made nothing up, but it only delivered something visible after Opus built it a priority queue. The small model executes, the frontier model plans."
tags:
- local-models
- coding-agents
- retrocomputing
draft: false
---

Last week I put [**Qwen4-35B-A3B** through my open source model benchmark](/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/) and it became the new starter on my RTX 5090. It scored `99.9` out of `100` on `benchmark-v3`, aced all 36 hidden tests of the *hard canary* across three runs, and fits entirely in the card's 32 GB with plain `llama.cpp`, no Strata or Basalt required.

The size is what gets your attention: 35 billion parameters in total and only **3 billion active per token**, against the 125 billion of **Qwen3.8 Flash-Next**, which held the title before. And it still matched or beat its predecessor, and came out ahead of [**Inkling 2 Mini**](/en/2026/11/27/a-new-challenger-to-qwen-3-8-27b-inkling-2-mini/), which I had just reviewed.

But, as I keep saying, benchmarks are too simple. They're minutes-long tasks with a clean beginning, middle and end. What I wanted to know is how this model behaves on a real project that takes days, where it has to decide on its own what to do next.

So I put Qwen 4 to work reverse engineering a Mega Drive game.

## The project: unfolding a classic into readable Godot

If you read my piece on [how to recomp retro games with REA](/en/2026/12/01/how-to-recomp-retro-games-with-rea/), you already know [rea-godot-streets-of-rage-2](https://github.com/akitaonrails/rea-godot-streets-of-rage-2).

The idea is a bit different from a traditional recomp, which turns an old binary into a new binary. I wanted to **unfold** the original game into a simple, readable Godot 4 project. Graphics, palettes, maps and tables come out of the ROM into files anyone can open and edit (`.png`, `.json`, `.tres`). The game logic becomes GDScript organized into classes with human names, instead of a sea of Motorola 68000 registers.

I see it as study material. A game design student opens the project in the editor and sees how a 1992 classic works on the inside, with the structure laid bare.

![Four screens of the rea-godot-streets-of-rage-2 project running in Godot 4.7: title screen, character select, Round 1 Downtown and Round 2 Bridge](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/sor2-godot-grid.png)

### How SoR2 is organized

SoR2 was built in **Antigravity**, with **Gemini 4 Carbon** and **Gemini 4 Neon** taking turns. The result is worth a look, because it's the answer key for what I expected from SoR3:

- `tools/`: Python extractors that read the ROM and generate the assets. One of them reimplements the ROM's original decompressor and converts the Mega Drive palettes using the console's real analog converter curve.
- `assets/`: more than 1,600 PNGs of sprites, palettes and stages, plus JSONs with speeds, hitboxes and the enemies' personality tables.
- `src/entities/player_fighter.gd`: the 4 heroes in a single state machine (`IDLE`, `WALK`, `JUMP`, `GRAB_FRONT`, `THROW`, `KNOCKDOWN` and so on), with the input buffer that detects the Blitz `→→B`.
- `src/entities/ai/`: the 21 enemy and boss classes mirroring the ROM's jump table, including the original 7-instruction 68000 pseudorandom generator.
- `src/combat/combat_resolver.gd`: all of hit resolution in 93 lines. Overlap on 3 axes, *hitstop*, knockdown on airborne hits, 25% *friendly fire*.

> If you want to learn game design, reading 93 lines of GDScript that reproduce *Streets of Rage 2*'s combat beats reading a thousand pages about "game feel".

That project had its problems too. In the first 33 hours Antigravity **invented** behavior: it summarized the whole engine into 14 KB of Markdown, coded on top of the summary, and wrote tests that checked its own invented values. I told that story in detail in the REA piece.

The fix came as a set of anti-drift locks: an **oracle** (the `genesis_plus_gx` emulator running the original ROM and recording RAM frame by frame), a linter that bans generic engine physics and host RNG, and tests that only count if they compare against the oracle. With that in place, the strict SoR2 rebuild came together in a single afternoon, in about 6 commits.

## SoR3 on Qwen 4: the setup

After everything I learned on SoR2, I decided to repeat the same plan with *Streets of Rage 3* (the DX version, a 3 MB ROM hack), only this time running 100% locally. Since the repository is private and lives on my Gitea, I'll just call it SoR3 from here on.

The setup:

- **Model**: `Qwen4-35B-A3B` in `UD-IQ4_NL`, served by `llama.cpp` on the RTX 5090, with the context window later bumped to 360 thousand tokens.
- **Harness**: OpenCode, running inside my `ai-memory run` (the cross-agent memory system I use on every project).
- **Instructions**: the same anti-drift `AGENTS.md` born from SoR2, with the same oracle, literal-extraction and no-guessing rules.
- **Supervisor**: **Claude Opus 5.5**, running in a separate research repository. It wrote the initial instructions and sent them to Qwen through the ai-memory inbox.

The first prompt I typed into OpenCode was just *"check your ai-memory inbox, pop them and follow them, you should have 2 messages with instructions"*. The rest was up to it.

## Phase A: 24 hours of archaeology

Qwen 4 followed the anti-drift rules to the letter. It didn't invent a single constant, didn't slap ROM addresses on top of guessed code, didn't write tests that check themselves. When it found out one of its claims was wrong, it withdrew it in the open in its own ledger instead of quietly deleting it.

The problem was what it chose to do with all that discipline. Every routine it dissected revealed more calls, unknown tables and "puzzles", and each one became the next item on the list. After 24 hours it was mapping:

- the boot code and the menu and *attract mode* sequence;
- the routers for transitions between stages;
- the video chip's DMA command queue;
- memory-copy helper functions and a hash at `$FFFF00`.

None of that is needed to draw a stage or move a character. The result after a full day: 16 commits, **0.6% of the ROM's bytes** cataloged, and **nothing in Godot**. Not a palette, not a tile, not a scene.

> SoR2 on a frontier model went off the rails by **inventing**. SoR3 on a small model obeyed every rule and **delivered nothing**.

### It stops on its own

The second behavior was the one that bugged me the most. After practically every commit, Qwen 4 ended its turn with a summary along the lines of *"Session complete... Next steps..."* and sat there waiting. OpenCode does nothing until a human types something, and one of those stops in the middle of the night cost about 8 hours.

My messages during that stretch show the escalation:

- *"push through towards the 1:1 goal following our initial instructions"*
- *"I want you to stop pausing. I do not want to interact unless it is a hard question that only I can answer."*
- *"stop asking, the game is not completed, so you are failing. go ahead until completion without asking me anything"*
- *"if you didn't finish, continue"*

The requests cut down on the stops without ending them. That's how the model behaves after a commit, and no prompt fully changes it.

### Other detours

There's more in Opus's report:

- **Dropped REA within 20 minutes.** It opened the ROM with the wrong entry address (`0x206` instead of `0x0`, which shifts the whole image), concluded REA didn't work, and wrote its own disassembler in Python. To make things worse, `pacman` had upgraded Ghidra to 12.2 that very same day, and REA only accepts 12.1.
- **Context bloat.** There were 25 compactions in the first 24 hours. Its "memory" files grew into a 53 KB `STATUS.md` and a 96 KB Python script holding the entire ledger as literals, edited more than 200 times. Every restart re-read all of it and burned the context that triggered the next compaction.
- **Tooling off to the side.** Instead of extracting assets, it built a pixel-exact renderer of the Mega Drive's video chip in Python and GDScript. It's useful for verification, but it's emulator code, and it put it in `src/` as if it were the game's presentation layer.

## The intervention: a task queue

On the afternoon of the second day I asked Opus to audit the session and put together a course correction. It sent two messages through the ai-memory inbox, and all I told Qwen was: *"pop messages from your ai-memory inbox to use as the priority instructions to continue this work"*.

The core of the correction is an **owner-ordered queue**, built as a vertical slice:

1. Stage 1 palettes.
2. Stage 1 tiles.
3. Stage 1 maps.
4. Player 1 sprite.
5. A visible `main.tscn` scene.
6. Player walking in *lockstep* with the emulator.
7. Jump, attacks, and then the first enemy wave.

Along with it came the execution rules:

- **Always the top item.** Never reorder. New items only at the end, following a fixed expansion pattern.
- **Parking lot.** Every lead or puzzle becomes one line in `docs/PARKING.md` and only gets worked if it blocks the current item.
- **Relevance test** before any disassembly: *"which queue item does this unblock?"* If none, it goes to the parking lot.
- **Timebox.** Three commits without the gate moving: record the unknown, leave a failing test that names the gap, and move on to the next.
- **A commit is a checkpoint.** No summary at the end of a turn. Questions only the owner can answer go to `docs/QUESTIONS.md`, and the work continues.
- **Context hygiene.** `STATUS.md` capped at 120 lines, long records in separate files, and after a compaction re-read only the essentials.
- **REA recipe** with the right entry address, plus what it does well (navigation and cross-references) and what stays with the tested disassembler.

To deal with the stops, OpenCode's native `/goal` came in. When a turn ends, a reviewer decides whether the goal was met and, if not, sends a *"Continue working toward the active goal."* on its own. The fix for the stopping problem had to come from the harness.

### The immediate result

Within a few hours Qwen 4 started closing one queue item per commit, each with an exact gate against the emulator:

| Item | Time | Gate |
|---|---|---|
| Q0 cleanup (`STATUS.md` from 488 to 65 lines) | ~10 min | byte-identical regeneration |
| Q1 stage 1 palettes | ~20 min | 64/64 bytes equal to the emulator's CRAM |
| Q2 stage 1 tiles | ~1 h | 12,000 bytes equal to the emulator's VRAM |
| Q3 stage 1 maps | ~2.5 h | 0 pixel difference across 5 frames |
| Q4 player 1 sprite | ~1.2 h | sprite commands 1:1 across 4 frames |
| Q5 visible scene | ~0.5 h | scene equal to the emulator, minus the excluded objects |

In six hours it went from zero to a Godot scene with stage 1 and Axel standing in the middle of it. In the previous 24 hours, nothing.

## Phase B: and it drifted again

The next item was Q6, the first one with real game logic: the player standing and walking in 8 directions, frame by frame identical to the emulator.

It did the first part (recording the traces) and committed at 9:15 PM. Then, overnight, it decided to figure out why an enemy hits the player in some of the traces. That's Q8 scope, the first enemy wave. It went as far as compiling an instrumented emulator in `/tmp` to trace the hit.

The next commit only landed at 11:01 AM, and it was documentation only. Along the way `llama-server` also froze for about 5 hours and had to be restarted. In the end Qwen made the right call (it cut the traces off before the hit and parked the question), but the night was already gone.

The timebox failed for a simple reason: **it counted commits, and the agent stopped committing**. A "three commits without progress" rule never fires if no commits come out at all.

### The second adjustment

Opus sent a third message, and I told Qwen *"check your ai-memory inbox for new instructions to adjust your flow"*. The adjustments:

- **The timebox counts time too**: 3 commits **or** about 3 hours without a commit, whichever comes first. And every sub-step that passes its test gets its own commit.
- **Straight to GDScript.** On Q6 it had written a full model of the player logic in Python (about 100 KB) before porting it to GDScript, which means it wrote the game logic twice. Python is only for the emulator and extractors.
- **Name files by role.** `q6b_wram.gd` becomes `src/core/wram.gd`. Queue item names don't belong in production code.
- **Instrumented emulator inside the repository**, instead of dumped in `/tmp`.

It applied all of it in about 40 minutes, closed Q6, and did the jump (Q7a) in about 3 hours, again matching the emulator frame by frame. That's where I stopped.

![Timeline of SoR3's 48 hours of commits on Qwen 4: phase A with no queue, 16 archaeology commits and nothing in Godot, and phase B with Opus's queue, items Q0 to Q7a, an off-scope overnight gap and the course check](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/qwen-4-rea/sor3-timeline-en.png)

## What got done

I re-ran every gate on my machine before writing this:

- **Anti-drift linter**: 0 violations.
- **Godot suite**: 25 out of 25 tests passing.
- **Lockstep against the emulator**: 11 out of 11 traces with 0 divergence, each checking 9 fields per frame (state, position, depth, height, facing, animation).

What's there is correct, because Qwen 4 is precise. All that's missing is the rest of the game.

![SoR3's main.tscn scene rendered by Godot 4.7: stage 1 with Axel standing, assembled from the tiles, palettes and sprite extracted from the ROM](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/qwen-4-rea/sor3-godot-stage1.png)

The scene above is `main.tscn` rendered by Godot. Tiles, palettes, map and sprite came out of the ROM through extractors and match the emulator. But Axel is a static pose, and the camera moves along a position recorded from the emulator. **You can't play it.** All the verification runs replays of recorded input from emulator RAM snapshots, and no queue item asked for a playable slice.

The traces are also short: between 2 and 7 seconds of gameplay each. Walking and jumping are proven. Attacks, grabs, enemies, bosses, sound and menus don't exist yet.

### The editor complains

When I opened the project in the Godot editor to take a screenshot, this showed up:

![Godot 4.7 editor opening SoR3's main.tscn with warnings about nodes with duplicate names (plane_a, camera, screen_space, plane_b, plane_b_priority) and the scene tree showing plane_a2 and camera2](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/qwen-4-rea/sor3-godot-editor.png)

`main.tscn` instances the stage scene and then **declares again** the nodes that already exist inside it (`plane_a`, `camera`, `plane_b`), as new nodes with the same name. Godot renames the duplicates to `plane_a2` and `camera2`. The headless render comes out right because the duplicates overlap, so no test caught it. But that's exactly the kind of thing that confuses a student opening the project in the editor, which was the whole point of the project.

Qwen tried to use `godot-mcp` (the open editor, which I left running for it), but the MCP server had an `asyncio` bug. It noted that in `QUESTIONS.md`, verified everything from the command line and kept going. The right move, but the upshot is that nobody looked at the scene in the editor.

### The numbers

| | SoR2 (Gemini 4, ~2 days) | SoR3 (Qwen 4, 48 h) |
|---|---:|---:|
| GDScript in `src/` | 6,456 lines | 3,767 lines |
| Python in `tools/` | 3,722 lines | 8,519 lines |
| Playable stages | 8 | 0 |
| Lockstep traces against the emulator | 6 | 11 |

SoR3 has more traces, but all of them cover player 1 standing, walking and jumping. SoR2's 6 cover the 4 heroes, combat against the first wave, and the grab, shoulder vault and throw sequence.

SoR3 also has more than twice as much tooling as game. Part of that is legitimate (oracle, extractors, emulator instrumentation), and part is the duplicated Python model from Q6 and the video renderer it built in phase A.

### Why I cancelled it

Going by phase B's pace, Qwen 4 takes 3 to 5 hours per player mechanic when it stays in scope. Opus's projection:

- full player moveset on stage 1: another 1.5 to 2.5 days;
- first wave and the first enemy types: another 1 to 2 days;
- complete stage 1 with the boss: another 2 to 4 days;
- all 7 stages, about 20 enemy types, about 10 bosses and the other characters: another 2 to 4 weeks;
- sound (Z80 + YM2612), menus, HUD and ending: probably another 1 to 2 weeks.

Add it up and it's **3 to 6 weeks of the machine running**, about 20 hours a day, with the hardest parts still ahead. I'm not waiting for that. For comparison, the strict SoR2 rebuild with the same locks came together in one afternoon.

## What a small model needs to stay on track

The pattern is well known. A [study on *goal drift* in agents](https://arxiv.org/abs/2505.02709) shows that every model evaluated drifts from its goal to some degree, and that the drift tracks a growing tendency to pattern-match as the context fills up. Each step looks reasonable, and the sum takes you far off course. That was exactly phase A's archaeology.

Pulling together what worked on SoR3, here's the list of what I'd put in any `AGENTS.md` for a small model on a long task:

- **The plan lives outside the model's head.** A queue in a file, ordered by a human or a bigger model, re-read after every compaction. The "next steps" list the model writes for itself doesn't count as a plan.
- **Priority by delivery.** The queue has to be a vertical slice that produces something visible early. "Map 100% of the routines" becomes an end in itself.
- **An explicit parking lot.** Every curiosity becomes one line in a file and stays there.
- **An external gate per item.** Each item ends in a pass/fail test against something the model doesn't control (here, the emulator).
- **Timebox by time and by commit.** Commits alone aren't enough, because the agent stops committing precisely when it's lost.
- **Continuation enforced by the harness.** OpenCode's `/goal` or an equivalent. A prompt asking it not to stop doesn't fix it.
- **A context budget.** Short state files, long records kept separate, grep instead of re-reading everything.
- **A playable slice early in the queue.** Without it, it can pass hundreds of traces without ever producing something a person can actually use.
- **Thinking and output limits on the server**, plus a process supervisor. That's what was missing to avoid the 5 hours of frozen `llama-server` (I break down the exact tuning right below).

In instruction form, the core part looks more or less like this (in English, the way I send it to agents):

```text
Work queue: always work the top unchecked item in docs/QUEUE.md. Never reorder.
Append new items only at the END, following the expansion pattern.

Every lead, puzzle or uncarved callee goes to docs/PARKING.md as ONE line.
Never work a parking item unless it blocks the current item's gate.

Before any disassembly, answer: "Which queue item's gate does this unblock?"
If none, park it.

Timebox: 3 commits OR ~3 hours without a commit, whichever comes first.
Then record the unknown, leave a FAILING test naming the gap, move on.

A commit is a checkpoint, not a stopping point. Never end a turn with a
summary or "next steps". Owner-only questions go to docs/QUESTIONS.md.
```

> Anti-drift rules without a priority order and a stopping budget just trade one problem for another. A frontier model told "never guess" still ships, and sometimes drifts. A small model told "never guess" verifies forever.

### "What if you raise *reasoning effort*?" Why thinking harder can actually hurt

Once I wrapped up the post-mortem, an obvious question came up: had Qwen 4 been running on low or medium reasoning effort by default, and would cranking `reasoning_effort` up fix its lack of direction on SoR3? I popped open the `tokenizer.chat_template` embedded inside the GGUF itself (`Qwen4-35B-A3B-UD-IQ4_NL`) along with `llama-server`'s slot logs to check.

Three surprises jumped right out:

1. **Qwen 4's default is already `high`.** Whenever OpenCode omits the `reasoning_effort` field, the Jinja template injects `Reasoning effort is set to high.` on every turn. Both the `99.9 / 100` benchmark run and all 48 hours of SoR3 **already ran at `high`**.
2. **`"medium"` doesn't even exist.** The template only accepts `off`, `low`, `high`, and `xhigh`; any client configured to pass `"medium"` or `"max"` gets rejected with HTTP 400 by `llama-server`'s template check.
3. **Pushing to `xhigh` (or leaving `high` uncapped) hurts long-horizon runs.** With `--reasoning-budget` left at its unrestricted `-1` default, hard turns occasionally spiral past **20,920 `<think>` tokens** in a single reply (over two straight minutes of monologue), chewing through OpenCode's `32,768` output window until the tool call itself gets truncated or traps the agent in empty retry loops.

In 1:1 reverse engineering, telling the model to "think harder" helps on closed local puzzles and backfires on open-ended planning:

| Task type | Effect of `high` / `xhigh` | Practical reason |
|---|---|---|
| **Instruction math and signedness** (`jb` vs `jl`, M68k `bls` vs `ble`, `16.16` fixed-point, `addr ^ 1`) | **15% to 25% fewer local bugs** | Step-by-step bit and flag verification benefits directly from explicit `<think>` scratchpads. |
| **Binary codecs and table layouts** (nibble LZ, VDP plane maps, pointer bounds) | **Higher first-try pass rate** | Explains why Qwen 4 nailed CRAM palettes, 12,000 VRAM tile bytes, and jump traces on its first committed attempt. |
| **Pinpointing a specific oracle mismatch** (*"Frame 43 yielded state `0x00` instead of `0x1C`"*) | **Where `xhigh` shines** | Narrow search space with an objective true/false check. |
| **Stopping invented simplifications** (SoR2's initial failure mode) | **Zero help without an oracle** | Without a failing differential test, extra thinking just rationalizes a cleaner excuse to merge 21 enemies into one generic function. |
| **Long-horizon prioritization and pacing** (SoR3's failure mode) | **Makes context churn worse** | A `3B`-active MoE still chases rabbit holes depth-first without `QUEUE.md`, burning context 3 to 4 times faster (84 compactions in 48 h). |

There is also a direct hit on **VRAM headroom and KV cache precision** on a 32 GB card. Stretching the context window out to 360K or 380K tokens just to absorb walls of uncapped `<think>` monologue squeezes free VRAM on the RTX 5090 down to `~2.2 GiB` at peak and pushes you into quantizing the KV cache to **4-bit (`q4_0`)**. During reverse engineering, `q4_0` KV quantization degrades recall right where it hurts most, blurring similar hex addresses (`0x004DCE` vs `0x004DE8`, `$FFF100` offsets) across long sessions while fighting for GPU memory whenever the Godot 4 editor or a Vulkan renderer runs open on the same card.

With those numbers in hand, I tuned my local stack (`llama.cpp` + OpenCode) in the opposite direction of blindly cranking effort up:

- **Hard ceiling on thinking (`--reasoning-budget`):** capped at `12288` tokens on the daily profile and `16384` on the reverse-engineering profile, paired with an automatic budget-exit prompt. Normal turns (500 to 4,000 `<think>` tokens) run untouched, while runaway spirals close `</think>` cleanly with `16K to 20K` tokens still available for the tool call.
- **Shorter raw window, sharper KV cache (`q8_0` at `192K`):** because 30 of Qwen 4's 40 layers are linear *Gated DeltaNet* (constant-size recurrent state) and only 10 use *Sparse Attention*, holding a `192K` context in **8-bit KV cache (`q8_0`)** costs under `1.5 GiB`, keeps hex addresses crisp, and leaves **`~4.5+ GiB` of free VRAM** on the RTX 5090 so Godot 4 runs side-by-side comfortably (paired with `temp = 0.7` and `image-min-tokens = 1024` so Qwen-VL grounds `320x224` reference captures at the pixel level).
- **Effort matched to the task in OpenCode:** exposed only Qwen 4's valid tiers (`off`, `low`, `high`, and `xhigh`), using **`low`** for fast file sweeps and symbol inventories, keeping **capped `high`** for standard queue items, and saving **`xhigh`** strictly for debugging a stubborn frame-N divergence against the hardware oracle.

## My take: the frontier model plans, the small model executes

In practice, Qwen 4 needed a **supervisor**. The cheap local model did the grunt work, and a stronger model showed up every few hours to catch the drift. Every Opus audit found something worth fixing: the queue, the Ghidra version, the use of `godot-mcp`, the timebox, the duplicated Python model.

For software development, my recommendation stays the same: use a frontier model (Claude, Codex, Antigravity, ZCode) and let it decide on its own when to think hard and when to hand mechanical work to cheaper subagents. The tools already make that split. Hand-building an orchestration of a big model with a small local model, today, costs more in supervision time than it saves in tokens.

There is one case where this architecture starts to make sense: companies with hard compliance rules that can't send data outside. Picture a law firm that has to analyze thousands of documents. It's a lot of mechanical work, and someone with brains has to orchestrate it.

One possible setup:

- **Orchestrator**: a big open model like **DeepSeek V4.1 Flash**, on your own [4x B300 pod on Runpod](/en/2026/10/22/llm-benchmark-v4-open-source-that-only-fits-in-4x-b300/). It builds the queue, sets the criteria for each item and reviews the result.
- **Executors**: several **Qwen 4** instances on rented RTX 5090s, each picking narrow, well-defined items off the queue, with objective verification at the end.

That could work well enough to justify itself in an environment under Brazil's **LGPD** or Europe's **GDPR**, where sending client documents to a third-party API is a problem. Notice that it's exactly the design SoR3 ended up with: Opus playing the orchestrator, Qwen playing the executor.

For anyone building software without that kind of constraint, I still don't think it's worth the trouble. Qwen 4 is the best local model I've run on the 5090. It's precise, follows rules to a T, and makes nothing up. But it doesn't know what matters, and figuring that out is still the hardest part of the job.
