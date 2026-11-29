CTAGS_VERSION='6.2.1'

# Stop if something goes wrong
set -euo pipefail

mkdir -p ~/git
pushd ~/git
if [ ! -d ctags ]; then
    git clone https://github.com/universal-ctags/ctags.git
fi
pushd ctags
git fetch -p
git reset --hard "v$CTAGS_VERSION"
./autogen.sh
./configure  --prefix=$HOME/.local
make
make install

popd
popd
