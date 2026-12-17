# 进入目录后自动列出内容（对应 fish 的 mattmc3/cd-ls 插件）
: ${LS_AFTER_CD:=true}

_ls_after_cd() {
  [[ "$LS_AFTER_CD" == true ]] || return
  [[ -o interactive ]] || return
  eza --group-directories-first
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _ls_after_cd
