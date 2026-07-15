# git 缩写（从 fish git_abbr.fish 转换为 zsh-abbr）
# 语法: abbr name=expansion —— 输入后按空格/回车展开成完整命令
# 动态项使用 $(...)，展开后由 zsh 在执行时求值（依赖 00-git-functions.zsh）

abbr -S -q g='git'

# add
abbr -S -q ga='git add'
abbr -S -q gaa='git add --all'
abbr -S -q gapa='git add --patch'
abbr -S -q gau='git add --update'
abbr -S -q gav='git add --verbose'
abbr -S -q gap='git apply'
abbr -S -q gapt='git apply --3way'

# branch
abbr -S -q gb='git branch'
abbr -S -q gba='git branch -a'
abbr -S -q gbd='git branch -d'
abbr -S -q gbdf='git branch -d -f'
abbr -S -q gbD='git branch -D'
abbr -S -q gbDf='git branch -D -f'
abbr -S -q gbnm='git branch --no-merged'
abbr -S -q gbr='git branch --remote'
abbr -S -q gbl='git blame -b -w'

# bisect
abbr -S -q gbs='git bisect'
abbr -S -q gbsb='git bisect bad'
abbr -S -q gbsg='git bisect good'
abbr -S -q gbsr='git bisect reset'
abbr -S -q gbss='git bisect start'

# commit
abbr -S -q gc='git commit -v'
abbr -S -q gci="git commit --allow-empty -v -m 'chore: initial commit'"
abbr -S -q 'gc!'='git commit -v --amend'
abbr -S -q gcn='git commit -v --no-edit'
abbr -S -q 'gcn!'='git commit -v --amend --no-edit'
abbr -S -q gca='git commit -a -v'
abbr -S -q 'gca!'='git commit -a -v --amend'
abbr -S -q 'gcan!'='git commit -a -v --no-edit --amend'
abbr -S -q 'gcans!'='git commit -a -v -s --no-edit --amend'
abbr -S -q gcam='git commit -a -m'
abbr -S -q gcas='git commit -a -s'
abbr -S -q gcasm='git commit -a -s -m'
abbr -S -q gcsm='git commit -s -m'
abbr -S -q gcm='git commit -m'
abbr -S -q gcs='git commit -S'

# config
abbr -S -q gcf='git config --list'

# clone / clean
abbr -S -q gcl='git clone --recurse-submodules'
abbr -S -q gclean='git clean -id'

# checkout
abbr -S -q gco='git checkout'
abbr -S -q gcob='git checkout -b'
abbr -S -q gcom='git checkout $(git_main_branch)'
abbr -S -q gcod='git checkout $(git_develop_branch)'
abbr -S -q gcof='git checkout $(git_feature_prepend)/'
abbr -S -q gcoh='git checkout hotfix/'
abbr -S -q gcor='git checkout release/'
abbr -S -q gcos='git checkout support/'
abbr -S -q gcors='git checkout --recurse-submodules'

abbr -S -q gcount='git shortlog -sn'

# cherry-pick
abbr -S -q gcp='git cherry-pick'
abbr -S -q gcpa='git cherry-pick --abort'
abbr -S -q gcpc='git cherry-pick --continue'

# diff
abbr -S -q gd='git diff'
abbr -S -q gdca='git diff --cached'
abbr -S -q gdcw='git diff --cached --word-diff'
abbr -S -q gdct='git diff --staged'
abbr -S -q gdt='git diff-tree --no-commit-id --name-only -r'
abbr -S -q gdup='git diff @{upstream}'

# fetch
abbr -S -q gf='git fetch'
abbr -S -q gfa='git fetch --all --prune'
abbr -S -q gfo='git fetch origin'

abbr -S -q ghh='git help'
abbr -S -q gi='git init'

abbr -S -q gignore='git update-index --assume-unchanged'
abbr -S -q gignored='git ls-files -v | grep "^[[:lower:]]"'

abbr -S -q gk='gitk --all --branches &!'
abbr -S -q gke='gitk --all $(git log -g --pretty=%h) &!'

abbr -S -q gfg='git ls-files | grep'

# log
abbr -S -q gl='git log'
abbr -S -q gls='git log --stat'
abbr -S -q glsp='git log --stat -p'
abbr -S -q glg='git log --graph'
abbr -S -q glgda='git log --graph --decorate --all'
abbr -S -q glgm='git log --graph --max-count=10'
abbr -S -q glo='git log --oneline --decorate'
abbr -S -q glog='git log --oneline --decorate --graph'
abbr -S -q gloga='git log --oneline --decorate --graph --all'

