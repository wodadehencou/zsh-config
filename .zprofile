# ~/.config/zsh/.zprofile —— 登录 shell 读取一次，放设置 PATH 的重量级初始化

# Homebrew 镜像（中科大，迁移自 fish set -Ux；须在 brew shellenv 之前）
export HOMEBREW_API_DOMAIN="https://mirrors.ustc.edu.cn/homebrew-bottles/api"
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.ustc.edu.cn/homebrew-bottles"
export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.ustc.edu.cn/brew.git"
export HOMEBREW_CORE_GIT_REMOTE="https://mirrors.ustc.edu.cn/homebrew-core.git"

# Homebrew（设置 PATH / MANPATH / INFOPATH，登录时一次即可）
eval "$(/opt/homebrew/bin/brew shellenv)"
_zsh_setup_path
