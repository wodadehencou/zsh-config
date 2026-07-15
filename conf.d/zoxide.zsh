# zoxide —— 智能目录跳转（替代 fish 的 jethrokuan/z）
# z <关键词> 跳转，zi 交互式选择（依赖 fzf）
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi
