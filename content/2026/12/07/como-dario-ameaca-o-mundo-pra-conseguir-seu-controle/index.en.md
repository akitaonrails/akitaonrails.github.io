---
title: "How Dario Threatens the World to Get His Control"
date: '2026-12-07T10:00:00-03:00'
slug: how-dario-threatens-the-world-to-get-his-control
translationKey: como-dario-ameaca-o-mundo-pra-conseguir-seu-controle
description: "Opinion: with LLMs flat on the S-curve and Anthropic defending a $1.6T Nasdaq valuation, the cryptography panic and China pivot look like Dario Amodei's play to force AI regulation."
tags:
- artificial-intelligence
- llms
- security
- law-and-regulation
draft: false
---

This piece is an **opinion column**. Connecting the political, financial, and strategic dots here involves speculation on my part, while every technical claim about benchmarks, SEC filings, formal math, quantum computing, and official advisories links straight to primary sources.

My starting premise is the exact same one I have been backing up with hard data for months: **LLMs have hit their ceiling**. Anyone who followed my [open-source verdict in LLM Benchmark v4](/en/2026/10/22/llm-benchmark-v4-the-open-source-verdict-as-of-oct-2026/) watched nearly 60 models converge into the same quality band; in [Benchmark v5](/en/2026/11/20/llm-benchmark-v5-how-much-does-it-cost-to-be-competent-enough/), all 16 commercial models shipped the exact same passing app with zero nudges while varying 95x in cost; and three days ago I showed [Qwen 4 35B running locally on my RTX 5090](/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/) at `99.9 / 100`.

Take a cold look at everything the frontier labs have shipped over the past six months: tighter quantizations, sparser MoEs, looped middle layers, prefix caching, and latency cuts. Those are welcome engineering optimizations (almost always trading a slice of raw capability for speed or cheaper inference), yet zero of them represent a fundamental breakthrough pushing the intelligence bar onto a higher plane.

Once the S-curve flattens out at the top and you have just gone public needing to defend a **$1.5 trillion-plus valuation**, you run into a massive narrative problem. And nobody has played that political chessboard more relentlessly than Anthropic CEO **Dario Amodei**.

![LLM training S-curve diagram showing the 2022-2024 training race followed by brutal diminishing returns and the 2026 plateau ceiling](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/s-curve-llms-en.png)

## Dario's campaign to "pace the frontier" and a $1.6 trillion Nasdaq incentive

