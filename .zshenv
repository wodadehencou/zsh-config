# ~/.config/zsh/.zshenv —— 所有 zsh 会话都会读取（含非交互式脚本），只放 PATH / env

# Rust / Cargo（影响 PATH，脚本也可能需要）
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# JAVA_HOME（迁移自 fish set -Ux）
export JAVA_HOME="/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"

# 额外 PATH（迁移自 fish fish_user_paths；去重由 typeset -U path 保证）
typeset -U path
path=(
  /opt/homebrew/opt/rustup/bin
  "$HOME/.cargo/bin"
  /opt/homebrew/opt/llvm/bin
  "$HOME/.local/bin"
  $path
)
