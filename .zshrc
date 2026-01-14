HISTFILE=~/.zsh/.history
HISTSIZE=1000
SAVEHIST=1000
# zstyle :compinstall filename '/home/nadavhanan/.zsh/.zshrc'
autoload -Uz compinit
compinit

export EDITOR='nvim'
export VISUAL='nvim'
export MANPAGER='nvim +Man!'
export QT_STYLE_OVERRIDE=Fusion

# vi mode
bindkey -v
# Change cursor shape for different vi modes.
function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]] ||
     [[ $1 = 'block' ]]; then
    echo -ne '\e[1 q'

  elif [[ ${KEYMAP} == main ]] ||
       [[ ${KEYMAP} == viins ]] ||
       [[ ${KEYMAP} = '' ]] ||
       [[ $1 = 'beam' ]]; then
    echo -ne '\e[5 q'
  fi
}
zle -N zle-keymap-select
# Use beam shape cursor on startup.
echo -ne '\e[5 q'
# Use beam shape cursor for each new prompt.
preexec() {
   echo -ne '\e[5 q'
}

# aliases
# alias cdf='cd "`find . -type d|fzf --height=10 --layout=reverse`"'
alias cdf='cd $(fd -u -t d | fzf --style minimal --layout=reverse --height=10)'
alias tlf='tldr -l| fzf --preview="tldr --color=always {1}" --preview-window="80%" --padding 5,30 --style=minimal'
alias afzf='fzf "preview=bat --style=numbers --color=always --line-range :500 {}"'
alias ls='eza'
alias ll='eza -lh --icons --total-size'
alias spot="spotify_player" #'flatpak run io.github.hrkfdn.ncspot'
alias v='uv run nvim'
alias o='xdg-open'
alias prt='bat -l conf -p'
alias p='sudo pacman'
t () {
  if tmux has-session 2>/dev/null; then
    tmux attach
  else
    tmux new -d -s main 'nvim'
    tmux new-window -t main:2
    tmux attach-session -t main
  fi
}
dt() {
  ~/.zsh/battery.sh
  date "+Date:%t%F%nTime:%t%H:%M:%S"
  curl "wttr.in/Jerusalem?format=wttr:+++%f+%C+%c\nsunset:+%s\n"
}
# find imports in python files
pyimprts() {
  find . -name '*.py' -type f -not -path '*/.*' -exec grep import {} ';' | sort -u
}

mem() {
echo $(date -u +"%Y-%m-%d %H:%M:%S ") $(echo jslkaf) >> ~/Documents/md_files/mem.md
}

# cmp opts
zstyle ':completion:*' menu select # tab opens cmp menu
# zstyle ':completion:*' special-dirs true # force . and .. to show in cmp menu
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33 # colorize cmp menu
zstyle ':completion:*' squeeze-slashes false # explicit disable to allow /*/ expansion
setopt correct
PROMPT="%F{blue} %~ %f" 

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

# syntax highlighting
# requires zsh-syntax-highlighting package
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# add .cargo to path
# export PATH="$PATH:~/.cargo/bin"
# . "$HOME/.local/bin/env"
