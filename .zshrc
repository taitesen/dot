eval "$(zoxide init zsh)"
eval "$(fzf --zsh)"
eval "$(starship init zsh)"

zmodload zsh/complist
autoload -U compinit && compinit
autoload -U colors && colors

export GPG_TTY=$(tty)

# AUTO START TMUX
# if [ -x "$(command -v tmux)" ] && [ -z "${TMUX}" ]; then
#     if tmux has-session -t code 2>/dev/null; then
#         exec tmux attach -t code
#     else
#         exec tmux new -s code
#     fi
# fi

# ALIASES
alias l='eza -lh --git --no-time --no-filesize --group-directories-first --color=always --icons=always  --no-quotes'
alias ld='eza -D --color=always --icons=always --no-quotes'
alias ll='eza -Shl --git --total-size --no-time --group-directories-first --color=always --icons=always  --no-quotes'
alias lt='eza -xT -L2 --group-directories-first --color=always --icons=always  --no-quotes'
alias lta='eza -aT -L2 --group-directories-first --color=always --icons=always  --no-quotes'
alias ls='eza -x --color=always --icons=always --no-quotes'
alias la='ls -ad .?* --no-quotes --group-directories-first'
alias tree='eza -l -xT --no-quotes'
alias refresh='source ~/.zshrc'
alias list='fc-list | sed -e "s/^[^:]*://g"'
alias gd='git diff --color-moved'
alias gl="git log --all --graph --pretty=format:'%C(magenta)%h%C(white) %an %ar%C(auto) %D%n%s%n'"
: <<'IGNORE'
%h  -- commit hash
%an -- author name
%ar -- commit time
%D  -- ref names
%n  -- new line
IGNORE
alias update-mirror='sudo reflector --latest 10 --sort rate --save /etc/pacman.d/mirrorlist'
alias yta-aac='yt-dlp --extract-audio --audio-format aac'
alias yta-best='yt-dlp --extract-audio --audio-format best'
alias yta-flac='yt-dlp --extract-audio --audio-format flac'
alias ytv-best="yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=mp4]/bestvideo+bestaudio' --merge-output-format mp4"

## KITTY SPECIFIC
alias dump='
  f=$(mktemp --suffix=.log) &&
  kitty @ get-text --extent=all > "$f" &&
  kitty --wait nvim "$f" &&
  rm -f "$f"
'

# FZF ALIAS
alias fzf="fzf --preview \"$BAT_PREVIEW {}\" --preview-window=right,65%"
alias fvim="nvim \$(fzf)"

set -o vi
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
