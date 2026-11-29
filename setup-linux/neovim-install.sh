NEOVIM_VERSION='0.12.6'
NEOVIM_URL="https://github.com/neovim/neovim/releases/download/v$NEOVIM_VERSION/nvim-linux-x86_64.appimage"

# Stop if something goes wrong
set -euo pipefail

# Download Neovim AppImage
mkdir -p ~/Applications
pushd ~/Applications
curl --fail --location --output nvim.appimage.temp $NEOVIM_URL
install -m 755 nvim.appimage.temp nvim.appimage
rm nvim.appimage.temp
popd

# Install to CLI if needed
mkdir -p ~/.local/bin
ln -s -f ~/Applications/nvim.appimage ~/.local/bin/nvim

# Download/install Neovim packages
# NOTE: pbshilli-dotfiles/start will autoload on Neovim start
#       pbshilli-dotfiles/opt will only load with :packadd
mkdir -p ~/.local/share/nvim/site/pack/pbshilli-dotfiles/start
pushd ~/.local/share/nvim/site/pack/pbshilli-dotfiles/start

# Fuzzy file search
if [ ! -d fzf ]; then
    git clone https://github.com/junegunn/fzf.git
else
    pushd fzf
    git pull -p
    popd
fi

# Color scheme
if [ ! -d Apprentice ]; then
    git clone https://github.com/romainl/Apprentice.git
fi
# Apprentice generates errors at current master as of 2026-11-28,
# so pull it back a bit
pushd Apprentice
git fetch -p
git reset --hard cb051ec95d12fa34169bb384142b8e50e328cd97
popd

# File explorer
if [ ! -d vim-vinegar ]; then
    git clone https://github.com/tpope/vim-vinegar.git
else
    pushd vim-vinegar
    git pull -p
    popd
fi

if [ ! -d vim-dispatch ]; then
    git clone https://github.com/tpope/vim-dispatch.git
else
    pushd vim-dispatch
    git pull -p
    popd
fi

# CTAGS utility
if [ ! -d vim-gutentags ]; then
    git clone https://github.com/ludovicchabant/vim-gutentags.git
else
    pushd vim-gutentags
    git pull -p
    popd
fi

# Syntax highlighting
if [ ! -d vim-bitbake ]; then
    git clone https://github.com/kergoth/vim-bitbake.git
else
    pushd vim-bitbake
    git pull -p
    popd
fi

# Secure modelines
if [ ! -d securemodelines ]; then
    git clone https://github.com/ciaranm/securemodelines.git
else
    pushd securemodelines
    git pull -p
    popd
fi

popd

echo 'setup-TODO:neovim: Ensure wl-clipboard or xclip is installed' | tee -a ~/setup-TODO.txt
echo 'setup-TODO:neovim: Install python3-pylsp if needed'           | tee -a ~/setup-TODO.txt
