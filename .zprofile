# Profile file. Runs on login. Environmenta variables are set here
source "$HOME/.config/user-dirs.dirs"
export XDG_DESKTOP_DIR XDG_DOWNLOAD_DIR XDG_DOCUMENTS_DIR XDG_MUSIC_DIR XDG_PICTURES_DIR XDG_VIDEOS_DIR  # etc.
export PATH="$HOME/.config/script:$HOME/.local/share/bob/nvim-bin:$PATH"
export XDG_DATA_DIRS="$HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CURRENT_DESKTOP=niri

# Default programs
export EDITOR="nvim"
export BROWSER="zen-browser"
export READER="zathura"
export PAGER=less

export BAT_PREVIEW="bat --color=always --style=numbers"

# MPD daemon start (if no other user instance exists)
[ ! -s ~/.config/mpd/pid ] && mpd
