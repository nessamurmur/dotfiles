#!/bin/bash
set -e
cd "$(dirname "$0")"

# Omarchy: packages via `omarchy pkg`, languages via `omarchy install dev-env` (mise)
omarchy pkg add atuin bash-preexec scrcpy

for lang in node bun go python elixir rust; do
  omarchy install dev-env "$lang"
done
mise use --global gleam@latest

# Shell
mkdir -p ~/.config/bash
cp bash/dotfiles.sh ~/.config/bash/dotfiles.sh
grep -qF 'dotfiles.sh' ~/.bashrc || echo 'source ~/.config/bash/dotfiles.sh' >>~/.bashrc

# Git
cp git/.gitconfig ~/.gitconfig
