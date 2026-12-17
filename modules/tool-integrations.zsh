# 交互式工具初始化：starship、kubectl/omp 补全、orbstack

# starship prompt（与 fish 共用 ~/.config/starship.toml）
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi

# kubectl 补全
if (( $+commands[kubectl] )); then
  source <(kubectl completion zsh)
fi

# omp 补全
if (( $+commands[omp] )); then
  eval "$(omp completions zsh)"
fi

# OrbStack shell 集成
[[ -f ~/.orbstack/shell/init.zsh ]] && source ~/.orbstack/shell/init.zsh 2>/dev/null || :
