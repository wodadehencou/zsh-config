# ~/.config/zsh/.zshenv —— 所有 zsh 会话都会读取（含非交互式脚本），只放 PATH / env

# Rust / Cargo（影响 PATH，脚本也可能需要）
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"
