##
## Aliases
##

alias avante='nvim -c "lua vim.defer_fn(function()require(\"avante.api\").zen_mode()end, 100)"'

alias mtar='tar -zcvf' # mtar <compress_file> <file_list>
alias utar='tar -zxvf' # utar <compress_file>
alias mz='zip -r' # mz <compress_file> <file_list>
alias uz='unzip' # uz <compress_file> -d <dir>
alias sr='source ~/.zshrc'
alias psg="ps aux | grep -v grep | grep -i -e VSZ -e" 
alias mkdir="mkdir -p"
alias ls="eza --color=auto --icons"
alias l="ls -l"
alias la="ls -a"
alias lla="ls -la"
alias lt="ls --tree"
alias mv='mv -v'
alias cp='cp -vr'
alias rm='rm -vr'
alias cat="bat --color always --plain"
alias grep='grep --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn,.idea,.tox}'

alias fm='yazi'
alias grub-update='sudo grub-mkconfig -o /boot/grub/grub.cfg'
alias pacs="pacman -Slq | fzf -m --preview 'cat <(pacman -Si {1}) <(pacman -Fl {1} | awk \"{print \$2}\")' | xargs -ro sudo pacman -S"
alias pars="paru -Slq | fzf -m --preview 'cat <(paru -Si {1}) <(paru -Fl {1} | awk \"{print \$2}\")' | xargs -ro  paru -S"
alias pacr="pacman -Qq | fzf --multi --preview 'pacman -Qi {1}' | xargs -ro sudo pacman -Rns"
alias p="pacman -Q | fzf"
alias v='nvim'

alias g=git
alias gam='git am'
alias gama='git am --abort'
alias gamc='git am --continue'
alias gams='git am --skip'
alias gamscp='git am --show-current-patch'
alias gap='git apply'
alias gapt='git apply --3way'

alias ga='git add'
alias gav='git add --verbose'
alias gaa='git add --all'
alias gapa='git add --patch'
alias gau='git add --update'
alias gwip='git add --all; git rm $(git ls-files --deleted) 2> /dev/null; git commit --no-verify --no-gpg-sign -m "--wip-- [skip ci]"'

alias gsta='git stash push'
alias gstu='git stash push --include-untracked'
alias gstaa='git stash apply'
alias gstc='git stash clear'
alias gstd='git stash drop'
alias gstl='git stash list'
alias gstp='git stash pop'
alias gsts='git stash show --text'
alias gstall='git stash --all'

alias commit="git add . && git commit -m"
alias gc='git commit -v'
alias 'gc!'='git commit -v --amend'
alias 'gcn!'='git commit -v --no-edit --amend'
alias gca='git commit -v -a'
alias 'gca!'='git commit -v -a --amend'
alias 'gcan!'='git commit -v -a --no-edit --amend'
alias 'gcans!'='git commit -v -a -s --no-edit --amend'
alias gcmsg='git commit -m'
alias gcam='git commit -a -m'
alias gcas='git commit -a -s'
alias gcasm='git commit -a -s -m'
alias gcsm='git commit -s -m'
alias gcs='git commit -S'
alias gcss='git commit -S -s'
alias gcssm='git commit -S -s -m'

alias gbs='git bisect'
alias gbsb='git bisect bad'
alias gbsg='git bisect good'
alias gbsr='git bisect reset'
alias gbss='git bisect start'

alias gclr='git clone --recurse-submodules'
alias gcl='git clone'
alias gcld='git clone --depth'
alias gr='git remote'
alias gra='git remote add'
alias grmv='git remote rename'
alias grrm='git remote remove'
alias grup='git remote update'
alias grset='git remote set-url'
alias grv='git remote -v'

alias gb='git branch'
alias gbd='git branch -d'
alias gbD='git branch -D'
alias gba='git branch -a'
alias gbnm='git branch --no-merged'
alias gbr='git branch --remote'
alias gbda='git branch --no-color --merged | command grep -vE "^([+*]|\s*($(git_main_branch)|$(git_develop_branch))\s*$)" | command xargs git branch -d 2>/dev/null'
alias ggsup='git branch --set-upstream-to=origin/$(git_current_branch)'
alias gco='git checkout'
alias gcor='git checkout --recurse-submodules'
alias gcb='git checkout -b'
alias gsw='git switch'
alias gswc='git switch -c'

