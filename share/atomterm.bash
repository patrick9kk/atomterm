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
  *)         _at_c=( 61 255 122  46 155 255  255 255 255  255 176   0   31 158  82) ;;
esac
_at_rgb() { printf '\e[38;2;%s;%s;%sm' "${_at_c[$1]}" "${_at_c[$1+1]}" "${_at_c[$1+2]}"; }
_AT_FG="$(_at_rgb 0)"; _AT_AC="$(_at_rgb 3)"; _AT_HI="$(_at_rgb 6)"; _AT_WN="$(_at_rgb 9)"; _AT_DM="$(_at_rgb 12)"; _AT_R=$'\e[0m'

# ---------- Prompt ----------
#  ┌─[☢ usuario@host]─[~/pasta]
#  └─▶
PS1="\[${_AT_DM}\]┌─[\[${_AT_AC}\]☢ \u@\h\[${_AT_DM}\]]─[\[${_AT_HI}\]\w\[${_AT_DM}\]]\n└─\[${_AT_AC}\]▶\[${_AT_FG}\] "
PS2="\[${_AT_DM}\]  …\[${_AT_FG}\] "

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

if [[ -t 1 && -z $ATOMTERM_BANNER && -z $ATOMTERM_QUIET && $TERM != dumb && -z $TERM_PROGRAM ]]; then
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
