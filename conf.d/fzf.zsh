# fzf 键绑定、外观与预览

if (( $+commands[fzf] )); then
  # 外观：高度、圆角边框、预览窗、配色、常用键
  export FZF_DEFAULT_OPTS="
    --height 60%
    --layout reverse
    --border rounded
    --preview-window right:60%:border-left
    --bind ctrl-/:toggle-preview
    --bind ctrl-u:preview-half-page-up,ctrl-d:preview-half-page-down
    --color border:#6c7086,label:#cdd6f4
  "

  # 默认查找命令（有 fd 用 fd，否则退回 find）
  if (( $+commands[fd] )); then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
  fi

  # Ctrl-T 选文件：用 bat 预览内容
  export FZF_CTRL_T_OPTS="
    --preview 'bat --color=always --style=numbers --line-range=:500 {}'
  "

  # Alt-C 进目录：用 eza 预览目录树
  export FZF_ALT_C_OPTS="
    --preview 'eza --tree --color=always --level=2 {} | head -200'
  "

  # Ctrl-R 历史：预览完整命令
  export FZF_CTRL_R_OPTS="
    --preview 'echo {}' --preview-window down:3:hidden:wrap
    --bind '?:toggle-preview'
  "

  # 键绑定：Ctrl-R 历史、Ctrl-T 文件、Alt-C cd
  source <(fzf --zsh)
fi

# --- fzf-tab 补全菜单预览 ---
if (( $+functions[fzf-tab-complete] )); then
  # 补全时预览窗
  zstyle ':fzf-tab:*' fzf-flags --height=60% --layout=reverse --border=rounded
  # cd/进目录补全时预览目录树
  zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --tree --color=always --level=2 $realpath | head -200'
  zstyle ':fzf-tab:complete:z:*'  fzf-preview 'eza --tree --color=always --level=2 $realpath | head -200'
  # 通用文件/目录补全预览
  zstyle ':fzf-tab:complete:*:*' fzf-preview \
    '[[ -d $realpath ]] && eza --tree --color=always --level=2 $realpath | head -200 || bat --color=always --style=numbers --line-range=:500 $realpath 2>/dev/null'
  # 用 Tab 接受、切换分组用 < >
  zstyle ':fzf-tab:*' switch-group '<' '>'
fi
