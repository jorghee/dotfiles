##
## Aliases
##

alias avante='nvim -c "lua vim.defer_fn(function()require(\"avante.api\").zen_mode()end, 100)"'

# Production alias for immediate environment activation
alias sys-conda="load_conda_environment"

alias mtar='tar -zcvf' # mtar <compress_file> <file_list>
alias utar='tar -zxvf' # utar <compress_file>
alias mz='zip -r' # mz <compress_file> <file_list>
alias uz='unzip' # uz <compress_file> -d <dir>
alias sr='source $ZDOTDIR/.zshrc'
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
alias screenshot="$HOME/.config/hypr/scripts/screenshot.sh"

# vim:ft=zsh
