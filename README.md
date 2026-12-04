# ☢ ATOMTERM

Tema retrô-nuclear para **Pop!_OS 24.04 com COSMIC**, que você liga e desliga com um comando.
Ele mistura terminais de fósforo verde dos anos 50 retrofuturistas, um painel de pulso animado
e o brilho azul da **radiação Cherenkov**.

> Projeto de fã, inspirado na estética dos computadores de terminal e dos dispositivos de pulso
> da série Fallout. **Não é afiliado à Bethesda nem usa logos, arte, nomes ou sons do jogo.**
> A marca "NUCLEUS INDUSTRIES" e o mascote de capacete são criações originais.

## Variantes

| Variante | Comando | Visual |
|---|---|---|
| **Completa** (padrão) | `atomterm on full` | texto branco-gelo, interface azul Cherenkov, destaques verdes, avisos em âmbar |
| **Cherenkov** | `atomterm switch cherenkov` | só azul, com o brilho do reator |
| **RobCo** | `atomterm switch robco` | só verde fósforo |
| **Sóbria** (trabalho) | `atomterm switch sobria` | grafite e azul-aço, fonte e cursor normais do sistema, ícones de traço limpo (sem brilho), cantos levemente arredondados, sem sons nem banner no terminal; o núcleo animado continua, em cinza e azul discretos |

## O que está pronto

- **Terminal (COSMIC Terminal):** três paletas de cores.
- **Prompt do bash** `┌─[☢ usuario@host]─[~]` / `└─▶`.
- **Animação de boot no estilo painel de pulso:** cabeçalho digitado, barra de carregamento,
  mascote e status reais (kernel, memória, disco, temperatura). Aparece uma vez por janela de
  terminal. Para desativar, use `export ATOMTERM_QUIET=1`.
- **`atomterm pip`:** painel animado em tela cheia no terminal, com abas STAT (mascote andando e
  medidores reais), SIS, RÁDIO (osciloscópio) e MAPA (radar).
- **Wallpaper** gerado por código para cada variante.
- **Backup automático:** o `atomterm off` restaura exatamente as configurações originais.
- **Wallpaper animado:** núcleo atômico 3D desenhado só com letras e símbolos, com órbitas
  coloridas, sobre uma malha azul de prancha de engenharia (`wallpaper/nucleus.html`).
  Roda atrás das janelas em todos os monitores via `bin/atomterm-bg` (GTK + layer-shell + WebKit),
  como serviço do systemd. **Na bateria a animação congela** no quadro atual, redesenhado em
  resolução total, e o consumo de CPU cai a zero. Na tomada ela continua de onde parou.
  Gasta cerca de 0,2 núcleo de CPU por monitor na tomada (12 quadros/s).
  No login ele surge suavemente por cima da imagem estática, sem piscar a tela.
- **Botão na barra superior** (área de status): ícone de átomo que mostra o estado da animação.
  O clique abre um menu com **Pausar/Retomar** (congela o quadro e a CPU vai a zero) e
  **Desligar animação**, que encerra o WebKit e libera também a memória.

- **Botão "ATOMTERM" no painel do topo:** ao lado de "Aplicativos", abre o painel de pulso
  (`atomterm pip`) num terminal. Também fica na lista de aplicativos. O `off` remove os dois atalhos
  e devolve o layout do painel (se você reorganizar o painel com o tema ligado, o `off` desfaz isso).
- **Janelas:** cantos recortados em todas as janelas e sem sombra nas janelas lado a lado
  (`com.system76.CosmicComp/v1/appearance_settings`).
- **Temas nas Configurações:** as três variantes aparecem em Configurações → Aparência → Tema escuro,
  ao lado de Dunes e Still Peaks (pacotes `com.system76.CosmicThemeBundle.atomterm-*`, removidos no `off`).
  Escolher uma ali troca só as cores da interface; para trocar tudo (terminal, ícones, VS Code...) use `atomterm switch`.
