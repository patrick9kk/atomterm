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
| **Completa** (padrão) | `atomterm on full` | texto verde, interface azul Cherenkov, destaques brancos, avisos em âmbar |
| **Cherenkov** | `atomterm switch cherenkov` | só azul, com o brilho do reator |
| **RobCo** | `atomterm switch robco` | só verde fósforo |

## O que está pronto (fase 1)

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

### Em desenvolvimento

- Próximas fases: tema da interface COSMIC/GTK, ícones e cursor, widget de desktop, sons,
  tela de boot (Plymouth) e tela de login.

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

## Comandos

```text
atomterm on [full|cherenkov|robco]   liga (faz backup na primeira vez)
atomterm switch <variante>           troca a variante
atomterm off                         desliga e restaura tudo
atomterm status                      mostra o estado
atomterm pip                         abre o painel de pulso animado
atomterm anim on|off|pause|resume    wallpaper animado (congela sozinho na bateria)
```

## Como funciona

| Arquivo | Função |
|---|---|
| `bin/atomterm` | Liga, desliga, troca a variante e faz backup/restauração |
| `bin/atomterm-pip` | Painel de pulso animado (Python, só biblioteca padrão) |
| `share/atomterm.bash` | Prompt e animação de boot, carregados pelo `~/.bashrc` |
| `share/term-schemes.ron` | Paletas do COSMIC Terminal |
| `bin/atomterm-bg` | Mostra o wallpaper animado atrás das janelas e congela na bateria |
| `wallpaper/nucleus.html` | Wallpaper animado (núcleo em ASCII + malha de engenharia) |
| `build-wallpapers.sh`, `wallpaper/export-nucleus.sh` | Exportam quadros estáticos do núcleo |
| `preview/index.html` | Prévia interativa da área de trabalho, para validar o visual antes de aplicar |

O tema altera apenas estes arquivos de `~/.config/cosmic/`, todos salvos antes em
`~/.local/share/atomterm/backup`:

- `com.system76.CosmicBackground{,.Dark}/v1/{all,same-on-all}`
- `com.system76.CosmicTerm/v1/{color_schemes_dark,syntax_theme_dark}`

O wallpaper animado instala `~/.config/systemd/user/atomterm-bg.service`, que o `off` remove.
No `~/.bashrc`, entra só um bloco marcado entre `# >>> atomterm >>>` e `# <<< atomterm <<<`,
que o `off` remove.

## Licença

MIT. Veja [LICENSE](LICENSE).
