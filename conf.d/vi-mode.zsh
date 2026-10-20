# vi 模式优化（vi 键位由 EDITOR=nvim 推断而来，此处仅优化体验，不重置键位表）

# 缩短模式切换延迟（默认 40=0.4s，偏迟钝；20=0.2s 兼顾方向键识别）
export KEYTIMEOUT=20

# 光标形状随模式变化：normal 方块，insert 竖线
_vi_cursor_beam()  { print -n '\e[6 q'; }  # 竖线（insert）
_vi_cursor_block() { print -n '\e[2 q'; }  # 方块（normal）

zle-keymap-select() {
  case $KEYMAP in
    vicmd)          _vi_cursor_block ;;
    main|viins|'')  _vi_cursor_beam  ;;
  esac
}
zle -N zle-keymap-select

# 每次新行/初始化时重置为插入模式光标和会话历史位置
zle-line-init() {
  _vi_cursor_beam
  (( $+functions[_session_history_reset] )) && _session_history_reset
}
zle -N zle-line-init
precmd_functions+=(_vi_cursor_beam)

# 方向键只浏览当前 shell 启动后执行过的命令。
_session_history_up() {
  if [[ $LBUFFER == *$'\n'* ]]; then
    zle up-line
    return
  fi

  local count=${#_session_history}
  (( count )) || return

  if (( _session_history_index > count )); then
    _session_history_draft=$BUFFER
    _session_history_index=$count
  elif (( _session_history_index > 1 )); then
    (( _session_history_index-- ))
  else
    return
  fi

  BUFFER=${_session_history[_session_history_index]}
  CURSOR=${#BUFFER}
}
zle -N _session_history_up

_session_history_down() {
  if [[ $RBUFFER == *$'\n'* ]]; then
    zle down-line
    return
  fi

  local count=${#_session_history}
  if (( _session_history_index < count )); then
    (( _session_history_index++ ))
    BUFFER=${_session_history[_session_history_index]}
  elif (( _session_history_index == count )); then
    _session_history_index=$(( count + 1 ))
    BUFFER=$_session_history_draft
  else
    return
  fi
  CURSOR=${#BUFFER}
}
zle -N _session_history_down

# 插入模式下补回常用 emacs 快捷键（vi 模式默认会丢失这些）
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^K' kill-line
bindkey -M viins '^U' backward-kill-line
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^Y' yank
bindkey -M viins '^P' _session_history_up
bindkey -M viins '^N' _session_history_down
bindkey -M viins '^[[A' _session_history_up
bindkey -M viins '^[[B' _session_history_down
bindkey -M viins '^[OA' _session_history_up
bindkey -M viins '^[OB' _session_history_down
bindkey -M vicmd '^[[A' _session_history_up
bindkey -M vicmd '^[[B' _session_history_down
bindkey -M vicmd '^[OA' _session_history_up
bindkey -M vicmd '^[OB' _session_history_down
# 注意: ^R 由 fzf 绑定，此处不覆盖
