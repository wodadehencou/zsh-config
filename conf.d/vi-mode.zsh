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

# 每次新行/初始化时重置为插入模式光标
zle-line-init() { _vi_cursor_beam; }
zle -N zle-line-init
precmd_functions+=(_vi_cursor_beam)

# 插入模式下补回常用 emacs 快捷键（vi 模式默认会丢失这些）
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^K' kill-line
bindkey -M viins '^U' backward-kill-line
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^Y' yank
bindkey -M viins '^P' up-line-or-history
bindkey -M viins '^N' down-line-or-history
# 注意: ^R 由 fzf 绑定，此处不覆盖
