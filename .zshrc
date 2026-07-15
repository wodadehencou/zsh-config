# ~/.config/zsh/.zshrc —— 交互式配置入口

# 补全系统
autoload -Uz compinit && compinit

# antidote 插件管理器（Homebrew 安装）
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh

# 从 .zsh_plugins.txt 读取清单并静态编译加载（清单变更时才重新编译）
zsh_plugins=$ZDOTDIR/.zsh_plugins.txt
zsh_plugins_static=$ZDOTDIR/.zsh_plugins.zsh
if [[ ! $zsh_plugins_static -nt $zsh_plugins ]]; then
  antidote bundle <$zsh_plugins >$zsh_plugins_static
fi
source $zsh_plugins_static

# 加载自定义配置模块（在插件之后，以便使用插件提供的命令如 abbr）
for _f in $ZDOTDIR/conf.d/*.zsh(N); do
  source "$_f"
done
unset _f
