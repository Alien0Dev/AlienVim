#!/bin/bash

set -e

REPO="https://github.com/Alien0Dev/AlienVim"
TARGET="$HOME/.config/nvim"

echo "Setting up AlienVim..."

if [ -d "$TARGET/.git" ]; then
  echo "Existing installation detected. Updating..."
  git -C "$TARGET" pull
else
  echo "Cloning fresh installation..."
  git clone "$REPO" "$TARGET"
fi

echo "Done. Launch Neovim with: nvim"
