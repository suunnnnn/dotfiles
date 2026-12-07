#!/usr/bin/env bash
# Links these dotfiles into $HOME. Existing files are backed up as <name>.bak.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$DIR/$1" dest="$HOME/$2"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "$dest.bak"
    echo "backed up $dest -> $dest.bak"
  fi
  ln -sfn "$src" "$dest"
  echo "linked $dest -> $src"
}

link bash/.bash_aliases .bash_aliases
link git/.gitconfig     .gitconfig
echo "Done. Open a new terminal or run: source ~/.bashrc"
