RIPGREP_VERSION='16.0.0'
RIPGREP_DIR="ripgrep-$RIPGREP_VERSION-x86_64-unknown-linux-gnu"
RIPGREP_URL="https://github.com/BurntSushi/ripgrep/releases/download/$RIPGREP_VERSION/$RIPGREP_DIR.tar.gz"

# Stop if something goes wrong
set -euo pipefail

# Download ripgrep
mkdir -p ~/Applications
pushd ~/Applications
curl --fail --location --output ripgrep-temp.tar.gz $RIPGREP_URL
tar -xzvf ripgrep-temp.tar.gz
rm -rf ripgrep
mv $RIPGREP_DIR ripgrep
rm ripgrep-temp.tar.gz
popd

# Install to CLI if needed
mkdir -p ~/.local/bin
ln -s -f ~/Applications/ripgrep/rg ~/.local/bin/rg

# Install bash completion if needed
mkdir -p ~/.local/share/bash-completion/completions
ln -s -f ~/Applications/ripgrep/complete/rg.bash ~/.local/share/bash-completion/completions/rg.bash

# Install man page if needed
mkdir -p ~/.local/share/man/man1
ln -s -f ~/Applications/ripgrep/doc/rg.1 ~/.local/share/man/man1/rg.1

echo 'setup-TODO:ripgrep: Add `export RIPGREP_COFNIG_PATH=~/git/pbshilli-dotfiles/ripgrep/ripgrep.cfg` to .bashrc' | tee -a ~/setup-TODO.txt
