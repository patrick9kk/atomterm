# ATOMTERM — prompt e animação de boot do bash.
# Carregado pelo ~/.bashrc somente enquanto o tema estiver ligado (atomterm on).
[[ $- == *i* ]] || return 0

_AT_STATE="${XDG_CONFIG_HOME:-$HOME/.config}/atomterm/state"
_AT_VARIANT=full
[[ -r $_AT_STATE ]] && _AT_VARIANT="$(<"$_AT_STATE")"

# Cores em 24 bits: principal / destaque / branco-quente / aviso / apagado
case $_AT_VARIANT in
  cherenkov) _at_c=(143 220 255  46 155 255  230 248 255  255  90 122   58 134 212) ;;
  robco)     _at_c=( 51 255 102  51 255 102  182 255 200  255 176   0   26 156  64) ;;
  sobria)    _at_c=(143 191 138  94 141 190  230 234 238  217 165  91  110 120 132) ;;   # discreta
  *)         _at_c=( 61 255 122  46 155 255  255 255 255  255 176   0   31 158  82) ;;
esac
_at_rgb() { printf '\e[38;2;%s;%s;%sm' "${_at_c[$1]}" "${_at_c[$1+1]}" "${_at_c[$1+2]}"; }
_AT_FG="$(_at_rgb 0)"; _AT_AC="$(_at_rgb 3)"; _AT_HI="$(_at_rgb 6)"; _AT_WN="$(_at_rgb 9)"; _AT_DM="$(_at_rgb 12)"; _AT_R=$'\e[0m'

# ---------- Prompt ----------
#  ┌─[☢ usuario@host]─[~/pasta]
#  └─▶
PS1="\[${_AT_DM}\]┌─[\[${_AT_AC}\]☢ \u@\h\[${_AT_DM}\]]─[\[${_AT_HI}\]\w\[${_AT_DM}\]]\n└─\[${_AT_AC}\]▶\[${_AT_R}\] "   # o que você digita sai na cor normal do terminal (legível)
PS2="\[${_AT_DM}\]  …\[${_AT_FG}\] "

