FZF_VERSION='0.75.0'
RIPGREP_URL="https://github.com/junegunn/fzf/releases/download/v$FZF_VERSION/fzf-$FZF_VERSION-linux_amd64.tar.gz"

# Stop if something goes wrong
set -euo pipefail

# Download fzf, extract to .local/bin (overwrite)
curl --fail --location --output ~/fzf-temp.tar.gz $RIPGREP_URL
mkdir -p ~/.local/bin
pushd ~/.local/bin
tar -xzvf ~/fzf-temp.tar.gz
popd
rm ~/fzf-temp.tar.gz

echo 'setup-TODO:fzf: Add `eval "$(fzf --bash)"` to end of .bashrc or .profile' | tee -a ~/setup-TODO.txt
