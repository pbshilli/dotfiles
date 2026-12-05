# Copy to ~/.bashrc
export VISUAL=/home/pbshilli/.local/bin/nvim

# Copy to ~/.bashrc AFTER the bash-completion section:
# Set up fzf shell integration
eval "$(fzf --bash)"

# GNOME Keyring command line utilities
# Requires ". ~/git/pbshilli-dotfiles/bash/gnome-keyring.sh" in ~/.bashrc
keyring-status-login
