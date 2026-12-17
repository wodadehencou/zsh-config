# Homebrew：镜像须在 brew shellenv 之前设置。
# 登录和交互入口共享本文件；重复加载时只初始化一次。
if (( ! ${+_zsh_homebrew_loaded} )); then
  export HOMEBREW_API_DOMAIN="https://mirrors.cernet.edu.cn/homebrew-bottles/api"
  export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.cernet.edu.cn/homebrew-bottles"
  export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.cernet.edu.cn/homebrew/brew.git"

  # 设置 PATH / MANPATH / INFOPATH。
  eval "$(/opt/homebrew/bin/brew shellenv)"
  typeset -g _zsh_homebrew_loaded=1
fi
