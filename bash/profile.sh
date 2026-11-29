# Copy to ~/.bashrc
export VISUAL=/home/pbshilli/.local/bin/nvim

# Set up fzf
eval "$(fzf --bash)"

# GNOME Keyring command line utilities
# Requires ". ~/git/pbshilli-dotfiles/bash/gnome-keyring.sh" in ~/.bashrc
keyring-status-login
