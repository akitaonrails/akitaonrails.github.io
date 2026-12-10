---
title: "Frank Media Generation: I Built a Self-Hosted Mini-Nano Banana"
date: '2026-12-09T18:00:00-03:00'
slug: frank-media-generation-i-built-a-self-hosted-mini-nano-banana
translationKey: frank-media-generation-fiz-um-mini-nano-banana-self-hosted
description: "I built Frank Media Generation in Rust and Topcoat to run ComfyUI like a mini-Nano Banana on Strix Halo, comparing MiniMax H3 33B against Google (32.5s warm in 2K, zero API cost)."
tags:
- frank
- generative-media
- rust
- homelab
draft: false
---

It has been quite a while since I shipped a new member of my **"Frank"** family, the label I slap on experimental personal projects built purely for my own use and running 100% self-hosted on my home network (stretching from [FrankMD](/en/2026/02/01/frankmd-markdown-editor-vibe-code-part-1/) back in February to [Frank GO](/en/2026/07/06/frank-go-playing-go-with-ai/) in July).

Anyone who follows local generative AI probably knows the YouTuber [**Aitrepreneur**](https://www.youtube.com/@Aitrepreneur). I have been a fan of his channel for a long time and even subscribe to his [Patreon](https://www.patreon.com/c/aitrepreneur/home): every week he puts new open-weight image, video, and audio releases through their paces, pins down the exact dependency revisions that play nicely together, and ships one-click installers alongside the best **ComfyUI** custom-node combinations and workflows out there.

Inspired by his work, I already maintained a small open repository called [**aitrepreneur-docker**](https://github.com/akitaonrails/aitrepreneur-docker) to translate his recipes into reproducible, isolated ROCm Docker containers on Linux (without redistributing his paid Patreon files, of course; grab a membership on his Patreon if you want his original UI workflow JSONs and want to support his research).

## ComfyUI for designers vs. the simplicity of Nano Banana 3

If you are a professional graphic designer, illustrator, or art director, I genuinely think you should learn the ins and outs of **ComfyUI**. Direct access to every sampler, mask, LoRA, and conditioning pass is how you squeeze every drop of control out of open-weight diffusion models.

For someone like me, though, a software engineer who is nowhere near a professional designer, staring at a 600-node spaghetti graph full of crossed wires and bypass toggles every time I want to generate an occasional image gets old fast. Nine times out of ten I just want a clean prompt box where I can type an idea, paste a reference image, and iterate quickly.

Among commercial generators, my hands-down favorite is Google's **Nano Banana**, which just shipped [**Nano Banana 3**](https://blog.google/innovation-and-ai/models-and-research/gemini-models/nano-banana-3/) earlier today. This new release nailed the exact conversational workflow I enjoy: you refine scenes step by step over multiple turns with rock-solid character consistency, isolate individual objects with a tap or prompt while leaving the rest of the frame untouched, split flat pictures into separate editable layers (background, objects, and text with occluded regions filled in automatically), export native transparent PNG backgrounds, upscale up to 8K, and even pull live editable SVGs over the API.

I wanted a clean, conversational UI along those lines running on my own LAN. That itch turned into [**frank-media-generation**](https://github.com/akitaonrails/frank-media-generation) (*Frank Media Studio*): treat `aitrepreneur-docker`'s ComfyUI containers strictly as invisible headless API endpoints, wire a lightweight **Rust + [Topcoat](https://github.com/tokio-rs/topcoat)** web UI in front of them, and deploy the whole thing on my [AMD Strix Halo home server](/en/2026/03/31/minisforum-ms-s1-max-amd-ai-max-395-review/) running [openSUSE MicroOS](/en/2026/03/31/migrating-my-home-server-with-claude-code/).

![Frank Media Studio welcome screen showing the session sidebar, quick-start cards for 2K Photoreal, 8-Step Turbo, Multi-Reference Editing, and 24fps Video+Audio, and the single bottom prompt bar](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/01-studio-welcome.png)

## How Frank Media Studio works under the hood

The core architectural goal was keeping the user-facing app completely decoupled from the heavy Python, PyTorch, and ROCm machinery underneath. The web server compiles down to a single **~18 MB** Rust binary (plus ~108 KB of hashed static CSS/JS), idles at **under 30 MB of RAM**, persists threads and asset history in bundled **SQLite** (`rusqlite`), and ships zero Node.js or client-side WASM runtime.

![Frank Media Studio architecture diagram on Strix Halo showing the Rust + Topcoat server orchestrating three headless ROCm ComfyUI containers and shared NAS weights](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/frank-media-arch-en.png)

To get snappy, real-time chat feedback without building a bloated JavaScript SPA, I built the UI on [**Topcoat `0.12.1`**](https://github.com/tokio-rs/topcoat) (the Tokio team's server-rendered Rust web framework) using its WebSocket `live!` streaming macro. Every prompt enters a **warm-stack-aware** Tokio queue (running jobs targeting the already-loaded ~50 GB GPU container first to avoid expensive stack thrashing) and streams every phase live over a single WebSocket per tab: clean `curl` first-boot download telemetry, unified VRAM loading heartbeats, **step-by-step `taeh3` / `latent2rgb` preview thumbnails** as the image denoises, and an instant **Cancel** button (`POST /interrupt`) so you can abort an off-target composition on step 3.

![Live step-by-step WebSocket preview thumbnail inside Frank Media Studio with one-click Cancel and the bottom prompt bar with Polish and four clean mode pills](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/05-live-preview-and-cancel.png)

### Zero-Node AI Director and 1-to-16 reference iteration

Instead of making you pick workflow JSON files or memorize pixel multiples, `director.rs` inspects your prompt and attached assets to route automatically across **7 headless pipelines validated on ROCm 7.2 / PyTorch 2.9**:

* **MiniMax H3 Image 33B (`comfyui-minimax-image` on `:8189`):** the default workhorse for native 2K photorealism (`2048x1152`, `1536x1536`, or `1152x2048`), pairing the 33B DiT with an INT8 `Qwen3-VL-32B` encoder in 10 LCM steps. Whenever you drag, upload, or `Ctrl+V` paste **1 to 16 reference images**, it dynamically wires the `LoadImage` nodes and normalizes human shorthands (`@1`, `@2`, `image 2`) into the `<Picture 1>..<Picture 16>` conditioning tags expected by the model.
* **Hands-free conversational follow-ups:** once you generate a shot, you can click **Edit / Iterate** or just type *"now add green and violet aurora borealis ribbons across the night sky"* in the same thread; the director spots the follow-up intent, binds your latest shot as `<Picture 1>`, and preserves its aspect ratio automatically.
* **MOSS Image Ultra 5B (`comfyui-moss-image` on `:8188`):** an 8-step **Fast Turbo** DMD2 LoRA pipeline (~18.5 GB VRAM running native INT8 attention via `comfy-kitchen` on ROCm) built for rapid creative drafts and stylized illustrations, alongside a structure-preserving depth pipeline powered by **DepthAnythingV2**.

![Multi-reference conversational iteration in Frank Media Studio binding the previous shot as Picture 1 in the composer tray to add aurora borealis overhead](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/03-reference-iteration.png)

Beyond still images, every generated shot carries a one-click **Animate** button (or you can switch to **Video** mode). That spins up `comfyui-minimax` (`:8190`) running **MiniMax H3 Video+Audio** with its 8-step Turbo V4 LoRA on a Strix-Halo-tuned **`540p` (`960x544`)** balanced tier (**~3.2x faster** 3D spatiotemporal attention; write `"720p"` or `"hd video"` anytime to step up to `1344x768`), returning a 24 fps H.264 MP4 clip with synchronized audio, an **Extend +5s** button that automatically grabs the final frame to continue the shot, and **Start Frame to End Frame** keyframe transitions whenever you drop two frames in Video mode.

![24fps H.264 MP4 video player with synchronized audio animated from the previous observatory frame, expanded AI Director pipeline details, and the header UMA GPU status pill with Free GPU button](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/04-video-and-pipeline-details.png)

### Fast Draft with Upgrade to HD, Polish, Mark area, and Media Gallery

To push the day-to-day workflow closer to what I enjoy in Nano Banana without exposing a single ComfyUI node, I added four practical studio tools right into the UI:

* **`Fast Draft` with `Upgrade to HD` and `Polish` (+ `Undo`):** inside the prompt bar, **Polish** expands short ideas with photographic descriptors (or calls a local LLM via `llama-swap` while the GPU sits idle), keeping a one-click **Undo** button right next to it to revert to your original phrasing. You can explore compositions quickly in 8-step **Fast Draft** (`MOSS`) and promote only the winners to 2K `MiniMax H3` via **Upgrade to HD**.

![Fast Draft workflow in Frank Media Studio showing the Upgrade to HD button below an approved draft alongside Polish and Undo controls in the prompt bar](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/06-fast-draft-upgrade-and-polish.png)

* **Pinpoint `Mark area` highlighter with zero manual alpha masks:** need to swap one specific sign, shirt, or dome inside a busy shot? Click **Mark area** on the `<Picture 1>` chip and brush roughly over the target spot; under the hood, Frank Media feeds both the untouched original and your highlighted location guide to `Qwen3-VL-32B` while keeping a single clean chip in your reference tray.

![Highlight Area to Change modal in Frank Media Studio letting you brush roughly over the target object for localized editing without manual alpha masks](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/07-highlight-region-marker.png)

* **Cross-session Media Gallery and Favorites (`★`):** the top-left sidebar toggle switches between **Studio** and **Gallery**, letting you star favorite shots and video clips, filter across `All / Favorites / Images / Videos`, search by prompt across every past session, and jump straight back into the originating thread in one click.

![Cross-session Media Gallery in Frank Media Studio with favorites filtering, prompt search, and inline video and image cards](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/08-media-gallery-and-favorites.png)

### `media-swap` GPU lifecycle built for Strix Halo unified memory

The **AMD Ryzen AI Max+ 395** (*Strix Halo* / `gfx1151`) fits this setup like a glove because massive diffusion stacks like `minimax-image` (easily topping 50 GB across the DiT and `Qwen3-VL-32B`, even after trimming out the optional 8.8 GB `Qwen3.5-9B` prompt enhancer in headless API templates) sit comfortably inside unified VRAM with zero PCIe thrashing, provided **at most one heavy container holds the GPU at a time**.

> On a unified-memory home server running nearly 50 other containers, keeping three giant ComfyUI stacks resident at once is a guaranteed OOM crash; booting on demand and freeing VRAM on idle is what makes it practical.

The `media-swap` orchestrator (`orchestrator.rs` + `docker_ctl.rs`) handles that lifecycle automatically:

* **Clean stack handoffs and `llama-swap` coordination:** switching from image editing to video generation (or setting `LLAMA_SWAP_URL` to coordinate with a local [**llama-swap**](https://github.com/mostlygeek/llama-swap) LLM server) triggers `POST /free` and `/unload` calls before stopping the previous container and booting the target stack.
* **Type-locked and NFS-tuned Docker socket control:** inside `docker_ctl.rs`, every Unix-socket operation accepts exclusively the Rust `StackKind` enum, making the binary structurally incapable of touching anything outside the three allowlisted containers (`comfyui-moss-image`, `comfyui-minimax-image`, and `comfyui-minimax`), while automatically recreating pruned containers with `--disable-mmap --preview-method auto` to prevent `safetensors` `mmap` page-cache thrashing over NFS inside 32 GB container cgroups.
* **Live sysfs telemetry, activity-aware timeouts, and idle TTL shutdown:** the top header pill reads live AMD VRAM consumption straight from `/sys/class/drm`, resets the `GENERATION_TIMEOUT_SECS` (`3600s`) watchdog whenever sampler steps or AMD GPU utilization advance, keeps warm stacks resident for `IDLE_TTL_SECS` (30 minutes by default), and gives you a one-click **Free GPU** button to reclaim memory immediately.

## Putting it to the test: self-hosted MiniMax H3 vs. Google Nano Banana

Once the live stack was up on my Strix Halo box with 64 GB allocated to unified VRAM, I ran a few head-to-head tests comparing **MiniMax H3 Image 33B** inside Frank Media Studio against Google's commercial **Nano Banana** using identical English prompts.

![Live screenshot of Frank Media Studio running on the 64 GB UMA Strix Halo server editing my selfie to swap a t-shirt for a black jacket and freeing unified VRAM afterward](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/05-minimax-real-edit-ui.png)

For the first test, I uploaded a selfie as `<Picture 1>` and asked to keep my exact pose while swapping my printed tee for a nicer black jacket (*"keep the person in the photo exactly in the same pose, but change his t-shirt for a nicer black jacket"*). Both models preserved my face, glasses frame and lens reflections, curly salt-and-pepper hair, leather booth, and background plants with remarkably high fidelity: MiniMax H3 put me in a structured black blazer over a black crew-neck shirt, whereas Nano Banana picked a zipped black bomber jacket over a dark collared polo and kept slightly crisper skin micro-texture from the original phone shot.

![Side-by-side comparison of the original selfie edit between self-hosted MiniMax H3 Image 33B on Strix Halo and Google's commercial Nano Banana](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/compare-selfie-edit-en.png)

For the second test, I ran pure 16:9 text-to-image asking for a rain-soaked cyberpunk ramen stall in a narrow Tokyo alley at midnight under a neon sign reading `'FRANK STUDIO'` (*"A cozy rain-soaked cyberpunk ramen stall in a narrow Tokyo alley at midnight, warm glowing paper lanterns reflecting on wet cobblestones, steam rising from a ceramic bowl on a wooden counter, a neon sign above reading 'FRANK STUDIO', cinematic 35mm photography, shallow depth of field"*). Both nailed the exact `FRANK STUDIO` spelling on the first try: MiniMax H3 produced a moody, symmetric `2048x1152` alley framed by glowing lantern rows on both walls, while Nano Banana packed noticeably denser street life into the frame (a weathered awning, chopstick holders, condiment jars, tangled overhead power lines, and an umbrella-carrying pedestrian down the alley).

![Side-by-side comparison of the Tokyo ramen stall prompt with the FRANK STUDIO neon sign between 2K MiniMax H3 Image 33B and Nano Banana](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/compare-prompt1-ramen-en.png)

For the third test, I asked for an anime-style illustration of a Brazilian software engineer with glasses and curly salt-and-pepper hair surrounded by retro CRT monitors and an amber-glowing black mini-PC (*"Detailed anime-style illustration of a Brazilian software engineer with glasses and curly salt-and-pepper hair sitting at a dark desk surrounded by retro CRT monitors and a compact black mini-PC glowing amber, holding a steaming mug of coffee, warm studio lighting, clean cel-shaded linework"*). Here the gap in visual world knowledge showed up clearly: MiniMax H3 nailed the cel-shaded linework, character likeness, steaming mug, and amber mini-PC, yet left every CRT screen blank white and drew two unplugged cables sticking out into thin air. Nano Banana rendered code and terminal windows inside every CRT, stacked retro consoles on the bookshelves, put a trackball on the desk, added a lit night skyline outside the window, and even slipped a small Brazilian flag card onto the desk corner.

![Side-by-side comparison of the anime software engineer illustration surrounded by CRT monitors between MiniMax H3 Image 33B in 32.48s warm and Nano Banana](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/09/frank-media/compare-prompt2-anime-en.png)

### Realistic speed expectations on Strix Halo

It pays to set clear performance expectations up front: yes, Strix Halo's 64 GB unified VRAM pool lets you locally run a hefty **~47 GB** pipeline (`25.9 GB` for `Qwen3-VL-32B` + `20.0 GB` for `MiniMax H3 33B` + `1.1 GB` for the VAE, all with `full load: True`) that would blow past a 24 GB or 32 GB consumer GPU without aggressive CPU offloading, yet an integrated APU (`gfx1151`) is nowhere near as fast as Google's cloud TPUs or a discrete desktop RTX 5090.

Notice the **`3011.8s`** (~50-minute) badge in my live screenshot above: that happened because it was the very first prompt ever sent to that container, which automatically downloaded over 50 GB of `.safetensors` weights from HuggingFace onto my NAS before running inference. Stripping out one-time downloads and unrelated queue waits, the actual isolated execution times recorded in ComfyUI's logs on Strix Halo break down like this:

| Strix Halo Scenario (`gfx1151`, 64 GB UMA) | End-to-End Time | Pure GPU Sampler Time | What Dominates the Wait |
| --- | --- | --- | --- |
| **First-ever run of a brand-new stack** | ~50 min (`3011.8s`) | ~64s | Automatic ~50+ GB HuggingFace download + network read |
| **Cold container reading weights off NAS (1 GbE NFS)** | **24m13s to 25m04s** | 30.5s to 63.9s | Python `safetensors` `mmap()` paging ~47 GB across the LAN (`fast_disk=False`) |
| **2K `2048x1152` image with container warm in RAM** | **32.48s** | 29.2s (`2.92s/step`, 10 steps) | Just the 10 AOTriton LCM diffusion steps + VAE decode |
| **Photo edit with `<Picture 1>` (`1024x1600`, warm)** | **~75s to 90s** | 63.9s (`6.39s/step`, 10 steps) | `Qwen3-VL-32B` reference vision encoding + 10 LCM steps |
| **HD Video + Audio (`768x1344`, 124 frames / 5.2s, 8 steps)** | **~23 to 25 min** (warm) | ~23m20s (`~175s/step`) | 720p 3D spatiotemporal attention (the new balanced `540p` default cuts that cost by **~3.2x**) |

Those exact numbers from our initial benchmark runs drove several optimizations that are already baked into the repo. Seeing default `safetensors` `mmap()` burn ~23 minutes paging 47 GB over NFS (and pushing cold HD video jobs past an early `1800s` static timeout) led straight to injecting `--disable-mmap` on container creation, raising `IDLE_TTL_SECS` to 30 minutes with warm-stack queue affinity, switching to the activity-aware `GENERATION_TIMEOUT_SECS=3600` watchdog, and defaulting video to `540p` for ~3.2x faster turns (while putting the ~114 GB `models/` directory on Strix Halo's internal NVMe SSD drops even cold boots down to a few seconds).

> For high-volume commercial work or scenes packed with fine background storytelling, cloud Nano Banana 3 returns hard-to-beat results in 5 to 10 seconds; for occasional personal use, generating and editing 2K shots in half a minute to a minute on a warm container, with full LAN privacy and zero per-image API cost, scratches my itch just fine.

## How to try or install it quickly

There are three ways to run it (check the [GitHub README](https://github.com/akitaonrails/frank-media-generation) for the full variable table, `video`/`render` group GIDs, and SELinux notes for openSUSE MicroOS and Fedora):

**1. Try the UI locally with zero GPU (`Mock Mode`):** if you just want to poke around the UI or hack on the code on a regular laptop (with Rust `1.99+` and optional `ffmpeg`), mock mode simulates live multi-step streaming and generates procedural PNGs and playable MP4 clips:

```bash
cargo install topcoat-cli --version 0.12.1 --locked
git clone https://github.com/akitaonrails/frank-media-generation.git
cd frank-media-generation
topcoat asset bundle --release --bin frank-media-generation
BACKEND_MODE=mock HOST=127.0.0.1 PORT=3110 ./target/release/frank-media-generation
```

**2. Full Docker Compose deployment on Strix Halo / ROCm:** first build the three companion ROCm backend images from [`aitrepreneur-docker`](https://github.com/akitaonrails/aitrepreneur-docker) on your GPU host and leave the containers stopped (the ~114 GB of shared `.safetensors` weights live on a NAS or data disk and download automatically on each stack's first prompt):

```bash
# 1. Build the 3 ROCm ComfyUI backend images (leave containers stopped)
git clone https://github.com/akitaonrails/aitrepreneur-docker.git /var/opt/docker/ai/comfyui
cd /var/opt/docker/ai/comfyui && cp .env.example .env
# Set HOST_BIND, VIDEO_GID, RENDER_GID, and NAS model directories in .env
./comfy build && ./comfy gpu-check

# 2. Configure and launch Frank Media Studio pointing at the same host paths
git clone https://github.com/akitaonrails/frank-media-generation.git
cd frank-media-generation && cp .env.example .env
# Edit HOST_BIND, COMFY_*_URL, and COMFYUI_*_HOST_DIR in .env
docker compose up -d --build
```

**3. Native binary against existing ComfyUI endpoints:** if you already run ComfyUI elsewhere on your network (including on an NVIDIA box), set `DOCKER_MANAGE_CONTAINERS=false` and point `COMFY_MOSS_URL`, `COMFY_MINIMAX_IMAGE_URL`, and `COMFY_MINIMAX_VIDEO_URL` at your running servers.

## Very early alpha: feedback and PRs are welcome

One clear expectation check before you dive in: **Frank Media Generation** is in a **very early alpha stage (`v0.1.0`)**. I built this initial release to scratch my own itch on my Strix Halo home server, stripping away ComfyUI node-graph friction whenever I want to prompt or edit a 2K image or animate a short clip over my LAN.

Both [**frank-media-generation**](https://github.com/akitaonrails/frank-media-generation) and [**aitrepreneur-docker**](https://github.com/akitaonrails/aitrepreneur-docker) are open on GitHub under the **MIT** license. If you run a Strix Halo / ROCm setup at home, or want to wire other ComfyUI workflows behind the same conversational interface, feel free to take it for a spin, open issues with feedback, and send pull requests!
