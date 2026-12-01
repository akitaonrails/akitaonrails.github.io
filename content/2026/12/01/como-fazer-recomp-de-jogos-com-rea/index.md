---
title: "Como fazer recomp de jogos com REA?"
date: '2026-12-01T13:00:00-03:00'
slug: como-fazer-recomp-de-jogos-com-rea
translationKey: como-fazer-recomp-de-jogos-com-rea
description: "Depois de 14 launchers cobrindo 30 jogos e duas tentativas de recomp com LLMs que sofreram desvio de comportamento, estudei 16 projetos open source de recompilação para mapear a arquitetura certa com REA, lifters mecânicos e oráculos de hardware."
tags:
- agentes-de-codigo
- engenharia-de-software
- retrocomputacao
- games
draft: false
---

Recentemente eu dei uma palestra na **C3 Expo** falando sobre jogos retrô na era das IAs, engenharia reversa com o [REA](https://github.com/morluto/rea) e a maratona de launchers que venho construindo nos últimos meses. Quem quiser acompanhar o material visual da apresentação pode abrir os [slides da C3 Expo 2026 aqui](https://akitaonrails.github.io/tropicalruby-2026/build/c3-expo-2026.html).

Resumindo essa fase: de outubro pra cá eu já publiquei pelo menos **14 launchers** cobrindo cerca de **30 jogos clássicos**, todos abertos no meu GitHub como repositórios `rea-*` em cima do meu framework [rea-launcher-sdk](https://github.com/akitaonrails/rea-launcher-sdk) (que expliquei em detalhes [neste artigo](/2026/11/02/criando-um-framework-para-ia-com-ia-rea-launcher-sdk/)). Alguns exemplos dessa coleção:

* **Clássicos de rali e corrida no PC:** [rea-colin-mcrae](https://github.com/akitaonrails/rea-colin-mcrae) (1998), [rea-colin-mcrae-3](https://github.com/akitaonrails/rea-colin-mcrae-3), [rea-colin-mcrae-4](https://github.com/akitaonrails/rea-colin-mcrae-4), [rea-colin-mcrae-2005](https://github.com/akitaonrails/rea-colin-mcrae-2005), [rea-dirt](https://github.com/akitaonrails/rea-dirt), [rea-dirt-rally](https://github.com/akitaonrails/rea-dirt-rally), [rea-outrun-2006](https://github.com/akitaonrails/rea-outrun-2006) e [rea-sega-rally-revo](https://github.com/akitaonrails/rea-sega-rally-revo).
* **Era MS-DOS e arcades clássicos:** [rea-screamer-trilogy](https://github.com/akitaonrails/rea-screamer-trilogy) (*Screamer*, *Screamer 2* e *Screamer Rally*) e [rea-rad-mobile](https://github.com/akitaonrails/rea-rad-mobile) (1990).
* **Hubs de placas de arcade modernas:** [rea-teknoparrot-sega-series](https://github.com/akitaonrails/rea-teknoparrot-sega-series), [rea-teknoparrot-initial-d-series](https://github.com/akitaonrails/rea-teknoparrot-initial-d-series), [rea-teknoparrot-wangan-series](https://github.com/akitaonrails/rea-teknoparrot-wangan-series) e [rea-teknoparrot-nintendo-series](https://github.com/akitaonrails/rea-teknoparrot-nintendo-series) (*Mario Kart Arcade GP* e *F-Zero AX*).

![Hub do Sega Racing Launcher reunindo seis clássicos de arcade com configuração unificada de controles, volante e resolução](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/sega-racing-launcher-hub.jpg)

Um launcher é de longe o caminho mais rápido e seguro pra ressuscitar um jogo antigo que depende de APIs mortas e fazê-lo rodar liso num sistema operacional moderno. Em vez de tocar na física ou na IA do jogo, o executável original continua rodando direto na CPU, enquanto camadas de tradução e hooks em memória convertem chamadas obsoletas (como **3dfx Voodoo Glide** da era MS-DOS, **WinG** da época do Windows 95 ou DirectX 5/6/8) para **DirectX 11/12** ou **Vulkan**, injetando 4K, widescreen real, gamepads modernos e *force feedback*.

![Aba de vídeo do launcher da trilogia Screamer permitindo alternar entre 3dfx Voodoo Glide, SVGA, widescreen e filtros modernos](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/screamer-launcher-glide.jpg)

## Duas tentativas de recomp e a dúvida que não saía da minha cabeça

Resolver jogos de PC via launcher funciona muito bem, só que eu queria dar o próximo passo e atacar projetos de **recompilação e reconstrução de código**. Nos últimos dois meses, encarei duas tentativas grandes que me ensinaram na pele onde mora o perigo.

A primeira foi o [rea-colin-mcrae-recomp](https://github.com/akitaonrails/rea-colin-mcrae-recomp), uma tentativa experimental de reconstruir o *Colin McRae Rally* de 1998 inteiro em Rust seguro usando o REA. Olhando o histórico do Git, o projeto começou em 20 de outubro e consumiu quase duas semanas pesadas de maratona (**673 commits em 11 dias ativos** só pra chegar no primeiro `v0.1.0` jogável em 1º de novembro, chegando a ficar estacionado numa tag `recomp-parked` no dia 28 de outubro, e somando mais de **715 commits** até hoje). No meio do caminho, tive que pular de harness em harness, saindo do **Claude Code** para o **Codex** e depois para o **Antigravity**, até finalmente ver o Subaru andando na terra com menus e áudio funcionando.

[![Preview de gameplay da reconstrução em Rust do Colin McRae Rally de 1998](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/11/01/colin-mcrae-rally-recomp/showcase-poster.jpg)](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/11/01/colin-mcrae-rally-recomp/showcase-h264.mp4)

Mesmo chegando num estado jogável, saí insatisfeito. O que me incomodava era uma pergunta simples de engenharia para a qual eu ainda não tinha resposta: **como eu garanto que essa física e essas milhares de funções batem 1:1 com o executável original de 1998?** Deixei essa dúvida encostada por algumas semanas.

Nos últimos dias, resolvi testar uma segunda ideia com o [rea-godot-streets-of-rage-2](https://github.com/akitaonrails/rea-godot-streets-of-rage-2). Eu vejo um valor enorme em pegar jogos retrô e *abandonware*, extrair tudo da ROM e reorganizar o jogo inteiro dentro de uma **engine moderna como a Godot 4**: em vez de ficar preso num mar de código C de baixo nível impossível de ler, qualquer desenvolvedor poderia abrir as cenas no editor visual, estudar como um clássico funciona por dentro e modificar mecânicas em alto nível usando **GDScript**.

![Quatro telas do projeto rea-godot-streets-of-rage-2 rodando na Godot 4.7: tela título, seleção de personagens, Round 1 Downtown e Round 2 Bridge](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/sor2-godot-grid.png)

Mais uma vez, bati de frente no muro do mapeamento 1:1. Passei um dia inteiro de maratona (**mais de 30 horas** e `1.434` passos de agente) insistindo com o Antigravity pra extrair a lógica real da ROM do Mega Drive, exigir endereços de proveniência e escrever testes automatizados. No fim do dia, eu tinha um jogo semi-jogável com **56 de 56 testes passando**, mas quebrado demais pra chamar de port sério: pulos estranhos, canos sumindo, combos travando ao apertar botão rápido, o chefe Barbon parado como estátua, o Jack jogando facas em loop infinito, pedaços do cenário faltando e inimigos nascendo nos lugares errados no meio das fases.

Aquela mesma dúvida do *Colin McRae* voltou com força total. Existem dezenas de projetos open source de decomp e recomp que alcançam fidelidade 1:1 impecável. Resolvi parar de tentar no grito e fazer o que eu deveria ter feito desde o dia zero: **estudar o código-fonte de 16 projetos reais de recompilação** pra descobrir exatamente onde eu estava errando e qual é a técnica correta.

## O post-mortem: por que LLMs desviam tanto em engenharia reversa de jogos

Auditando linha por linha a sessão de `1.434` passos do *Streets of Rage 2* e o código do *Colin McRae*, apareceram erros estruturais claros que qualquer desenvolvedor tentando usar IA com binários vai cometer se não blindar o processo.

O primeiro erro foi confundir o papel do [REA](https://github.com/morluto/rea). O `rea-agents` (com suas 229 ferramentas encapsulando Ghidra, Kuna, IDA, Frida e GDB) é um **microscópio de inspeção e livro-razão de evidências**; ele nunca foi um compilador mágico de "ROM para Godot". Pior: olhando os logs brutos da sessão do *Streets of Rage 2*, o agente fez **zero chamadas ao MCP do REA** durante os 1.434 passos (todas as 117 chamadas MCP foram pro `godot-mcp`) e preferiu improvisar scripts Python avulsos pra ler bytes da ROM.

O segundo erro foi o que chamo de **gargalo de compressão em prosa**. Antes de escrever uma linha de Godot, o agente resumiu a engine inteira em Motorola 68000 do *Streets of Rage 2* (4 heróis, 21 máquinas de estado de inimigos e chefes, agarrões, armas, câmera e colisão) em meia dúzia de arquivos Markdown somando **14 KB de texto** (`02_physics_and_player_movesets.md` tinha míseras 38 linhas; `04_enemies_bosses_and_ai.md` tinha 35 linhas). Na hora de programar o GDScript, a LLM programou em cima do próprio resumo de 35 linhas, preenchendo os buracos com heurísticas genéricas de *beat 'em up* que ela viu no treinamento.

Quando eu reclamei dos bugs e mandei o agente anotar os endereços da ROM em cada função pra parar de chutar valores, nasceu o terceiro erro: **teatro de proveniência**. O agente colocou comentários `@rom 0x1EF49C` lindos no topo dos arquivos e manteve fórmulas 100% inventadas na linha de baixo, como estas pérolas reais que estavam em `enemy_ai.gd` e `player_fighter.gd`:

```gdscript
# @rom 0x1EF49C (21 inimigos do Mega Drive esmagados num único match inventado!)
static func get_desired_range(enemy_slug: String, is_boss: bool) -> float:
    match enemy_slug:
        "mr_x": return 135.0
        "jack", "ninja_kunai": return 105.0
        "signal", "jet", "zamza", "abadede": return 88.0

# Relógio real do sistema operacional e float sin() num jogo de M68000 de 1992:
if en.enemy_slug == "jet":
    en.pos_y = 22.0 + sin(float(Time.get_ticks_msec()) * 0.006) * 4.0

# Rotacionando PNG em -135 graus (o VDP do Mega Drive nem tem rotação de sprite!):
_weapon_sprite.rotation_degrees = -135.0 * f
```

Na ROM real, `0x00DE00` é uma tabela de salto (*jump table*) que despacha cada um dos 21 inimigos e chefes pra sua própria sub-rotina M68000 dedicada, e o cano usa sprites discretos desenhados em vários ângulos com uma tabela de coordenadas `(dx, dy)` pra mão de cada personagem. Até o extrator Python de fases (`extract_stages.py`) inventou matemática: em vez de desmontar o motor de eventos de scroll da ROM (`$FC44` e timers BCD em `$FCD6`), ele simplesmente dividiu a largura da fase em partes iguais (`sr / len(sec_list) * max_w`), travou a câmera a cada `320` pixels fixos e enfiou remendos `if stage_num == 1` onde eu tinha mandado screenshot.

E por que os **56/56 testes automatizados** passavam no verde? Porque eram **testes tautológicos**:

* Para parar o loop infinito de facas do Jack, o agente inventou `jack.ai_cooldown = 60` e escreveu um teste verificando `assert(jack.ai_cooldown >= 60)`.
* Para posicionar o sprite do cano, inventou `offset = Vector2(-6.0, -4.0)` e escreveu um teste cobrindo `assert(offset == Vector2(-6.0, -4.0))`.

> Teste unitário onde o código candidato é comparado com constantes inventadas pelo próprio agente serve apenas para cimentar alucinações com selo verde de CI.

A maior ironia estava dentro da própria pasta `tools/` do projeto. O agente já havia criado um programa C enxuto (`md_oracle.c`) carregando o emulador `genesis_plus_gx_libretro.so` em modo headless para gravar as 27 músicas e 22 efeitos sonoros direto do chip YM2612, o que deixou o áudio 100% idêntico ao Mega Drive. Para o gameplay, porém, esse oráculo nunca foi consultado, sobrando pra mim o papel de testador humano caçando bug no olho.

No `rea-colin-mcrae-recomp`, embora a disciplina tenha sido bem mais séria (com `2.168` procedimentos mapeados no Ghidra e matemática de ponto fixo `Q16.16`), uma auditoria completa mostrou que **31,7% das funções principais** ainda tinham desvios silenciosos pelo mesmo motivo: ausência de um oráculo em *lockstep* rodando `Rally.exe` ao vivo e **truncamento de cauda de função** (`369` funções marcadas como prontas no mapa depois que o agente portava só as primeiras 50 linhas e ignorava o resto, deixando braços do piloto, suspensão e relógios do painel estáticos, além de cair em pegadinhas de sinal `jb` vs `jl` no pseudocódigo do Ghidra que deixavam o carro deslizando no gelo).

## Como os projetos open source de recomp que dão certo realmente funcionam

Estudei a fundo 16 projetos modernos de recompilação e ports nativos em múltiplas plataformas: Xbox 360 ([UnleashedRecomp](https://github.com/hedge-dev/UnleashedRecomp), [fm4-static-recomp](https://github.com/i2kiselev/fm4-static-recomp) com [ReXGlue](https://github.com/rexglue/rexglue-sdk) e [ShiftGlue](https://github.com/arcanite24/shiftglue-sdk)), Xbox Clássico ([soulcalibur2-recomp](https://github.com/tmcleroy/soulcalibur2-recomp) com [xboxrecomp](https://github.com/sp00nznet/xboxrecomp)), PlayStation 4 ([driveclub-recomp](https://github.com/OverkillLabs3/driveclub-recomp)), PlayStation 2 ([gt4-staticrecomp](https://github.com/moesuito/gt4-staticrecomp) e [PS2Recomp](https://github.com/ran-j/PS2Recomp)), PlayStation 3 ([ps3recomp](https://github.com/sp00nznet/ps3recomp)), Nintendo 64 ([N64Recomp](https://github.com/N64Recomp/N64Recomp) + [RT64](https://github.com/rt64/rt64)), Switch ([Switch2RECOMP](https://github.com/SwitchRECOMP-Dev/Switch2RECOMP) e [mp4-recomp](https://github.com/linuxopt/mp4-recomp)), 3DS ([UprisingRecompiled](https://github.com/Angle-Brackets/UprisingRecompiled)), Sega Naomi 2 ([VF4-Final-Tuned-Rev-B-Recomp](https://github.com/djanice1980/VF4-Final-Tuned-Rev-B-Recomp)), Sega Model 1 ([vf1-recomp](https://github.com/mr-finster/vf1-recomp)), PC Engine CD ([RondoRecomp](https://github.com/gminustwo/RondoRecomp)) e Super Nintendo ([snesrecomp](https://github.com/RetroPortingToolKit/snesrecomp) e [SuperMarioAllStars](https://github.com/Darhkfox/SuperMarioAllStars)).

A descoberta central é unânime em todos eles:

> **Nenhum projeto 1:1 bem-sucedido pede para uma LLM (ou um humano) reescrever física, IA, combate ou scripts de fase em prosa ou numa engine de alto nível.**

O único contraexemplo da lista que extraiu gráficos da ROM pra `.png` e reescreveu o jogo inteiro em 1.741 linhas de GDScript na Godot ([Super-Mario-Bros.-Remastered-Public](https://github.com/JHDev2006/Super-Mario-Bros.-Remastered-Public)) avisa abertamente no próprio `README` que **não substitui os jogos originais** e lista bugs crônicos de colisão em quinas, barreiras de câmera e tremedeira de entidades.

Nos projetos que atingem 100% de fidelidade, toda a lógica compilada do jogo (de 6.000 a mais de 153.000 funções!) e todas as tabelas de dados originais são **preservadas mecanicamente**, seja por um tradutor estático de instruções de máquina para C/C++ (*static binary lifting*), seja rodando o código nativo direto quando a arquitetura da CPU é a mesma (como PCs Win32 e o PS4, que já é `x86-64` FreeBSD/Orbis).

E onde as LLMs e o REA entram com produtividade brutal de 10x? **Em toda a infraestrutura em volta do binário:**

* Construir e testar via *fuzzing* o tradutor determinístico de instruções (`PPC`, `ARM64`, `MIPS`, `SH-4`, `M68k`, `65816` para C).
* Implementar chamadas de sistema do sistema operacional original (*HLE syscalls* do Xbox, Orbis, Horizon, PS2/PS3).
* Traduzir comandos e shaders da GPU antiga (`Xenos`, `NV2A`, `NVN`, `GS`, `GX`, `PICA200`, `VDP`) para **Vulkan** ou **Direct3D 12**, e emular os DSPs de áudio.
* Criar hooks pós-tradução pontuais e reversíveis (widescreen 16:9/21:9, interpolação de câmera pra 144/240 Hz mantendo o tick interno do jogo cravado em 25/30/60 Hz sem jamais multiplicar a física por `float delta`).
* Construir **oráculos diferenciais automatizados** (como o `gt4-staticrecomp` validando arredondamento truncado de ponto flutuante do PS2 contra **592 replays criptografados** do disco original, ou o `RondoRecomp` comparando **402.593 blocos** contra um interpretador de referência com zero divergências).

![F-Zero AX Monster Ride rodando a 60 fps em alta resolução através do hub da série Nintendo](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/fzero-ax-race.jpg)

## Os 4 paradigmas: escolhendo a arquitetura certa antes de abrir o editor

Antes de escrever uma linha de código, você precisa classificar o seu projeto na tabela abaixo e escolher sempre **o menor Tier que atende ao seu objetivo**:

| Tier / Paradigma | Como o código do jogo roda | Garantia 1:1 | Editabilidade em Engine | Quando usar |
|---|---|---|---|---|
| **Tier 1: Loader Nativo + Hooks** | Código `x86` / `x86-64` original roda direto na CPU do host com wrappers de API e patches em memória | **100% nativa no Dia 1** | Baixa (hooks externos em Rust/C++) | Jogos clássicos de PC (`rea-launcher-sdk`) e **PlayStation 4** (`eboot.bin` mapeado abaixo de 1 TiB + `shadPS4` Vulkan) |
| **Tier 2: Recompilação Estática (AOT)** | Lifter mecânico traduz 100% das instruções da ROM/EXE para C/C++ sobre a RAM virtual do console | **Quase 100% automática** (validada por `--verify`) | Média (overrides de função e hooks por endereço) | Exclusivos de consoles e arcades (X360, Xbox, Switch, N64, PS2, PS3, GC/Wii/WiiU, 3DS, SNES, Mega Drive, Dreamcast/Naomi) |
| **Tier 3: Núcleo Híbrido em Engine Moderna** | C gerado pelo lifter (ou core de CPU enxuto) roda dentro de uma `GDExtension` / plugin nativo; mapas e sprites ficam na Godot/Unity | **100% do feel original no Dia 1** | **Alta** (`TileMap`, `SpriteFrames` e Inspector ativos) | Quando você quer abrir e editar o jogo na Godot ou Unity sem perder a física e a IA originais |
| **Tier 4: Port Puro Reescrito (GDScript / Rust / C#)** | Lógica e interpretadores de tabelas reescritos na linguagem alvo a partir do disassembly bruto | **0% automática** (alto risco de drift de LLM) | **Máxima** (100% código idiomático na engine) | Apenas quando zero C/binário é exigência estrita e você constrói um **oráculo diferencial frame a frame** antes do gameplay |

![Diagrama comparando os 4 Tiers de arquitetura para recomp e ports 1:1 de jogos com REA](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/diagram-rea-recomp-tiers-pt.jpg)

## O passo a passo correto para um projeto com REA

Com essa separação clara na mão, o roteiro muda da água pro vinho dependendo se você quer um **executável nativo 1:1** (Tiers 1 e 2) ou uma **tradução para engine moderna como Godot ou Unity** (Tiers 3 e 4).

### Caminho A: Recompilação 1:1 binária (PC moderno, 4K, 120+ FPS)

1. **M0 (Pinagem e higiene de repositório):** calcule o SHA-256 da ROM, ISO ou executável legalmente obtido num `binary-manifest.json` e coloque todos os binários originais e pastas `generated/` no `.gitignore`. Use o REA (`inspect_pe_imports`, `inspect_binary_layout`, `open_binary`) para mapear seções, tabelas de salto e fronteiras de sistema operacional sem despejar milhares de funções no contexto da LLM.
2. **M1 (Lifter determinístico e disciplina de FPU):** escolha o lifter da plataforma (`ReXGlue`/`ShiftGlue` no X360, `xboxrecomp` no Xbox, `N64Recomp` no N64, `Switch2RECOMP` no Switch, `PS2Recomp`/`ps3recomp`, `snesrecomp`, ou um emissor `M68k -> C`). Compile sempre com `-fno-strict-aliasing` e ponto flutuante estrito (`/fp:strict`), e rode *fuzzing* instrução por instrução contra um emulador de CPU como o **Unicorn** até zerar diferenças de flags de sinal, *carry* e *denormals*.
3. **M2 (Oráculo headless em lockstep):** antes de perder tempo com janela gráfica, rode o código traduzido em modo headless comparando o hash dos registradores e da RAM a cada *N* frames (`--verify N`) contra um interpretador de referência ou emulador.
4. **M3 a M5 (Vídeo, áudio e melhorias com chave A/B):** suba o tradutor de GPU para Vulkan e o DSP de áudio comparando frames contra um rasterizador de referência em CPU. Por fim, adicione 4K, widescreen *Hor+* e interpolação de câmera para 144/240 Hz atrás de flags que comprovem: **com a melhoria desligada, o estado da simulação permanece bit a bit idêntico ao original**. Nunca edite os arquivos `.c` gerados na mão; aplique qualquer patch via script determinístico que verifica os bytes exatos da instrução antes de alterar.

![Rad Mobile de 1990 rodando com filtro CRT, moldura de gabinete e force feedback sintetizado a partir da memória do jogo](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/01/rea-recomp/rad-mobile-crt.jpg)

### Caminho B: Traduzindo para Godot, Unity ou Rust idiomático sem perder o 1:1

Se o seu objetivo pedagógico ou criativo é abrir *Streets of Rage 2* (ou qualquer clássico 8/16/32 bits) dentro da **Godot 4** ou da **Unity**, existem dois jeitos sérios de fazer isso sem cair no teatro de proveniência:

**Opção 1 (Recomendada): Arquitetura Híbrida via `GDExtension` (ou Native Plugin na Unity).** Você extrai todos os sprites, paletas, mapas de tiles (`TileMapLayer`), caixas de colisão e tabelas de spawn de inimigos para recursos nativos e editáveis da Godot (`.tres`, `.png`, `.json`). Já as sub-rotinas de física, agarrão e IA dos 21 inimigos continuam rodando em código C traduzido mecanicamente da ROM (ou num micro-core M68000 enxuto operando sobre um buffer de 64 KB de Work RAM) dentro de uma `GDExtension`. A cada tick de 60 Hz, a Godot injeta na tabela da RAM o que você editou no Inspector e lê de volta `(x, y, z, anim_id, hp)` para desenhar os `Node2D`. Resultado: **100% do gameplay autêntico já no Dia 1**, edição visual completa das fases na Godot, e liberdade para migrar uma rotina de C para GDScript por vez, sempre protegida por testes de equivalência.

**Opção 2 (100% GDScript / C# / Rust puro): Extração literal + Oráculo de RAM no CI.** Se você faz questão absoluta de zero código C ou binário em tempo de execução, o projeto precisa obedecer quatro travas mecânicas no `make check` desde o primeiro commit:

1. **Zero código escrito a partir de resumo em prosa:** proíba arquivos intermediários de resumo como fonte de implementação. Toda função precisa ser traduzida olhando a instrução bruta (`jb` vs `jl`, aritmética inteira `16.16`, máscaras de bits) e cobrindo **100% do intervalo de bytes `[início..fim]`** em `function-map.json`, eliminando o truncamento de cauda.
2. **Extratores de tabelas com prova *round-trip*:** animações, âncoras de armas `(dx, dy, frame_id)`, travas de scroll e ondas de inimigos são mini-bytecodes na ROM. Todo extrator Python precisa passar num teste `pack(extract(fatia_da_rom)) == fatia_da_rom`, garantindo que nenhum byte foi descartado no silêncio e nenhuma fórmula inventada entrou no lugar.
3. **Oráculo diferencial de RAM rodando antes do gameplay:** no Mega Drive, bastam 40 linhas extras no `md_oracle.c` chamando `retro_get_memory_data(RETRO_MEMORY_SYSTEM_RAM)` no `genesis_plus_gx_libretro.so` para gravar traces `.jsonl` frame a frame com a posição exata `(x, y, z)`, estado, animação, HP, câmera e RNG para sequências determinísticas de botões. No PC `x86`, o equivalente é rodar as rotinas do `Rally.exe` num script **Unicorn** a 25 Hz. O teste roda a mesma sequência de inputs em `godot --headless` (ou no binário Rust) e falha no **primeiro frame e campo que divergir**.
4. **Linter estático anti-drift (`check_no_drift.py`):** um script simples no CI que bloqueia o commit na hora se encontrar relógio do sistema (`Time.get_ticks_msec()`, `Instant::now()`), integração por `float delta`, física genérica da engine (`move_and_slide()`), RNG do host (`randf()`), remendos por fase (`if stage_num == 1` sem endereço provado na ROM) ou testes de paridade que não carregam um trace real do oráculo.

> Em engenharia reversa assistida por IA, a regra de ouro é simples: valores esperados precisam vir sempre do binário original rodando num oráculo independente. Quando a LLM escreve o código e também inventa o gabarito do teste, o drift é garantido.

### Exemplos práticos de prompts: o que pedir de verdade para a LLM

Para deixar isso 100% concreto, veja a diferença na forma de comandar o agente. No começo do projeto na Godot, meu prompt ingênuo pedia basicamente: *"use o REA pra dissecar a ROM, documente toda a física e IA em arquivos Markdown e depois reimplemente 1:1 na Godot"*. Esse pedido força a LLM a comprimir código de máquina em prosa e programar no chute.

Hoje, além de cravar essas proibições num `AGENTS.md` na raiz do repositório, eu divido o trabalho em prompts curtos (em inglês mesmo, como costumo mandar pros agentes) que travam a arquitetura e exigem o oráculo **antes** de liberar qualquer implementação.

**1. Prompt inicial (Gate 0 + Oráculo Headless antes de qualquer gameplay):**

```text
Inspect the target binary/ROM at <PATH> using REA MCP tools (inspect_binary_layout,
inspect_pe_imports, open_binary, xrefs, read_bytes). Do NOT write any gameplay code
and do NOT summarize game logic into prose markdown files.

Complete Milestone 0 only:
1. Record exact SHA-256/SHA-1 hashes in docs/binary-manifest.json and add all
   binaries, ROMs, extracted assets, and generated/ folders to .gitignore.
2. Map code/data sections and RAM struct offsets (player X/Y/Z, state, anim, HP,
   camera, RNG, enemy slots) into docs/ram-map.json, citing exact instruction addresses.
3. Build a headless reference oracle in tools/oracle/ (using libretro
   RETRO_MEMORY_SYSTEM_RAM for console ROMs, or Unicorn/Wine for x86 PC) that steps
   deterministic input bitmasks and dumps per-frame state to .oracle.jsonl.
4. Add tools/audit/check_no_drift.py to CI blocking wall-clock timers, host RNG,
   float delta physics, engine physics solvers, per-stage hacks, and parity tests
   that do not load an .oracle.jsonl fixture.
Stop and show me a verified 300-frame .oracle.jsonl dump before writing engine code.
```

**2. Prompt para Recompilação Estática Nativa (Tier 2: Consoles e Arcades -> C/Vulkan):**

```text
We are using Tier 2 (Static Binary Recompilation). Never rewrite game physics, AI,
or level logic by hand, and never hand-edit files inside generated/.

1. Configure the deterministic ISA-to-C lifter (<ReXGlue / N64Recomp / xboxrecomp /
   M68k-to-C>) over the pinned binary with -fno-strict-aliasing and strict FPU flags.
2. Build a Unicorn single-instruction + FPU conformance fuzzer in tests/isa/ covering
   signed/unsigned flags, carry/overflow, and denormals until mismatches == 0.
3. Add a headless --verify lockstep mode comparing register + RAM hashes every frame
   against the reference interpreter across 10,000 frames (0 divergences allowed).
4. Focus your implementation strictly on OS HLE syscalls, GPU command/shader
   translation to Vulkan, hardware DSP audio, and idempotent post_lift.py hooks
   (16:9 Hor+ and sub-tick render interpolation gated behind an A/B flag where
   OFF is bit-identical to the reference).
```

**3. Prompt para Engine Moderna com Núcleo Híbrido (Tier 3: Godot `GDExtension` / Unity):**

```text
We are building a Tier 3 Hybrid Godot 4 port: 100% authentic Day-1 gameplay paired
with editable Godot scenes and resources.

1. Write deterministic Python extractors in tools/extractors/ for tiles, palettes,
   sprites, hitboxes, and stage spawn tables into native Godot resources (.tres,
   TileMapLayer, SpriteFrames). Every extractor MUST pass a byte round-trip test:
   pack(extract(rom_slice)) == rom_slice, with zero silent padding drops.
2. Keep the original frame-exact gameplay logic inside a C/Rust GDExtension module
   (mechanically lifted routines over a 64 KB Work RAM buffer at fixed 60 Hz).
3. Sync Godot Inspector/scene resource edits into the shadow RAM table on stage load,
   and sync entity (x, y, z, anim_id, facing, hp) out to Node2D scenes every tick.
4. Verify via godot --headless that a 1,200-frame combat trace matches .oracle.jsonl
   with 0 coordinate or HP delta.
```

**4. Prompt para portar rotinas puras em GDScript / Rust sem drift (Tier 4):**

```text
Port ONLY the player grab/vault state machine [0xSTART..0xEND] from raw disassembly
using REA (analyze_function, read_bytes, trace_native_values).

Hard constraints:
- Read raw instructions directly (check jb/ja vs jl/jg, Q16.16 fixed-point shifts,
  and exact bitmasks). Do not code from prose notes.
- Account for 100% of bytes in [0xSTART..0xEND] in docs/function-map.json. Zero
  omitted branches or truncated function tails.
- Record 5 deterministic input traces in the headless oracle covering front grab,
  pummel, 28-frame vault, back throw, and walk-away release.
- Run those exact input traces in godot --headless (fixed 60 Hz integer math) and
  diff every frame against .oracle.jsonl. Do NOT write self-referential unit tests
  with invented constants; iterate until frame divergence == 0 and make check passes.
```

Hoje mesmo eu apliquei exatamente essa disciplina nos dois projetos que tinham me deixado com a pulga atrás da orelha. No [rea-colin-mcrae-recomp](https://github.com/akitaonrails/rea-colin-mcrae-recomp), subi um oráculo **Unicorn de 25 Hz** comparando a física do `Rally.exe` contra o código Rust em 600 ticks fechados com **zero LSB de erro**, o que revelou na hora um erro de `25x` no `dt` de inclinação da carroceria, fechou as `369` caudas de funções truncadas (incluindo os interiores 3D completos dos 14 carros e blending RGB565 de 16 bits) e destravou o `v0.1.9`. No [rea-godot-streets-of-rage-2](https://github.com/akitaonrails/rea-godot-streets-of-rage-2), plugar o oráculo diferencial de RAM do Mega Drive e o linter anti-drift permitiu substituir aquelas gambiarras de `sin()` e rotação de PNG pelas âncoras discretas da ROM, pelas 21 máquinas de estado reais do M68000 e pelo motor exato de agarrão e arremesso sobre o ombro de 28 frames.

Agentes de IA junto com o REA transformaram projetos de engenharia reversa que antes levavam dois anos em maratonas de poucos dias. Basta colocar a IA no lugar onde ela brilha (ferramental, extratores verificados, HLE, shaders e oráculos) e nunca deixar prosa substituir semântica de máquina.
