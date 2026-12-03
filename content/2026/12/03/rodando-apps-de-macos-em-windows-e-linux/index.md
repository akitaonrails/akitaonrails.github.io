---
title: "Rodando apps de MacOS em Windows e Linux"
date: '2026-12-03T11:00:00-03:00'
slug: rodando-apps-de-macos-em-windows-e-linux
translationKey: rodando-apps-de-macos-em-windows-e-linux
description: "Transformei o WSM no WSML para rodar aplicativos de macOS Tahoe em janelas Wayland nativas no Linux e Hyprland usando aceleração Metal sobre Vulkan via reims-vgpu, medindo consumo real de RAM e as limitações de x86_64 e Xcode."
tags:
- linux
- omarchy
- apple
- open-source
draft: false
---

Ontem eu bati o olho num tweet mostrando um projeto open source novo chamado [**WSM** (*Windows Subsystem for macOS*)](https://github.com/mxhm11cr/WSM) e parei tudo pra olhar o código. A proposta lembra na hora o que o WSLg faz com aplicativos gráficos de Linux dentro do Windows: em vez de prender você dentro da tela inteira de uma máquina virtual de macOS, o WSM sobe um runtime macOS invisível em segundo plano (usando o hypervisor `WHPX` do Windows) e projeta cada aplicativo de Mac na sua própria janela individual na área de trabalho do Windows, com ícone na barra de tarefas, área de transferência compartilhada, áudio via WASAPI e pastas do Windows montadas dentro do sistema convidado.

Eu sempre gostei dessa área de interoperabilidade entre sistemas operacionais. Lá atrás, na época em que eu gravava vídeos pro YouTube, cheguei a publicar o [Akitando #137 sobre games em máquina virtual com GPU Passthrough](/2023/02/01/akitando-137-games-em-maquina-virtual-com-gpu-passthrough-entendendo-qemu-kvm-libvirt/), dissecando como funciona passar uma placa de vídeo inteira pro QEMU/KVM e libvirt.

## Do GPU Passthrough ao Reims vGPU (Metal sobre Vulkan)

O **GPU Passthrough** tradicional via VFIO continua sendo o jeito mais bruto de entregar desempenho gráfico quase nativo para uma VM, só que também é disparado o método mais chato e inconveniente de conviver no dia a dia. Ele funciona na base do tudo ou nada: você precisa isolar a GPU inteira no barramento PCIe para entregá-la à máquina virtual. Isso obriga o sistema host a viver pendurado numa segunda GPU (geralmente o vídeo integrado do processador) e, enquanto a VM estiver aberta, o seu Linux ou Windows perde 100% do acesso à placa de vídeo principal. No caso específico do macOS em `x86_64`, o cenário era ainda pior, já que a Apple nunca teve drivers para GPUs NVIDIA RTX modernas.

Nos últimos anos, essa equação mudou bastante com o avanço de drivers de **paravirtualização gráfica**, onde chamadas da API gráfica da VM atravessam uma ponte de memória compartilhada e viram chamadas nativas no driver do host. No mundo macOS dentro do QEMU, a peça que destravou o WSM é o projeto experimental [**reims-vgpu**](https://github.com/steelbrain/reims-vgpu):

* **No convidado macOS:** a imagem de boot do OpenCore injeta kexts customizados e um bundle de usuário que expõem uma placa PCI virtual (`reims-graphics-pci`, ID `1234:5247`) reconhecida pelo sistema da Apple como uma GPU **Metal 3**, sem alterar um único arquivo da partição do macOS.
* **Na ponte QEMU / Memória:** quando o `WindowServer` ou um aplicativo faz chamadas da API **Apple Metal**, o driver serializa os comandos e shaders em anéis de memória compartilhados sem cópia (*zero-copy*, via `/dev/udmabuf` no Linux 7.2+).
* **No host (Windows ou Linux):** dentro de um QEMU customizado, a biblioteca `libreims_vgpu` roda o runtime **`metal2vulkan`**, traduzindo chamadas e shaders de Metal diretamente para **Vulkan 1.3+** no driver da sua placa física (NVIDIA ou AMD RADV), enquanto o seu desktop principal continua usando a mesma GPU normalmente.

![Diagrama comparando o GPU Passthrough tradicional via VFIO com a paravirtualização Metal sobre Vulkan do Reims vGPU e WSML](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/wsml/diagram-reims-vgpu-pt.jpg)

## Criando o WSML: "Windows Subsystem for MacOS on Linux"

Assim que entendi a arquitetura do WSM no Windows, resolvi fazer um fork e construir a minha própria versão nativa para Linux: o [**WSML** (*Windows Subsystem for MacOS on Linux*)](https://github.com/akitaonrails/WSM-Linux). Sim, o nome é uma salada de palavras absurda de propósito, escolhida simplesmente porque soava engraçado.

![Assistente de configuração inicial do WSML preparando a instalação limpa do macOS Tahoe 26.7.3 baixado direto da Apple](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/wsml/wsml-setup-wizard.jpg)

No **WSML**, arranquei todas as camadas exclusivas do Windows (`WHPX`, `Direct3D 11`/`DirectComposition`, `WASAPI`, `Edge WebView2` e atalhos `.lnk`) e reescrevi a pilha inteira em C++20 para **Wayland, Vulkan, PipeWire e KVM**, empacotada num único `AppImage` de ~54 MB (e no pacote `wsml-bin` no AUR para Arch/Omarchy). O assistente inicial não redistribui um único byte da Apple: ele baixa a imagem oficial de recuperação do **macOS Tahoe** direto dos servidores da Apple na sua máquina e provisiona tudo sozinho.

Depois de instalado, qualquer `.dmg`, `.pkg` ou `.app` que você arrastar para o gerenciador (ou abrir com dois cliques no gerenciador de arquivos) vira um aplicativo comum no lançador do seu Linux (`Super + Space` no Omarchy), com ícone próprio, áudio via PipeWire, área de transferência Wayland bidirecional e acesso controlado aos seus arquivos em `~/Linux` via WebDAV local.

![Safari do macOS rodando em sua própria janela Wayland flutuante no Hyprland ao lado do terminal Kitty e do gerenciador WSML](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/wsml/wsml-safari-hyprland.png)

Como eu uso **Hyprland** e **Omarchy** no meu desktop principal, caprichei na integração com compositores Wayland de tiling:

* **Janelas rootless via Wayland + Vulkan:** cada aplicativo de Mac abre na sua própria superfície `xdg_toplevel` com transparência *premultiplied-alpha*, preservando os cantos arredondados e os botões coloridos nativos do macOS sem bordas pretas feias. No `wsml bench` (na minha RTX 5090 em 4K@240Hz), atualizações parciais de janela entregam **4,83 ms de latência mediana (181,7 FPS)** e quadros cheios em 1080p batem **5,23 ms (138,1 FPS)**, com suporte nativo a *fractional scaling* (`1,5x` / `2x`) sem borrão de XWayland.
* **Modo Float ou Tile no Hyprland:** por padrão o WSML injeta regras dinâmicas no Hyprland 0.56+ deixando os apps de Mac flutuarem limpos, mas basta ligar uma chave nas configurações para o Hyprland organizar janelas de Mac lado a lado nos *splits* junto com seus terminais (redimensionando a janela lá dentro do macOS em tempo real).
* **Mapeamento inteligente de atalhos:** por padrão, o `Ctrl` do Linux vira o `Command` (`⌘`) dentro das janelas de Mac (`Ctrl+C`, `Ctrl+V`, `Ctrl+S`, `Ctrl+W`), deixando a tecla `Super` 100% livre pros atalhos de workspaces e janelas do Hyprland.

![Mac App Store aberta como janela nativa no Hyprland através do WSML](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/wsml/wsml-appstore-hyprland.png)

### Quanto recurso isso gasta de verdade?

Não existe almoço grátis quando tem um sistema operacional inteiro rodando por baixo do capô. Mesmo escondendo o desktop do macOS, o QEMU precisa manter a máquina virtual do macOS Tahoe inteira carregada na memória. Na minha máquina de referência (Ryzen 9 7950X3D, 94 GB de RAM, RTX 5090), o custo real medido ficou assim:

| Recurso | Consumo Medido | Observação prática |
|---|---:|---|
| **RAM da VM (Guest + QEMU)** | **~18 GiB residentes** | O QEMU pré-aloca 16 GiB fixos pro macOS (1/3 da RAM do host, limitado entre 5 e 16 GiB) + ~1,3 GiB de overhead do `reims-vgpu` |
| **Daemon e Gerenciador WSML** | **~0,9 GiB** | `wsmld` gasta ~160 MiB em background; fechar a janela do gerenciador libera ~700 MiB do WebKitGTK |
| **VRAM na GPU** | **~1,4 GiB (ocioso)** | Usado pelo `reims-vgpu` com o sistema parado; sobe conforme você abre apps pesados em Metal |
| **vCPUs / Uso de CPU** | **8 vCPUs (~0% em sleep)** | Gasta ~0,1 a 0,2 de um núcleo ocioso; após 6 min sem janelas abertas, entra em *warm sleep* (**0% de CPU**) e acorda em **~2 segundos** |
| **Espaço em disco (SSD)** | **~73 GB (ou ~19 GB compactado)** | 54 GB do disco APFS + 19 GB do instalador em cache; apagando o instalador e rodando a compactação `zstd` offline, cai pra **~18,7 GB** |

Ou seja: em máquinas de 16 GB de RAM você vai sentir o aperto dos 5 a 6 GiB reservados; em desktops de 32 GB ou mais, o modo de suspensão morna (*warm sleep*) deixa o custo de CPU em zero quando você fecha a última janela de Mac, mas a fatia de RAM continua reservada enquanto a VM estiver viva.

## Os limites reais: x86_64, Tahoe, Xcode e apps pesados

Na minha opinião, tanto o WSM quanto o WSML são uma curiosidade técnica muito divertida, mas na vida real só fazem sentido se você depende de **algum aplicativo muito específico que só existe pra Mac** e ainda possui binário compatível.

![Suíte Affinity rodando acelerada via Metal sobre Vulkan no Hyprland através do WSML](https://new-uploads-akitaonrails.s3.us-east-2.amazonaws.com/2026/12/03/wsml/wsml-affinity-hyprland.png)

Existem limites arquiteturais duros que todo mundo precisa ter em mente antes de achar que vai aposentar um Mac físico com isso:

* **O teto do macOS Tahoe (`x86_64`):** o WSML baixa e instala o **macOS Tahoe (versão 26)**, que a própria Apple cravou como **o último macOS da história com suporte a processadores Intel `x86_64`**. Do macOS 27 em diante, tudo é exclusivo para Apple Silicon (`arm64`). Como o Rosetta 2 só traduz `x86_64` para `arm64` dentro de Macs com chip M (inexiste um tradutor reverso no PC), **qualquer aplicativo moderno distribuído apenas com binário `arm64` jamais vai rodar aqui**. Só rodam aplicativos `x86_64` ou *Universal* (`x86_64 + arm64`).
* **Esqueça usar isso para Xcode e desenvolvimento iOS sério:** mesmo instalando o Xcode 26 (última versão compatível com Intel), a parede aparece rápido. A partir do Sequoia e do Tahoe, a Apple endureceu pesado a checagem de hypervisor (`kern.hv_vmm_present`) e de identidade de hardware (SMBIOS, serial, placa de rede `en0` e ausência de chip T2/Secure Enclave), bloqueando o login da conta Apple / iCloud em VMs fora de hardware Apple e inviabilizando a assinatura automática de aplicativos (*code signing*) e perfis de provisionamento. Além disso, embora o compilador consiga gerar código `arm64` no papel, você fica impedido de rodar binários `arm64` puros localmente, falta passthrough USB pronto pra depurar num iPhone físico via cabo, e tentar abrir o **iOS Simulator** dentro de uma VM KVM esbarra em virtualização aninhada e exigências pesadas de Metal dos runtimes mais novos. Para programar pra iOS, um Mac mini usado continua sendo infinitamente mais barato em sanidade mental.
* **E aplicativos criativos pesados como o Final Cut Pro?** Aplicativos gráficos *Universal* que usam Metal, como o novo **Affinity** (que testei na captura acima), abrem e funcionam bem. Imagino que um peso-pesado como o **Final Cut Pro** deva funcionar uns 90% do caminho em cima da tradução do `reims-vgpu` (esbarrando no máximo em algum shader ou acelerador de vídeo muito exótico de Metal 3), mas eu passo longe de gastar dinheiro comprando licença de Final Cut só pra testar isso.

> O WSML mostra até onde a paravirtualização de Metal sobre Vulkan chegou em um único desktop Linux, mas continua preso à última geração `x86_64` do macOS.

No fim das contas, eu fiz o [WSM-Linux](https://github.com/akitaonrails/WSM-Linux) pelo puro prazer de engenharia reversa e sistemas: queria ver se dava pra pegar aquela ideia do Windows e fazê-la funcionar redonda em Wayland nativo no meu Hyprland com a RTX 5090. Pessoalmente, eu tenho **zero casos de uso** no meu trabalho que me obriguem a usar aplicativos exclusivos de Mac hoje em dia. Encare o projeto exatamente pelo que ele é: um belo experimento técnico e uma baita curiosidade.
