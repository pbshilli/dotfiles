# Stop if something goes wrong
set -euo pipefail

# Set up main dotfile if needed
if [ ! -f ~/.tmux.conf ]; then
    echo "source ~/git/pbshilli-dotfiles/tmux/tmux.conf" > ~/.tmux.conf
fi
