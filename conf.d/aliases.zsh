# 普通别名与小函数（从 fish abbr.fish / functions 转换）

# 导航 / 基础
alias b='cd ..'
alias work='cd $HOME/Workspace'

# 编辑器（fish 中 function 版优先，实际用 lvim）
alias vim='lvim'
alias vi='lvim'
alias view='lvim -R'

# ls -> eza
alias ls='eza'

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