alias gm='git merge'
alias gma='git merge --abort'
alias gmom='git merge origin/$(git_main_branch)'
alias gmtl='git mergetool --no-prompt'
alias gmtlvim='git mergetool --no-prompt --tool=vimdiff'
alias gmum='git merge upstream/$(git_main_branch)'

alias grb='git rebase'
alias grba='git rebase --abort'
alias grbc='git rebase --continue'
alias grbd='git rebase $(git_develop_branch)'
alias grbi='git rebase -i'
alias grbm='git rebase $(git_main_branch)'
alias grbo='git rebase --onto'
alias grbom='git rebase origin/$(git_main_branch)'
alias grbs='git rebase --skip'

alias gcp='git cherry-pick'
alias gcpa='git cherry-pick --abort'
alias gcpc='git cherry-pick --continue'

alias gd='git diff'
alias gds='git diff --staged'
alias gdw='git diff --word-diff'
alias gdsw='git diff --staged --word-diff'
alias gdt='git diff-tree --no-commit-id --name-only -r'
alias gdup='git diff @{upstream}'

alias gst='git status'
alias gsb='git status -sb'
alias gss='git status -s'
alias gsh='git show'
alias gsps='git show --pretty=short --show-signature'
alias glg='git log --stat'
alias glgp='git log --stat -p'
alias glo='git log --oneline --decorate'
alias glog='git log --oneline --decorate --graph'
alias gloga='git log --oneline --decorate --graph --all'
alias glgg='git log --graph'
alias glgga='git log --graph --decorate --all'
alias glgm='git log --graph --max-count=10'
alias glod='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset'\'
alias glods='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset'\'' --date=short'
alias glol='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset'\'
alias glola='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset'\'' --alla'
alias glols='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset'\'' --stat'
alias gunwip='git log -n 1 | grep -q -c "\-\-wip\-\-" && git reset HEAD~1'
alias gbl='git blame -b -w'
alias gdct='git describe --tags $(git rev-list --tags --max-count=1)'
alias gcount='git shortlog -sn'

alias gf='git fetch'
alias gfo='git fetch origin'
alias gfa='git fetch --all --prune --jobs=10'
alias gp='git push'
alias gpv='git push -v'
alias gpd='git push --dry-run'
alias gpf='git push --force-with-lease'
alias 'gpf!'='git push --force'
alias gpoat='git push origin --all && git push origin --tags'
alias gpu='git push upstream'
alias gpsup='git push --set-upstream origin $(git_current_branch)'
alias ggpush='git push origin "$(git_current_branch)"'
alias gl='git pull'
alias glr='git pull --rebase'
alias glrv='git pull --rebase -v'
alias glra='git pull --rebase --autostash'
alias glrav='git pull --rebase --autostash -v'
alias glum='git pull upstream $(git_main_branch)'
alias ggpull='git pull origin "$(git_current_branch)"'

alias grt='git reset'
alias grth='git reset --hard'
alias grtu='git reset --'
alias grto='git reset origin/$(git_current_branch) --hard'
alias gpristine='git reset --hard && git clean -dffx'
alias grs='git restore'
alias grss='git restore --source'
alias grst='git restore --staged'
alias grm='git rm'
alias grmc='git rm --cached'
alias grwh='git rm --cached `git ls-files -i -c --exclude-from=.gitignore`'
alias grad='git rm -r --cached . && git add .'
alias gclean='git clean -id'
alias grev='git revert'

alias gcf='git config --list'
alias groot='cd "$(git rev-parse --show-toplevel || echo .)"'
alias gfg='git ls-files | grep'
alias grwhx='git ls-files -i -c --exclude-from=.gitignore | xargs git rm --cached'
alias gignored='git ls-files -v | grep "^[[:lower:]]"'
alias gignore='git update-index --assume-unchanged'
alias gunignore='git update-index --no-assume-unchanged'

alias gsi='git submodule init'
alias gsu='git submodule update'
alias gsd='git svn dcommit'
alias gsr='git svn rebase'
alias git-svn-dcommit-push='git svn dcommit && git push github $(git_main_branch):svntrunk'

alias gtl='gtl(){ git tag --sort=-v:refname -n -l "${1}*" }; noglob gtl'
alias gts='git tag -s'
alias gtv='git tag | sort -V'

# vim:ft=zsh