For years now, Dario Amodei has carefully cultivated the persona of the "lone responsible adult in the room". From his broader essays like [*Machines of Loving Grace*](https://www.darioamodei.com/essay/machines-of-loving-grace) and [*The Adolescence of Technology*](https://www.darioamodei.com/essay/the-adolescence-of-technology) all the way to his explicit legislative blueprints [*We Must Pace the Frontier*](https://www.darioamodei.com/post/we-must-pace-the-frontier) (September 2026) and [*We Must Pace the Frontier, Part 2*](https://www.darioamodei.com/post/we-must-pace-the-frontier-part-2) (November 2026), his pitch marches in a straight line: frontier labs are advancing too fast and have to be slowed down under federal oversight.

![Anthropic CEO Dario Amodei speaking on stage at a TechCrunch conference](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/dario-photo.jpg)
*Anthropic CEO Dario Amodei. Photo: TechCrunch (CC BY 2.0).*

On paper, Dario asks for mandatory pre-training and pre-release risk assessments, embedded third-party evaluators inside AI labs, 60-to-90-day cooldowns, FAA-style government oversight, and even a **narrow federal antitrust exemption** so top labs can coordinate speed limits together (pairing Part 2 with a multi-week pretraining pause on Anthropic's next frontier model). In practice, anyone who has watched tech policy before recognizes the convenient side effect: heavy compliance rules drafted alongside incumbents build a regulatory moat that chokes smaller challengers and open-weight competitors.

Now lay Anthropic's own Wall Street calendar right next to that moral crusade. On November 19, 2026, Anthropic debuted on the Nasdaq under ticker **`ANT`** in the [largest IPO in market history](https://www.anthropic.com/news/ipo-close), pricing at **$83 a share** (`~$1.5 trillion` fully diluted valuation) and raising **$119.5 billion in gross proceeds** ($93.5 billion from the public float plus a concurrent $26 billion private placement bought by NVIDIA, AMD, TSMC, Broadcom, Micron, Google, and Microsoft, the textbook circular chip-financing loop).

Its Form S-1 exposed hundreds of billions of dollars in long-term data-center commitments, prompting NYU valuation professor **Aswath Damodaran** to warn that anything past $76 to $77 a share left zero margin for error even assuming an aggressive $1 trillion in annual revenue by 2036. With the first major post-IPO lock-up expiration landing on **December 15, 2026** (unlocking roughly **303 million insider shares**), keeping `ANT` trading north of $120 (`$1.6 trillion+` market cap) requires convincing Wall Street every single week that Claude is turning into an almost supernatural force.

### The theater of "recursive self-improvement" (RSI): just pull the plug

The centerpiece of that pitch to investors and lawmakers is **Recursive Self-Improvement** (**RSI**): the sci-fi notion of an AI designing and training a smarter successor in an unstoppable runaway loop beyond human control. From its May 2026 institute post [*When AI builds itself*](https://www.anthropic.com/institute/recursive-self-improvement) right into an amended [SEC Form S-1 filing](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm) dropped shortly before the IPO warning that Anthropic *"may imminently meet our definition of dramatically accelerated progress attributable to AI"*, the company keeps hinting that humanity is about to lose the steering wheel.

As researcher **Julia Turc** dissected cleanly in an excellent video published today examining the public evidence behind RSI, that framing serves three masters at once: it flatters the press with promises of restraint, pumps the stock multiple by hinting at an imminent singularity, and scares lawmakers into passing entry barriers.

{{< youtube id="npeTPuhI454" >}}

Once you look at the cold numbers unpacked in the video instead of the press releases, the runaway-god story falls apart:

* **Diminishing returns dressed up as an explosion (`loop gain < 1`):** competitors pointed out that Anthropic increased R&D spending **5x** over the past year for roughly **2x** in capability gains. Bragging that Claude writes 80% of internal merged code measures routine coding automation; even taking Anthropic's internal estimates at face value, the derived feedback loop gain sits near `0.6` (well short of the `1.0` mathematical threshold required for self-sustaining takeoff), picking low-hanging harness fruit once while zero models can edit their own weights in place or invent the next Transformer without humans supplying the scoring function.
* **Brutal physical friction and the "losing control" fallacy:** as François Chollet put it, *"exponential progress, meet exponential friction"*. Frontier training compute demand grows `5x` a year while global TSMC chip output grows `2.5x`, and every frontier training iteration takes **months** across massive GPU clusters. Claiming a lab "might lose control" of a training loop sounds ridiculous to any systems engineer: there is zero ghost escaping down an Ethernet cable; a frontier run is a scheduled batch job that dies the exact millisecond an engineer kills the cluster job or **throws the breaker at the power substation**.

### Staged dramas and a brick wall named Donald Trump

Whenever regulatory momentum cools off or Wall Street needs fresh fireworks, look at the suspicious string of manufactured dramas orbiting Anthropic:

* **Staged apocalyptic walkouts:** back in September, as I broke down in my piece on [misleading ads from OpenAI, Anthropic, and NVIDIA](/en/2026/09/09/propagandas-enganosas-da-openai-anthropic-nvidia/), former Anthropic staffers staged viral end-of-the-world resignations (complete with a doomer PR firm booking media hits the very next morning), teeing up the news cycle three days before Dario published Part 1 of *We Must Pace the Frontier*.
* **Noisy pure-math PR stunts right after the IPO:** first OpenAI trampled academic norms by trumpeting a partial Navier-Stokes breakthrough (drawing an open rebuke from 25 Fields Medalists); then, days after `ANT` began trading on Nasdaq in November, Anthropic's Levent Alpöge dumped 17.4 million lines of Lean 4 claiming a proof of the Riemann Hypothesis while joking on X about a "250,000+ page" draft, as I covered in my [technical breakdown of the Riemann proof](/en/2026/11/25/understanding-the-alleged-proof-of-the-riemann-hypothesis/).

Viewed in an academic vacuum, machine-checked formal proofs are genuinely neat artifacts. Inside a newly public lab's lobbying campaign, though, they pull double duty: shouting to the Nasdaq that *"capabilities still have no ceiling"* while letting executives pivot in the very next breath to savior mode: *"see how powerful we are becoming? Let us cooperate with Washington and regulate the frontier"*.

Except Act 1 slammed straight into the White House. **Donald Trump flatly refused to slow down or regulate AI**, mocking statutory guardrails on Truth Social (declaring that the only guardrail AI needs is *"a STRONG AND SMART President"*) and making it clear Washington would refuse to hit the brakes while competing against China.

![2x2 grid diagram tracing the four-act escalation from September to December 7, 2026, from viral walkouts and math stunts to cryptography panic and defending a $1.6T Nasdaq valuation](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/dario-escalation-en.png)

## Last week's escalation: putting internet encryption and Bitcoin in the crosshairs

Once abstract warnings about "losing control of AI" failed to budge Washington, watch what unfolded in rapid-fire succession last week, between **November 30 and December 5, 2026**:

1. **The post-quantum rumor mill (November 30):** Anthropic uploaded four Claude-assisted Lean 4 papers on lattice-based cryptography to GitHub ([`anthropics/formal-math/tree/main/lattices`](https://github.com/anthropics/formal-math/tree/main/lattices)), led by *"Galactic quasi-polynomial quantum algorithms for integral and module lattices"*. Within hours, social media rumors started claiming AI was on the verge of cracking even post-quantum encryption.
2. **Closed-door briefings and federal advisories (December 2):** word leaked that unreleased models at Anthropic and OpenAI had uncovered "mathematical weaknesses" in legacy encryption protecting parts of the internet. The [**NSA**](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/), alongside [**CISA and the White House cyber office (ONCD)**](https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities), issued an urgent advisory calling for an accelerated transition to post-quantum cryptography (explicitly citing frontier models' ability to *"solve some of the most complex and previously unsolved problems in the field of mathematics"*), backed simultaneously by a [nine-company coalition statement](https://www.anthropic.com/news/joint-statement-post-quantum-cryptography) from Amazon, Anthropic, Apple, Cloudflare, Google, Meta, Microsoft, OpenAI, and Oracle.
3. **Matthew Prince's gasoline and Bitcoin's capitulation:** right in the middle of feverish speculation over whether **RSA-2048** or elliptic curves like **P-256** had fallen, Cloudflare CEO **Matthew Prince** jumped onto X warning that he had been privately briefed on *"a big deal"*, telling followers to *"Assume anything that uses RSA or Elliptic Curve cryptography"*, and posting (before deleting) *"There are things worse than that"* when asked about RSA-2048. Because **Bitcoin** secures wallets and signatures with elliptic-curve cryptography (`secp256k1`), traders panicked in one of the most violent capitulations in crypto history: billions in cascading liquidations, $100B to $200B erased in hours, and Bitcoin plunging from $60,000 into the $41,000-to-$52,000 range.
4. **Official firefighters admitting nothing was broken (December 1 to 5):** once the market caught fire, Cloudflare's own cryptographers ([*Post-quantum cryptography is still safe*](https://blog.cloudflare.com/pq-is-still-safe/)) and [PQShield](https://pqshield.com/publications/did-anthropic-break-pqc-no-far-from-it-and-here-is-why/) showed post-quantum standards were untouched, and [**NIST** reaffirmed full confidence in FIPS 203/204/205 on December 3](https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security). CISA and the NSA's own release explicitly noted **zero immediate and widespread threat**. Rounding out the week on December 5, [**Anthropic and OpenAI published a joint statement**](https://www.anthropic.com/news/joint-statement-cryptography) urging calm, admitting the mathematical weaknesses had always existed, and noting their own internal PQC migration targets the first half of 2027.

Step back and look at that whole spectacle: zero bank vaults emptied, zero live TLS sessions cracked, zero Bitcoin wallets drained by an AI. Yet global panic had already done its job (while `ANT` shares held comfortably north of $120 as crypto bled out).

![2x2 chronological infographic mapping the six days of cryptography panic from November 30 to December 5, 2026 alongside the Bitcoin flash capitulation chart](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/crypto-panic-timeline-en.png)

## Why brute-forcing math has zero correlation with breaking real cryptography

From where I sit technically, my point stands untouched: LLMs are still at their ceiling, and last week's meltdown happened because **most people have zero mathematical intuition for the gulf between proving a famous conjecture and cracking modern cryptography**.

Start with what those **Navier-Stokes** and **Riemann Hypothesis** proofs actually were. No model woke up on a Sunday morning with a stroke of Ramanujan-style genius out of nowhere. Human mathematicians spent over a century mapping out the exact analytic machinery around both problems; aerospace engineers and number theorists already assumed both behaved as expected and engineered the modern world around them decades ago. Having a machine-checked proof closes an open academic chapter, while changing practically nothing in the physical world tomorrow morning.

Even more revealing is **how** the models got there: **guided brute force**. You spin up thousands of agent loops for weeks, burning billions of tokens (piling up 17.4 million lines of spaghetti Lean littered with dead scaffolding like `mdlJunk`), while the Lean 4 compiler acts as an instant step-by-step oracle answering *"this intermediate lemma type-checks"* or *"type mismatch on line 42"*.

> Guided brute force works when a step-by-step compiler tells you every time you get warmer. Modern cryptography is engineered specifically so no "getting warmer" trail exists.

When non-specialists assume *"if AI was smart enough to crack Riemann, cracking Bitcoin is just a matter of months"*, they slam straight into exponential math. In strong cryptography, missing a key by a single bit gives you zero partial credit. If a cipher carries `2^128` effective security, even if an AI discovers a genuine mathematical shortcut that **cuts the work in half**, you just went from `2^128` down to `2^127`: **something that took the entire age of the Universe to crack now takes half the age of the Universe**. That wins a major math prize on paper while remaining completely useless for opening a single wallet or TLS handshake.

Toss **"post-quantum"** wording into the headline and public panic doubles, because even fewer people have intuition for the physical limits of real quantum hardware:

![Open golden dilution refrigerator chandelier of an IBM Quantum System One cryostat in a laboratory](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/ibm-quantum-real.jpg)
*Inside a real quantum computer (IBM Quantum System One): keeping physical qubits coherent near absolute zero remains light-years away from the scale needed to break modern encryption. Photo: OJB Quantum (CC BY 4.0).*

* **Symmetric encryption (`AES-256`) laughs off even ideal quantum computers:** as I explained back in 2019 in [Akitando #66 on Quantum Supremacy](/2019/11/06/akitando-66-entendendo-supremacia-quantica/) and revisited this July in [Majorana 2 and Understanding Shor](/en/2026/07/12/quantum-news-majorana-2-and-understanding-shor/), symmetric ciphers like **AES-256** lack the hidden periodic group structure that Shor's algorithm exploits. The best an ideal quantum computer can ever achieve there is Grover's quadratic speedup, trimming `2^256` to `2^128` operations, which remains physically unbreakable.
* **Public-key encryption (`RSA-2048` and elliptic curves) needs millions of qubits nobody has:** Shor's algorithm has existed on paper since 1994 for prime factorization and discrete logs. The bottleneck has always been physical hardware: breaking real keys demands **millions of error-corrected physical qubits** sustaining thousands of clean logical qubits without decohering, whereas 2026's celebrated lab milestones barely hold parity for 22 seconds on a single isolated wire without demonstrating a single logic gate.
* **Anthropic's "Galactic" lattice punchline:** remember the rumor about post-quantum lattice cryptography (`ML-KEM` and `ML-DSA`)? That word ***Galactic*** right in Anthropic's own paper title is formal computer-science jargon for an algorithm whose constants are so astronomical that it can never run in our physical cosmos! As [Cloudflare](https://blog.cloudflare.com/pq-is-still-safe/) and [PQShield](https://pqshield.com/publications/did-anthropic-break-pqc-no-far-from-it-and-here-is-why/) calculated, attacking `ML-KEM` with that method requires **billions of logical qubits** and **well over `2^1000` quantum operations** (`~10^301`), inside an observable universe holding roughly **`10^80` atoms** (`~2^266`)! It runs orders of magnitude slower than attacks we already knew about, and the three companion papers in the same folder actually *strengthened* generic lattice security.

![2x2 infographic contrasting formal Lean 4 proofs against the true exponential scale of AES-256, RSA/ECC, and the >2^1000 cost outnumbering atoms in the universe in Anthropic's galactic lattice paper](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/crypto-scale-en.png)

### Vitalik Buterin's autopsy: "superhuman AI math" is just a 6,089-brick Lego tower

To put the final nail in the myth that AI has turned into a godlike mathematical oracle, read the [post on X](https://x.com/VitalikButerin/status/2129805681176051802) and the [deep technical essay Vitalik Buterin published today](https://vitalik.eth.limo/general/2026/12/07/what_ai_math_is_like_a_look_into_the_sub-n-log-n_multiplication_algorithm.html). As the creator of Ethereum (a multi-hundred-billion-dollar network whose entire security rests on elliptic curves and hashes), Vitalik popped the hood on one of these celebrated AI breakthroughs, the sub-`n log n` integer multiplication algorithm, to see what "superhuman AI math" actually looks like on the inside.

Translating the heavy algebra in his essay into plain engineering English: multiplying two giant `n`-digit numbers on paper (`1234 x 5678`) takes `n^2` steps; since the 1960s we have used the **Fast Fourier Transform (FFT)** to convert digits into waves, multiply them straight across pairwise, and drop the work near `O(n log n)`. To shave a hair off that 60-year-old benchmark, the AI invented zero alien mathematics: it grabbed textbook blocks that have sat on shelves for half a century (Rader prime-grid FFTs, Bluestein transforms, and multidimensional Walsh hypercubes) and bolted together a 3D maze of auxiliary "shear" swap wires just to **skip one single sub-step** inside a massive batch.

Want to guess the initial payoff of that Rube Goldberg contraption once you recurse it? The `log(n)` exponent dropped from `1` to **`1 - 2^-182`** (a microscopic shave with 54 zeros after the decimal point!), paid for by an ungodly mountain of extra additions that makes the algorithm millions of times worse on real silicon than the classic human code.

![Side-by-side visual comparison using Vitalik Buterin's diagrams: on the left, clean 1960s human FFT multiplication of 1234 x 5678; on the right, the 2026 AI algorithm's tangled shear wires and 3D cube overhead](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/vitalik-fft-vs-shear-en.png)

The most important part of Vitalik's piece is the **conclusion** he reaches at the end about algorithmic ceilings and the survival of cryptography:

* **Same old bricks, just juggling 6,089 in memory at once:** algorithm design looks like snapping together a few hundred familiar types of Lego bricks. A human mathematician can hold `5 to 9` objects in working memory at once, whereas AI holds `6,089` moving wires simultaneously; reading the output rarely sparks *"wow, I was an idiot for missing that"* and almost always feels like *"okay, I would have wired that up too if you gave me focus pills to read every subfield's papers and grind on it for 8,720 straight years"*.
* **Complexity creates its own "galactic" drag and hits steep diminishing returns:** every extra story added to the Lego tower multiplies constant-factor overhead exponentially, making the exact complexity that kept it out of human reach the reason it flops in real life (just like matrix multiplication, where only Strassen's 1969 shortcut ever proved practical and later drops down to AI's `O(n^2.25)` stayed galactic curiosities). As Vitalik puts it, **the jump from a smart high-school student to the year-2000 human frontier was plausibly more meaningful than the jump from the year-2000 frontier to "superintelligent god math"**, and going from `5` to `15` Lego bricks buys far more than going from `15` to `1,000`.
* **Cryptography survives intact because `P != NP`:** even if AI wires up a 20-brick sub-exponential shortcut that dents *current* parameter sizes on certain elliptic curves (much like the Quadratic Sieve and GNFS did to naive prime factoring decades ago), **very few cryptographic algorithms will ever be completely broken**. Increasingly convoluted attacks blow up their own constants until they turn self-defeating in the real world, while defenders simply **bump up key parameters** or shift signatures over to hash-based and symmetric primitives.

![2x2 infographic summarizing Vitalik Buterin's four takeaways: 6,089 familiar Lego bricks, the 1 - 2^-182 galactic overhead trap, diminishing returns past the year-2000 frontier, and cryptography surviving under P != NP](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/vitalik-lego-math-en.png)

## Conclusion: the perfect hostage and today's China pivot

Put all the pieces on the board together now (and again, reading strategic intent here is my own speculation based on the financial and political incentives sitting in plain sight).

Crying *"AI is entering RSI, turning into Skynet, and slipping out of our control"* sounded like a cheap sci-fi script: engineers knew you could always pull the power plug and the Trump White House brushed it off. By pivoting to **cryptography**, though, Dario Amodei may have stumbled onto **the ultimate hostage**: internet HTTPS security, the global banking system, classified state communications, and trillions of dollars in crypto assets.

Notice how slick the marketing is: at zero point do Dario or Anthropic claim *"we broke RSA"* or *"we broke post-quantum encryption"* (their own technical fine print admits the exact opposite). Instead, the whole play rests on whispering **"what if it's possible?"**. You brief defense officials behind closed doors on minor preexisting mathematical quirks, publish 283 pages of Lean 4 with *quantum* and *lattices* on the cover, pump the aura of magical capability around `ANT` stock, and let market panic do the heavy lifting.

![Aerial photograph of the National Security Agency headquarters at Fort Meade, Maryland](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/07/dario-controle/nsa-fort-meade.jpg)
*NSA headquarters at Fort Meade, Maryland: casting doubt on encryption turns any regulatory lobbying pitch into an immediate national-security matter. Photo: U.S. Government (Public Domain).*

I remain convinced that cracking real-world modern cryptography with LLMs is neither plausible nor physically reasonable. Yet cryptography strikes right at the nerve center of **national security**: even a theoretical question mark makes the NSA, CISA, NIST, and central bankers genuinely nervous.

Now look at the headline that just dropped **today, December 7**, on Bloomberg: [*Anthropic CEO Says US Shouldn't Pause AI Unless China Joins*](https://www.bloomberg.com/news/articles/2026-12-07/anthropic-ceo-says-us-shouldn-t-pause-ai-unless-china-joins). Fresh off putting Washington's intelligence agencies on high alert last week, Dario jumped onto X to recalibrate his pitch in the exact geopolitical language the White House actually listens to: now he says the U.S. must avoid any unilateral pause unless there is a *"truly global, verifiable pause"* that includes China. Right in the next breath, he admits the odds of Beijing signing onto that are *"very low"* and pitches his "realistic" alternative: **strong democratic regulations, chip export controls, crackdowns on model distillation, and mandatory lab security** to buy a one-to-two-year buffer.

> Once frontier LLMs flatten out at the top of the S-curve, model distillation is the exact shortcut open-source teams and smaller challengers use to match a $1.6 trillion giant at a fraction of the budget.

Wrapping federal licensing rules and anti-distillation crackdowns inside a "national-security defense against China" banner, days after a cryptography scare rattled the NSA and right ahead of a massive IPO lock-up unlock, closes the loop cleanly. Spooked defense officials walk into the Oval Office and pressure a once-reluctant president to finally build the regulatory moat protecting incumbents' trillion-dollar valuations.

Those AI-assisted math papers are neat formal-verification milestones, miles away from the digital apocalypse sold on social media last week. They carry zero practical correlation with cracking real encryption in the wild. The stage trick works on the broader public for one timeless human reason: when you lack the mathematical intuition to see the mechanism behind the curtain, you end up terrified of what you do not understand.