- **Interfaces em estilo terminal:** Configurações, Arquivos, painel e diálogos do COSMIC usam fonte
  monoespaçada (Fira Mono, ou a melhor instalada) e densidade compacta. Na variante Completa o texto é
  branco-gelo (#E6EEF2, o mais legível), com destaques em azul Cherenkov. `atomterm font sans` volta à fonte normal do sistema.
  Avisos em âmbar de verdade (#FFB000), linha de foco fina (2 px), janelas mais juntas (4 px), sombra de
  diálogo no tom do fundo, dock menor e colado à borda (um "trilho" de console), data no relógio do
  painel, porcentagem da bateria e número das áreas de trabalho. O Editor e o Terminal usam Fira Mono; o
  Editor ganha números de linha, linha atual destacada e o realce neon (DarkNeon), já que ele só aceita
  temas de sintaxe embutidos. As chaves de painel, applets e apps ficam em
  `share/cosmic-shell.tsv` e voltam ao original no `off`.
- **Tema da interface do COSMIC (fase 2):** painel, dock, janelas, botões e apps COSMIC nas cores
  da variante, com cantos retos de terminal e borda azul (ou verde) na janela ativa. Gerado por
  `bin/atomterm-theme` a partir do tema escuro padrão do sistema, recolorindo cada cor.
- **Gestos de trackpad estilo Windows 11** (módulo independente do tema):

  | Gesto | Ação |
  |---|---|
  | 3 dedos ↑ | Visão de tarefas (áreas de trabalho) |
  | 3 dedos ↓ | Fecha a visão geral |
  | 3 dedos ← / → | App anterior / próximo (Alt+Tab) |
  | 4 dedos ← / → | Área de trabalho anterior / próxima |
  | 4 dedos ↑ | Biblioteca de apps |
  | 4 dedos ↓ | Pesquisa |

  Personalize em `~/.config/atomterm/gestures.conf` (ex.: `3 up = cosmic-workspaces`).

- **Apps GTK, ícones e cursor (fase 3):**
  - O tema agora é gravado no formato **v2** do COSMIC 1.x, que é o que o sistema lê de fato. A fase 2
    gravava só o v1, então no COSMIC 1.12 a interface continuava com o tema anterior. O v1 segue
    sendo gravado para versões antigas.
  - **Apps GTK 3/4 e libadwaita** seguem o tema: o próprio COSMIC regenera o `gtk.css` a partir do v2.
  - **Ícones `atomterm-icons`:** 63 desenhos próprios, gerados por código, que cobrem 376 nomes:
    - pastas e lugares
    - tipos de arquivo (texto, scripts, código, PDF, documentos, mídia, pacotes, executáveis)
    - dispositivos
    - os apps do COSMIC no dock e no lançador

    O estilo é o dos cursores: contorno de fósforo com halo, miolo escuro, cantos chanfrados e
    plaquetas "AT-xx" a partir de 48 px. O que não foi redesenhado usa o ícone colorido do Cosmic
    recolorido na rampa da variante. Apps de terceiros mantêm os ícones deles.

    Também há 97 ícones **simbólicos** próprios (243 nomes), desenhados pixel a pixel na grade de 16 px
    no estilo de painel de instrumentos. O COSMIC os pinta na cor do tema. Eles cobrem:
    - volume e microfone em barras de LED, brilho e bateria em segmentos (com raio quando carrega);
    - Wi-Fi, rede, VPN, modo avião e Bluetooth;
    - notificações, energia e sessão;
    - botões de janela `[X] [_] [□]`, setas, menus e mídia.
  - **Cursores `atomterm-cursors`:** visual de monitor vetorial, com miolo escuro, contorno de fósforo
    na cor da variante, fio preto (visível em fundo claro) e halo. São 24 desenhos (110 nomes,
    incluindo os de X11 e Qt) em 24, 32, 48 e 64 px. O cursor de espera é um átomo com elétrons
    girando. Gerados por código em `bin/atomterm-cursors` (formato Xcursor, só biblioteca padrão).

- **Painel de status TERMLINK (fase 4):** quadro de terminal de fósforo no canto superior direito do
  maior monitor. Mostra relógio e data, CPU com gráfico das últimas amostras, temperatura, RAM, disco,
  bateria, estado da NVIDIA, ventoinhas e rede, e troca a linha final por um ALERTA em âmbar quando
  algo passa do limite (temperatura ≥ 85 °C, memória ou disco ≥ 90%, bateria ≤ 20%).
  - Roda dentro do mesmo serviço do wallpaper, sobreposto a ele (ordem de camadas garantida).
    Com a animação desligada, abre só o painel no canto, sem WebKit (~20 MB de RAM).
  - Atualiza a cada 2 s na tomada e a cada 10 s na bateria ou com a pausa ligada.
  - Feito só com GTK e CSS, sem dependências novas. Para testar numa janela comum:
    `bin/atomterm-widget --preview`.
  - O botão da barra ganhou **Mostrar/Ocultar painel de status**.

- **Sons (fase 5):** 20 sons originais sintetizados por código em `bin/atomterm-sounds`: liga de monitor
  CRT, contador Geiger, arpejo de rádio valvulado, bipes de terminal e relés. Nada é amostrado.
  - Tema de sons freedesktop `atomterm` (campainha, diálogos, mensagens, dispositivos, energia, lixeira,
    captura de tela...) para os apps GTK.
  - Sons do próprio ATOMTERM:
    - arpejo no início da sessão
    - liga de CRT no primeiro terminal da sessão
    - subida/descida ao ligar ou tirar o carregador
    - alerta quando o painel acusa um problema novo
    - cliques do botão da barra
  - `atomterm sounds off` silencia tudo e devolve o tema de sons original; `atomterm sounds test` toca
    a coleção.
  - O COSMIC toca alguns sons com caminho fixo em `/usr/share/sounds` (volume, bateria fraca);
    esses continuam os do sistema.

- **Ferramentas de terminal:** `ls` (pastas no destaque, executáveis em fósforo, compactados em âmbar),
  `grep`, mensagens do compilador, páginas de `man`, `git` (diff, status, branches, log; por variáveis de
  ambiente, sem tocar no `~/.gitconfig`) e `nano` (barras, seleção e números de linha) nas cores da variante.
  Tudo vem do bloco do `.bashrc`, então some no `off`.
- **VS Code:** extensão de tema gerada por código (`bin/atomterm-vscode`), com 3 temas
  (Completa, Cherenkov, RobCo). Cada um tem cerca de 360 cores de interface, realce de sintaxe e as
  16 cores do terminal integrado iguais às do COSMIC Terminal, com contraste AA.
  - O `on` instala a extensão e ativa o tema da variante; o `switch` troca o tema.
  - O `off` devolve o tema anterior e desinstala a extensão.
  - Só a chave `workbench.colorTheme` do `settings.json` é tocada. Se o arquivo tiver comentários,
    nada é alterado e o tema fica para escolher em Ctrl+K Ctrl+T.
- **Navegadores:**
  - **Firefox:** `userChrome.css` com as cores e a fonte do tema no perfil em uso (vale ao reiniciar o
    Firefox). O `off` apaga; se você já tiver arquivos próprios, eles não são tocados.
  - **Chrome:** o tema é gerado (cores da variante e o núcleo como fundo da nova aba), mas o Chrome
    não permite instalar temas por comando. `atomterm chrome` mostra os 3 cliques para carregá-lo em
    chrome://extensions.
- **Teclado RGB do Acer Predator** (se o `predator-control` estiver instalado): as 4 zonas nas cores da
  variante. O `off` devolve o modo, as cores e o brilho originais. `atomterm kbd off` desliga só isso.
- **Tela de boot (fase 6):** tema Plymouth com o módulo `script`.
  - Fundo de prancha de engenharia, núcleo em ASCII girando (24 quadros em laço) e
    "INICIALIZANDO REATOR..." com cursor piscando.
  - Barra segmentada com porcentagem real.
  - Textos próprios para desligar, reiniciar e atualizar.
  - Campo "CHAVE DE ACESSO" para disco criptografado.
  - Mensagens do sistema em fonte monoespaçada; o layout se refaz quando um monitor é conectado.
  - Tudo é desenhado por `wallpaper/plymouth.html` (Chrome headless) e montado por
    `bin/atomterm-plymouth`, que também valida o script (imagens, sintaxe e funções da API).
  - **Instalar exige senha**, por isso é um passo à parte:
    ```bash
    atomterm boot build          # gera e valida, sem root (prévia: preview/boot.html?dir=...)
    atomterm boot setup          # instala, seleciona e regenera o initramfs (pede sudo)
    atomterm boot test           # opcional, numa TTY (Ctrl+Alt+F3): mostra o splash sem reiniciar
    atomterm boot remove         # volta para a tela de boot original (pede sudo)
    ```
    O `setup` também deixa o **console de texto (TTY)** com fundo escuro e texto de fósforo (paleta do
    `setvtrgb`, via `update-alternatives vtrgb`), desfeito pelo `remove`.
    O `setup` guarda uma cópia do initrd e da escolha de tema em `/var/backups/atomterm/boot`.
    Ele confere se o tema entrou no initramfs e, se algo falhar, **reverte sozinho**. Não mexe nos
    parâmetros do kernel nem no carregador de boot.
  - O `atomterm off` não remove a tela de boot (isso exigiria senha); ele avisa para rodar
    `atomterm boot remove`.
  - Se um dia o splash não aparecer, o boot continua normalmente (a tela só fica preta até o login).
- **Tela de login e de bloqueio (fase 7):** o `cosmic-greeter` lê, para cada usuário, o tema v2 e o
  wallpaper da configuração dele (o daemon roda como root e envia a imagem para a tela de login).
  Com o tema gravado no v2 desde a fase 3, a tela de login e a de bloqueio aparecem nas cores da
  variante, com o wallpaper estático do núcleo, **sem nenhuma mudança como root**. O `off` também
  devolve o visual original a elas. `atomterm login preview` bloqueia a sessão para conferir.
  Layout e textos do greeter não são personalizáveis sem recompilá-lo.

### Próximas ideias

- Prévias interativas (`preview/`) para todas as variantes e um instalador único.

## Instalação

Requisitos: Pop!_OS 24.04 (COSMIC), bash, python3 e Google Chrome (usado só para gerar os
wallpapers estáticos em modo headless). Para o wallpaper animado:

```bash
sudo apt install gir1.2-gtklayershell-0.1 gir1.2-webkit2-4.1
```

```bash
git clone https://github.com/patrick9kk/atomterm.git ~/atomterm
ln -sf ~/atomterm/bin/atomterm ~/.local/bin/atomterm
atomterm on
```

Abra um terminal novo para ver o resultado.

Gestos (opcional; pede senha uma vez para instalar `libinput-tools`, `wtype` e uma regra udev
que libera a leitura **apenas do trackpad** para o seu usuário):

```bash
atomterm gestures setup
atomterm gestures on
```

## Comandos

```text
atomterm on [full|cherenkov|robco]   liga (faz backup na primeira vez)
atomterm switch <variante>           troca a variante
atomterm off                         desliga e restaura tudo
atomterm status                      mostra o estado
atomterm pip                         abre o painel de pulso animado
atomterm anim on|off|pause|resume    wallpaper animado (congela sozinho na bateria)
atomterm gestures setup|on|off       gestos de trackpad estilo Windows 11
atomterm tray on|off                 botão na barra superior para pausar a animação
atomterm widget on|off|monitor [n]   painel de status (monitor automático = o maior)
atomterm sounds on|off|test          sons do tema
atomterm login preview               bloqueia a sessão para ver o visual da tela de login
atomterm boot build|setup|remove|status|test   tela de boot (setup/remove pedem sudo)
atomterm font mono|sans              interface em fonte de terminal (padrão) ou normal
atomterm kbd on|off                  teclado RGB do Predator nas cores do tema
atomterm chrome                      gera o tema do Chrome e mostra como instalar
```

## Como funciona

| Arquivo | Função |
|---|---|
| `bin/atomterm` | Liga, desliga, troca a variante e faz backup/restauração |
| `bin/atomterm-pip` | Painel de pulso animado (Python, só biblioteca padrão) |
| `share/atomterm.bash` | Prompt e animação de boot, carregados pelo `~/.bashrc` |
| `share/term-schemes.ron` | Paletas do COSMIC Terminal |
| `bin/atomterm-theme` | Gera o tema da interface do COSMIC (v2 e v1) para a variante |
| `bin/atomterm-icons` | Desenha o tema de ícones (63 coloridos e 97 simbólicos) e recolore o resto |
| `bin/atomterm-cursors` | Gera o tema de cursores (Xcursor) |
| `bin/atomterm-gestures`, `share/70-atomterm-touchpad.rules` | Gestos de trackpad e permissão só do trackpad |
| `bin/atomterm-tray`, `share/icons/` | Botão da área de status para pausar/desligar a animação |
| `bin/atomterm-plymouth`, `wallpaper/plymouth.html`, `share/plymouth/` | Gera e valida o tema de boot (Plymouth) |
| `preview/boot.html` | Prévia da tela de boot no navegador, com os mesmos PNGs do tema |
| `bin/atomterm-vscode` | Gera a extensão de tema do VS Code e ativa/desativa o tema |
| `bin/atomterm-sounds` | Sintetiza o tema de sons (WAV) e toca os sons dos eventos |
| `bin/atomterm-widget` | Painel de status TERMLINK (usado pelo `atomterm-bg`; `--preview` para testar) |
| `bin/atomterm-bg` | Mostra o wallpaper animado e o painel atrás das janelas; congela na bateria |
| `wallpaper/nucleus.html` | Wallpaper animado (núcleo em ASCII + malha de engenharia) |
| `build-wallpapers.sh`, `wallpaper/export-nucleus.sh` | Exportam quadros estáticos do núcleo |
| `preview/index.html` | Prévia interativa da área de trabalho, para validar o visual antes de aplicar |

O tema altera apenas estes arquivos de `~/.config/cosmic/`, todos salvos antes em
`~/.local/share/atomterm/backup`:

- `com.system76.CosmicBackground{,.Dark}/v1/{all,same-on-all}`
- `com.system76.CosmicTerm/v1/{color_schemes_dark,syntax_theme_dark}`
- `com.system76.CosmicTheme.Dark/v1/*` e `com.system76.CosmicTheme.Dark.Builder/v1/{accent,bg_color,corner_radii,window_hint}`
- `com.system76.CosmicTheme.Dark/v2/*` e `com.system76.CosmicTheme.Dark.Builder/v2/*`
- `com.system76.CosmicTk/v1/{interface_density,header_size}`
- as chaves de painel, dock e applets listadas em `share/cosmic-shell.tsv`

Fora do COSMIC, a fase 3 cria `~/.local/share/icons/atomterm-icons`, `atomterm-cursors` e
`default/index.theme` (cursor do compositor) e troca o `cursor-theme` do GNOME. O `off` desfaz tudo e
devolve o cursor original. A fase 5 cria `~/.local/share/sounds/atomterm` e troca o
`theme-name` de som do GNOME, também desfeitos no `off`.

O wallpaper animado instala `~/.config/systemd/user/atomterm-bg.service`, que o `off` remove.
O botão da barra usa `atomterm-tray.service` e três ícones em `~/.local/share/icons/hicolor/scalable/status/`
(removidos no `off`). Os gestos usam `atomterm-gestures.service` (removido por `atomterm gestures off`).
No `~/.bashrc`, entra só um bloco marcado entre `# >>> atomterm >>>` e `# <<< atomterm <<<`,
que o `off` remove.

## Licença

MIT. Veja [LICENSE](LICENSE).
