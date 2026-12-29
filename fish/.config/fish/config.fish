# Project Mustafar — Fish shell configuration

set -gx SHELL /usr/bin/fish
set -gx EDITOR nvim

# Add ~/.local/bin cleanly to PATH
fish_add_path ~/.local/bin

# Colored man pages via bat
set -gx MANROFFOPT "-c"
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

# Minimal greeting (comment out if you prefer an empty terminal)
function fish_greeting
    fastfetch
end

# Timestamped history
function history
    builtin history --show-time='%F %T '
end

# Modern ls via eza
alias ls='eza -al --color=auto --group-directories-first --icons=auto'
alias la='eza -a --color=auto --group-directories-first --icons=auto'
alias ll='eza -l --color=auto --group-directories-first --icons=auto'
alias lt='eza -aT --color=auto --group-directories-first --icons=auto'

# Navigation & system shortcuts
alias ..='cd ..'
alias ...='cd ../..'
alias update='yay'
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'
alias jctl='journalctl -p 3 -xb'
alias weather='curl wttr.in'

# Initialize Starship prompt (interactive shells only)
if status is-interactive
    starship init fish | source
end
# Smart directory jumping & fuzzy history search
if status is-interactive
    zoxide init fish | source
    fzf --fish | source
end
set -gx GOPATH ~/.local/share/go