# merge
abbr -S -q gm='git merge'
abbr -S -q gmom='git merge origin/$(git_main_branch)'
abbr -S -q gmum='git merge upstream/$(git_main_branch)'
abbr -S -q gma='git merge --abort'
abbr -S -q gmtl='git mergetool --no-prompt'
abbr -S -q gmtlvim='git mergetool --no-prompt --tool=vimdiff'

# push
abbr -S -q gp='git push'
abbr -S -q gpd='git push --dry-run'
abbr -S -q gpf='git push --force-with-lease'
abbr -S -q 'gpf!'='git push --force'
abbr -S -q gpsu='git push --set-upstream origin $(git_current_branch)'
abbr -S -q gpt='git push --tags'
abbr -S -q gptf='git push --tags --force-with-lease'
abbr -S -q 'gptf!'='git push --tags --force'
abbr -S -q gpoat='git push origin --all && git push origin --tags'
abbr -S -q gpv='git push -v'

# pull
abbr -S -q gpl='git pull'
abbr -S -q gplo='git pull origin'
abbr -S -q gplom='git pull origin $(git_main_branch)'
abbr -S -q gplu='git pull upstream'
abbr -S -q gplum='git pull upstream $(git_main_branch)'

# remote
abbr -S -q gr='git remote -v'
abbr -S -q gra='git remote add'
abbr -S -q grau='git remote add upstream'
abbr -S -q grrm='git remote remove'
abbr -S -q grmv='git remote rename'
abbr -S -q grset='git remote set-url'
abbr -S -q gru='git remote update'
abbr -S -q grv='git remote -v'
abbr -S -q grvv='git remote -vvv'

# rebase
abbr -S -q grb='git rebase'
abbr -S -q grba='git rebase --abort'
abbr -S -q grbc='git rebase --continue'
abbr -S -q grbd='git rebase $(git_develop_branch)'
abbr -S -q grbi='git rebase -i'
abbr -S -q grbom='git rebase origin/$(git_main_branch)'
abbr -S -q grbo='git rebase --onto'
abbr -S -q grbs='git rebase --skip'

# revert
abbr -S -q grev='git revert'

# reset
abbr -S -q grs='git reset'
abbr -S -q 'grs!'='git reset --hard'
abbr -S -q grsh='git reset HEAD'
abbr -S -q 'grsh!'='git reset HEAD --hard'
abbr -S -q grsoh='git reset origin/$(git_current_branch)'
abbr -S -q 'grsoh!'='git reset origin/$(git_current_branch) --hard'
abbr -S -q gpristine='git reset --hard && git clean -dffx'
abbr -S -q 'grs-'='git reset --'

# rm
abbr -S -q grm='git rm'
abbr -S -q grmc='git rm --cached'

# restore
abbr -S -q grst='git restore'
abbr -S -q grsts='git restore --source'
abbr -S -q grstst='git restore --staged'

# return to repo root
abbr -S -q grt='cd $(git rev-parse --show-toplevel || echo .)'

# status
abbr -S -q gs='git status'
abbr -S -q gss='git status -s'
abbr -S -q gsb='git status -sb'

# show
abbr -S -q gshow='git show'
abbr -S -q gshowps='git show --pretty=short --show-signature'

# stash
abbr -S -q gst='git stash'
abbr -S -q gsta='git stash apply'
abbr -S -q gstc='git stash clear'
abbr -S -q gstd='git stash drop'
abbr -S -q gstl='git stash list'
abbr -S -q gstp='git stash pop'
abbr -S -q gstshow='git stash show --text'
abbr -S -q gstall='git stash --all'
abbr -S -q gsts='git stash save'

# submodule
abbr -S -q gsu='git submodule update'

# switch
abbr -S -q gsw='git switch'
abbr -S -q gswc='git switch -c'
abbr -S -q gswm='git switch $(git_main_branch)'
abbr -S -q gswd='git switch $(git_develop_branch)'

# tag
abbr -S -q gt='git tag'
abbr -S -q gts='git tag -s'
abbr -S -q gta='git tag -a'
abbr -S -q gtas='git tag -a -s'

abbr -S -q gwch='git whatchanged -p --abbrev-commit --pretty=medium'

# worktree
abbr -S -q gwt='git worktree'
abbr -S -q gwta='git worktree add'
abbr -S -q gwtls='git worktree list'
abbr -S -q gwtmv='git worktree move'
abbr -S -q gwtrm='git worktree remove'

# am
abbr -S -q gam='git am'
abbr -S -q gamc='git am --continue'
abbr -S -q gams='git am --skip'
abbr -S -q gama='git am --abort'
abbr -S -q gamscp='git am --show-current-patch'
