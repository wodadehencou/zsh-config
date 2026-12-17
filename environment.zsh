# environment.zsh —— 所有 zsh 会话都会读取（含非交互式脚本），只放 PATH / env

# 运行数据不放进配置仓库。
zsh_cache_dir=${XDG_CACHE_HOME:-$HOME/.cache}/zsh
zsh_state_dir=${XDG_STATE_HOME:-$HOME/.local/state}/zsh

# Rust / Cargo（影响 PATH，脚本也可能需要）
[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# JAVA_HOME（迁移自 fish set -Ux）
export JAVA_HOME="/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"

# 额外 PATH（迁移自 fish fish_user_paths；去重由 typeset -U path 保证）
typeset -U path
_zsh_prepend_paths=(
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  /opt/homebrew/opt/rustup/bin
  /opt/homebrew/opt/llvm/bin
)

_zsh_clean_path() {
  local _zsh_path
  local -a _zsh_clean_paths

  _zsh_clean_paths=()
  for _zsh_path in $path; do
    if [[ -d $_zsh_path ]]; then
      _zsh_clean_paths+=( "$_zsh_path" )
    elif [[ ${_zsh_path} == /System/Cryptexes* || ${_zsh_path} == /var/run/com.apple.security.cryptexd* ]]; then
      _zsh_clean_paths+=( "$_zsh_path" )
    fi
  done
  path=( $_zsh_clean_paths )
}

_zsh_setup_path() {
  local _zsh_path
  local -a _zsh_valid_user_paths

  _zsh_valid_user_paths=()
  for _zsh_path in $_zsh_prepend_paths; do
    [[ -d $_zsh_path ]] && _zsh_valid_user_paths+=( "$_zsh_path" )
  done
  path=( $_zsh_valid_user_paths $path )

  # /etc/zprofile 中的 path_helper 会在登录 shell 里重排 PATH，这里在全部初始化后统一清理。
  _zsh_clean_path
}
_zsh_setup_path
