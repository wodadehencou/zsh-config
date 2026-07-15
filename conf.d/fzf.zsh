# fzf 键绑定与补全（官方 fzf --zsh）
# Ctrl-R 历史搜索、Ctrl-T 文件搜索、Alt-C cd 目录
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi
