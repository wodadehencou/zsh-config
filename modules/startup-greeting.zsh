# 启动问候：fortune（对应 fish 的 fish_greeting）
if [[ -o interactive ]] && (( $+commands[fortune] )); then
  fortune
fi
