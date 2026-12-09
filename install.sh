#!/bin/bash
set -e
cd "$(dirname "$0")"

# Install packages with `omarchy pkg` and languages with `omarchy install dev-env`, which uses mise.
omarchy pkg add atuin bash-preexec scrcpy grok-bot cursor-bin github-cli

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
ln -sf "$PWD/bash/dotfiles.sh" ~/.config/bash/dotfiles.sh
grep -qF 'dotfiles.sh' ~/.bashrc || echo 'source ~/.config/bash/dotfiles.sh' >>~/.bashrc

# Git
omarchy setup git --name "Nessa Jane Marin" --email nessajane@nessajane.tech
gh auth status &>/dev/null || gh auth login --git-protocol ssh