# ---------- Cores das ferramentas de terminal (somem junto com o bloco do .bashrc no off) ----------
_at_sgr() { printf '38;2;%s;%s;%s' "${_at_c[$1]}" "${_at_c[$1+1]}" "${_at_c[$1+2]}"; }
_AT_S_FG="$(_at_sgr 0)"; _AT_S_AC="$(_at_sgr 3)"; _AT_S_HI="$(_at_sgr 6)"; _AT_S_WN="$(_at_sgr 9)"; _AT_S_DM="$(_at_sgr 12)"
# ls: pastas no destaque, executáveis em fósforo, compactados/pacotes em âmbar, mídia no tom claro
_at_arch='*.tar=*.tgz=*.zip=*.gz=*.xz=*.zst=*.bz2=*.7z=*.rar=*.deb=*.rpm=*.AppImage=*.iso'
_at_media='*.png=*.jpg=*.jpeg=*.gif=*.svg=*.webp=*.mp3=*.ogg=*.oga=*.wav=*.flac=*.mp4=*.mkv=*.webm'
LS_COLORS="rs=0:di=01;${_AT_S_AC}:ln=${_AT_S_HI}:ex=01;${_AT_S_FG}:fi=0:pi=${_AT_S_WN}:so=${_AT_S_WN}:bd=01;${_AT_S_WN}:cd=01;${_AT_S_WN}:or=01;38;2;255;90;90:mi=01;38;2;255;90;90:su=01;${_AT_S_WN}:sg=01;${_AT_S_WN}:tw=01;${_AT_S_AC}:ow=01;${_AT_S_AC}:st=01;${_AT_S_AC}"
LS_COLORS+=":$(sed "s/=/=01;${_AT_S_WN}:/g; s/\$/=01;${_AT_S_WN}/" <<<"$_at_arch")"
LS_COLORS+=":$(sed "s/=/=${_AT_S_HI}:/g; s/\$/=${_AT_S_HI}/" <<<"$_at_media")"
export LS_COLORS
unset _at_arch _at_media
# grep e mensagens do compilador
export GREP_COLORS="ms=01;${_AT_S_AC}:mc=01;${_AT_S_AC}:sl=:cx=:fn=${_AT_S_DM}:ln=${_AT_S_FG}:bn=${_AT_S_FG}:se=${_AT_S_DM}"
export GCC_COLORS="error=01;38;2;255;90;90:warning=01;${_AT_S_WN}:note=01;${_AT_S_AC}:caret=01;${_AT_S_FG}:locus=01;${_AT_S_HI}:quote=01;${_AT_S_FG}"
# man/less: títulos no destaque, termos sublinhados em fósforo, barra de status apagada
export MANROFFOPT="-c"                              # groff 1.23: volta aos códigos que o LESS_TERMCAP entende
export LESS_TERMCAP_md=$'\e[1;'"${_AT_S_AC}m" LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_us=$'\e[4;'"${_AT_S_FG}m" LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;'"${_AT_S_WN}m" LESS_TERMCAP_se=$'\e[0m'
# git: cores por variáveis de ambiente (não toca no ~/.gitconfig); soma às que já existirem
_at_git() { local i=${GIT_CONFIG_COUNT:-0}; export "GIT_CONFIG_KEY_$i=$1" "GIT_CONFIG_VALUE_$i=$2"; export GIT_CONFIG_COUNT=$((i + 1)); }
_at_hex() { printf '#%02x%02x%02x' "${_at_c[$1]}" "${_at_c[$1+1]}" "${_at_c[$1+2]}"; }
if [[ -z $_AT_GIT_DONE ]]; then
  export _AT_GIT_DONE=1                             # subshells herdam: não duplica
  _at_git color.diff.meta "$(_at_hex 12) bold"; _at_git color.diff.frag "$(_at_hex 3)"
  _at_git color.diff.new "$(_at_hex 0)";        _at_git color.diff.old "#ff5a5a"
  _at_git color.diff.commit "$(_at_hex 9)";     _at_git color.status.added "$(_at_hex 0)"
  _at_git color.status.changed "$(_at_hex 9)";  _at_git color.status.untracked "$(_at_hex 12)"
  _at_git color.branch.current "$(_at_hex 0) bold"; _at_git color.branch.local "$(_at_hex 3)"
  _at_git color.branch.remote "$(_at_hex 6)";   _at_git color.decorate.HEAD "$(_at_hex 9) bold"
  _at_git color.decorate.branch "$(_at_hex 0)"; _at_git color.decorate.remoteBranch "$(_at_hex 3)"
  _at_git color.decorate.tag "$(_at_hex 9)"
fi
unset -f _at_git _at_hex
# nano: barras e seleção nas cores do tema (mantém o realce de sintaxe do sistema)
_at_nanorc="${XDG_DATA_HOME:-$HOME/.local/share}/atomterm/nanorc"
if command -v nano >/dev/null; then
  _at_urc=$HOME/.config/nano/nanorc; [[ -f $_at_urc ]] || _at_urc=$HOME/.nanorc
  if [[ ! -f $_at_nanorc || $_AT_STATE -nt $_at_nanorc || /etc/nanorc -nt $_at_nanorc || $_at_urc -nt $_at_nanorc ]]; then
    mkdir -p "${_at_nanorc%/*}"
    _at_h() { printf '#%x%x%x' $((${_at_c[$1]}/17)) $((${_at_c[$1+1]}/17)) $((${_at_c[$1+2]}/17)); }
    { cat /etc/nanorc "$_at_urc" 2>/dev/null   # --rcfile lê só este arquivo: inclui o do sistema e o seu
    printf '%s\n' "# gerado pelo ATOMTERM ($_AT_VARIANT)" \
      "set titlecolor bold,#000,$(_at_h 3)" "set statuscolor bold,#000,$(_at_h 0)" \
      "set promptcolor bold,#000,$(_at_h 9)" "set errorcolor bold,#fff,#a22" \
      "set selectedcolor #000,$(_at_h 3)" "set numbercolor $(_at_h 12)" "set keycolor $(_at_h 0)" \
      "set functioncolor $(_at_h 6)" "set stripecolor ,#123" "set scrollercolor $(_at_h 3)" \
      'set linenumbers' 'set indicator'; } > "$_at_nanorc"
    unset -f _at_h
  fi
  alias nano="nano --rcfile=$_at_nanorc"
fi
unset _at_nanorc _at_urc

# ---------- Animação de boot (uma vez por janela de terminal) ----------
_at_type() {            # imprime um texto "digitado", em blocos para ser rápido
  local s="$1" i step=3
  for ((i = 0; i < ${#s}; i += step)); do printf '%s' "${s:i:step}"; sleep 0.006; done
  printf '\n'
}
_at_banner() {
  local cols=${COLUMNS:-80} k bar i
  local kern up mem disk temp=""
  kern="$(uname -r)"
  up="$(uptime -p 2>/dev/null | sed 's/^up //')"
  mem="$(free -m | awk '/^Mem/{printf "%d%%", $3*100/$2}')"
  disk="$(df -h / | awk 'NR==2{print $5}')"
  for k in /sys/class/thermal/thermal_zone*/temp; do
    [[ -r $k ]] && { i=$(( $(<"$k") / 1000 )); [[ -z $temp || $i -gt $temp ]] && temp=$i; }
  done

  printf '%s' "$_AT_HI"; _at_type "NUCLEUS INDUSTRIES (TM) TERMLINK PROTOCOL"
  printf '%s' "$_AT_DM"; _at_type "ATOMLINK OS v7.1 · PULSEIRA DE DADOS PESSOAL"
  printf '%s' "$_AT_R"

  # barra de carregamento animada
  for ((i = 0; i <= 24; i++)); do
    printf -v bar '%*s' "$i" ''; bar="${bar// /█}"
    printf '\r%s> CARREGANDO NÚCLEO [%s%-24s%s] %3d%%' "$_AT_FG" "$_AT_AC" "$bar" "$_AT_FG" $((i * 100 / 24))
    sleep 0.012
  done
  printf '  %s[ OK ]%s\n\n' "$_AT_HI" "$_AT_R"

  # mascote original (técnico com capacete) + status reais
  local -a m=(
    "    ${_AT_AC}o${_AT_HI}    "
    "   .-.   "
    "  ${_AT_HI}([${_AT_AC}==${_AT_HI}])${_AT_HI} "
    "  /|${_AT_AC}@${_AT_HI}|\\  "
    "   | |   "
    "  _/ \\_  "
  )
  local -a s=(
    "${_AT_DM}OPERADOR ..... ${_AT_HI}${USER^^}"
    "${_AT_DM}KERNEL ....... ${_AT_FG}${kern}"
    "${_AT_DM}TEMPO ATIVO .. ${_AT_FG}${up}"
    "${_AT_DM}MEMÓRIA ...... ${_AT_FG}${mem}   ${_AT_DM}DISCO / ${_AT_FG}${disk}"
    "${_AT_DM}TEMPERATURA .. $([[ -n $temp && $temp -ge 80 ]] && echo "$_AT_WN" || echo "$_AT_FG")${temp:-?}°C"
    "${_AT_DM}RADIAÇÃO ..... ${_AT_AC}0.03 mSv [SEGURO]"
  )
  for i in "${!m[@]}"; do
    printf '%s%s  %s%s\n' "$_AT_HI" "${m[i]}" "${s[i]}" "$_AT_R"; sleep 0.03
  done
  printf '\n%sDIGITE %satomterm pip%s PARA ABRIR O PAINEL DE PULSO.%s\n\n' "$_AT_DM" "$_AT_HI" "$_AT_DM" "$_AT_R"
}

if [[ $_AT_VARIANT != sobria && -t 1 && -z $ATOMTERM_BANNER && -z $ATOMTERM_QUIET && $TERM != dumb && -z $TERM_PROGRAM ]]; then
  export ATOMTERM_BANNER=1
  _at_snd="${XDG_DATA_HOME:-$HOME/.local/share}/sounds/atomterm/stereo/atomterm-boot.wav"
  _at_mark="${XDG_RUNTIME_DIR:-/tmp}/atomterm-boot-sound"
  if [[ -r $_at_snd && ! -e $_at_mark && ! -e ${_AT_STATE%/*}/sounds-off ]] && command -v pw-play >/dev/null; then
    : > "$_at_mark"                                   # só no primeiro terminal da sessão
    (pw-play --media-role Notification --volume 0.5 "$_at_snd" >/dev/null 2>&1 &)
  fi
  unset _at_snd _at_mark
  _at_banner
fi
