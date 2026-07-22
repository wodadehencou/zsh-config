# 历史记录：所有会话（tab）共享同一份历史，实时互通

HISTFILE="$ZDOTDIR/.zsh_history"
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
