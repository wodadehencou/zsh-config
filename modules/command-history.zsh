# 历史记录：
# - HISTFILE / fzf / autosuggestions 跨会话实时共享
# - 方向键仅浏览当前 shell 启动后执行的命令

HISTFILE="$zsh_state_dir/history"
[[ -d $zsh_state_dir ]] || mkdir -p "$zsh_state_dir"
HISTSIZE=100000        # 内存中保留的条数
SAVEHIST=100000        # 写入文件的条数

# 核心：跨会话实时共享历史（新 tab 立即能看到其他 tab 的命令）
setopt SHARE_HISTORY          # 各会话实时读写同一历史文件
setopt INC_APPEND_HISTORY     # 命令执行后立即追加，而非退出时才写
setopt EXTENDED_HISTORY       # 记录时间戳与耗时

# 去重与清理
setopt HIST_IGNORE_ALL_DUPS   # 已存在的重复命令删旧留新
setopt HIST_IGNORE_SPACE      # 以空格开头的命令不入历史
setopt HIST_REDUCE_BLANKS     # 去除多余空白
setopt HIST_VERIFY            # 展开历史（!! 等）后先回显再执行
setopt HIST_NO_STORE          # history 命令本身不进入历史

# 单独记录本会话执行过的命令，供方向键使用。
# zshaddhistory 只会收到当前 shell 新执行的命令，不会收到从其他会话导入的历史。
typeset -ga _session_history=()
typeset -gi _session_history_index=1
typeset -g _session_history_draft=''

_session_history_add() {
  local entry=${1%$'\n'}
  local item
  local -a kept

  # 与 HIST_IGNORE_SPACE / HIST_IGNORE_ALL_DUPS 的行为保持一致。
  [[ -z $entry || $entry == [[:space:]]* || $entry == history || $entry == history[[:space:]]* ]] && return 0
  for item in "${_session_history[@]}"; do
    [[ $item == "$entry" ]] || kept+=("$item")
  done
  _session_history=("${kept[@]}" "$entry")
  _session_history_index=$(( ${#_session_history} + 1 ))
  _session_history_draft=''
}

_session_history_reset() {
  _session_history_index=$(( ${#_session_history} + 1 ))
  _session_history_draft=''
}

autoload -Uz add-zsh-hook
add-zsh-hook zshaddhistory _session_history_add
add-zsh-hook precmd _session_history_reset

# 方向键只浏览当前 shell 启动后执行过的命令；多行编辑时仍按行移动。
_session_history_up() {
  if [[ $LBUFFER == *$'\n'* ]]; then
    zle up-line
    return
  fi

  local count=${#_session_history}
  (( count )) || return

  if (( _session_history_index > count )); then
    _session_history_draft=$BUFFER
    _session_history_index=$count
  elif (( _session_history_index > 1 )); then
    (( _session_history_index-- ))
  else
    return
  fi

  BUFFER=${_session_history[_session_history_index]}
  CURSOR=${#BUFFER}
}
zle -N _session_history_up

_session_history_down() {
  if [[ $RBUFFER == *$'\n'* ]]; then
    zle down-line
    return
  fi

  local count=${#_session_history}
  if (( _session_history_index < count )); then
    (( _session_history_index++ ))
    BUFFER=${_session_history[_session_history_index]}
  elif (( _session_history_index == count )); then
    _session_history_index=$(( count + 1 ))
    BUFFER=$_session_history_draft
  else
    return
  fi
  CURSOR=${#BUFFER}
}
zle -N _session_history_down

bindkey -M viins '^P' _session_history_up
bindkey -M viins '^N' _session_history_down
bindkey -M viins '^[[A' _session_history_up
bindkey -M viins '^[[B' _session_history_down
bindkey -M viins '^[OA' _session_history_up
bindkey -M viins '^[OB' _session_history_down
bindkey -M vicmd '^[[A' _session_history_up
bindkey -M vicmd '^[[B' _session_history_down
bindkey -M vicmd '^[OA' _session_history_up
bindkey -M vicmd '^[OB' _session_history_down
# Ctrl-R 留给 fzf，搜索由 SHARE_HISTORY 汇总的所有会话历史。
