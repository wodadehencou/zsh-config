# Fish 风格的宽松补全：依次尝试精确、大小写不敏感、分词和子串匹配。
zstyle ':completion:*' matcher-list \
  '' \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'

# 保留命令补全提供的描述和分组，交给 fzf-tab 展示。
zstyle ':completion:*' group-name ''
zstyle ':completion:*' format '%F{yellow}-- %d --%f'
zstyle ':completion:*' descriptions yes
zstyle ':completion:*' verbose yes

# cd 使用原生横向菜单；其他命令继续交给 fzf-tab。
zstyle ':fzf-tab:complete:cd:*' disabled-on any
zstyle ':completion:*:cd:*' menu select
zstyle ':completion:*:cd:*' list-packed true
zstyle ':completion:*:cd:*' list-rows-first true

# 缓存 git、brew 等开销较大的动态补全结果。
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$zsh_cache_dir/completion"
