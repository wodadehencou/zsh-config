# 终端标题管理（Starship 官方推荐方式）
# Starship 不会自动设置窗口标题（见 starship.rs/advanced-config「Change Window Title」），
# 官方做法就是在 precmd 挂一个发送 OSC 序列的函数。我们的自定义/Starship 提示符从不设标题，
# 于是某个应用（vim/ssh/tmux 等）改过标题后退出时不会还原。此模块每次回到提示符时刷新标题，
# 让标题始终反映当前状态，应用退出后自动回退。

# 仅在支持 OSC 标题序列的终端启用
case $TERM in
  xterm*|rxvt*|screen*|tmux*|alacritty*|foot*|wezterm*|ghostty*|vte*|kitty*)
    _title_supported=1 ;;
  *)
    _title_supported=0 ;;
esac

# 写标题：OSC 0 同时设置窗口标题与图标名（\033]0;...\007，官方示例用法）
_set_terminal_title() {
  (( _title_supported )) || return
  print -Pn "\e]0;$1\a"
}

# 提示符前：标题设为当前目录（%~ 会把 $HOME 显示为 ~）
_title_precmd() { _set_terminal_title '%~'; }

# 执行命令前：标题设为「命令名: 当前目录」，退出后由 precmd 还原
_title_preexec() { _set_terminal_title "${1%% *}: %~"; }

if (( _title_supported )); then
  precmd_functions+=(_title_precmd)
  preexec_functions+=(_title_preexec)
fi
