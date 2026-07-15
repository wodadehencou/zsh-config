# ~/.config/zsh/.zprofile —— 登录 shell 读取一次，放设置 PATH 的重量级初始化

# Homebrew（设置 PATH / MANPATH / INFOPATH，登录时一次即可）
eval "$(/opt/homebrew/bin/brew shellenv)"
