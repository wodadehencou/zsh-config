# interactive.zsh —— 交互式 shell 的插件和自定义模块入口

# 非登录交互 shell 也需要 Homebrew 提供的 PATH。
source "$ZDOTDIR/modules/homebrew.zsh"

# antidote 插件管理器（Homebrew 安装）
source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh

# 从 plugin-manifest.txt 编译静态插件配置；生成物放入缓存目录。
zsh_plugins=$ZDOTDIR/plugin-manifest.txt
zsh_plugins_static=$zsh_cache_dir/antidote-bundle.zsh
[[ -d $zsh_cache_dir ]] || mkdir -p "$zsh_cache_dir"
if [[ ! $zsh_plugins_static -nt $zsh_plugins ]]; then
  antidote bundle <"$zsh_plugins" >"$zsh_plugins_static"
fi
source "$zsh_plugins_static"

# 按文件名顺序加载交互配置模块。
for _f in "$ZDOTDIR"/modules/*.zsh(N); do
  source "$_f"
done
unset _f
_zsh_setup_path
