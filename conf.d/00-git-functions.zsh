# git 分支探测辅助函数（从 fish functions 转换，供动态 abbr 展开后求值使用）

git_current_branch() {
  git branch --show-current 2>/dev/null
}

git_main_branch() {
  command git rev-parse --git-dir &>/dev/null || return
  local ref
  for ref in refs/{heads,remotes/{origin,upstream}}/{main,master,trunk}; do
    if command git show-ref -q --verify "$ref"; then
      echo "${ref##*/}"
      return
    fi
  done
  echo main
}

git_develop_branch() {
  command git rev-parse --git-dir &>/dev/null || return
  local branch
  for branch in dev devel development develop; do
    if command git show-ref -q --verify "refs/heads/$branch"; then
      echo "$branch"
      return
    fi
  done
  echo develop
}

git_feature_prepend() {
  command git rev-parse --git-dir &>/dev/null || return
  if command git show-ref 2>/dev/null | grep -q '/feat/'; then
    echo feat
    return
  fi
  echo feature
}
