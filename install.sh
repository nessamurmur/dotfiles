#!/bin/bash
set -e
cd "$(dirname "$0")"

# Omarchy: packages via `omarchy pkg`, languages via `omarchy install dev-env` (mise)
omarchy pkg add atuin bash-preexec scrcpy grok-bot cursor-bin

for lang in node bun go python elixir rust; do
  omarchy install dev-env "$lang"
done
mise use --global gleam@latest

omarchy install ai cli claude
omarchy install ai cli opencode
omarchy install ai claude
omarchy install ai herdr
omarchy install terminal ghostty
omarchy install service tailscale

# Shell
mkdir -p ~/.config/bash
cp bash/dotfiles.sh ~/.config/bash/dotfiles.sh
grep -qF 'dotfiles.sh' ~/.bashrc || echo 'source ~/.config/bash/dotfiles.sh' >>~/.bashrc

# Git (interactive: confirms name/email from .gitconfig, installs gh and logs in)
cp git/.gitconfig ~/.gitconfig
omarchy setup git
