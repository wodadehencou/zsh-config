# 普通别名与小函数（从 fish 配置转换）

# 导航 / 基础
alias b='cd ..'
alias work='cd $HOME/Workspace'

# Git
alias gs='git status'
alias glog='git log --graph --decorate --date=short --pretty=tformat:"%h %ad %an %d %s" --stat'
alias gco='git checkout'
alias gau='git add --update'
alias ga='git add'
alias gp='git push'

# 编辑器 -> nvim
alias vim='nvim'
alias vi='nvim'
alias view='nvim -R'

# ls -> eza（含 fish 内置默认缩写 ll/la/l）
alias ls='eza'
alias ll='eza -lh --group-directories-first'
alias la='eza -lah --group-directories-first'
alias l='eza -lh --group-directories-first'
alias lt='eza --tree --level=2'
alias ltr='eza -lh --sort=date'

# 翻译（trans）
alias en2zh='trans -s en -t zh-cn -v'
alias zh2en='trans -s zh-cn -t en -v'
t() { trans -s en -t zh-cn -v "$@" }

# gvim: 按平台选择 GUI 编辑器
gvim() {
  case "$(uname)" in
    Darwin) vimr "$@" ;;
    Linux)  nvim-qt "$@" ;;
  esac
}

# ldd: macOS 上用 otool -L
ldd() {
  case "$(uname)" in
    Darwin) command otool -L "$@" ;;
    Linux)  command ldd "$@" ;;
  esac
}

# ssh: 保持连接 + X 转发；远端使用通用的 terminfo
ssh() {
  TERM=xterm-256color command ssh -o serveraliveinterval=360 -X "$@"
}

# cmake: 默认导出 compile_commands.json（--build/--install 除外）
cmake() {
  case "$1" in
    --build|--install) command cmake "$@" ;;
    *)                 command cmake "$@" -D CMAKE_EXPORT_COMPILE_COMMANDS=ON ;;
  esac
}

# todo.sh
todo() { command todo.sh "$@" }
