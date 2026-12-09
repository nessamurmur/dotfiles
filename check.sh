#!/bin/bash
cd "$(dirname "$0")"
fail=0

check() {
  if bash -ic "$2" &>/dev/null; then
    echo "ok    $1"
  else
    echo "FAIL  $1"
    fail=1
  fi
}

for cmd in atuin scrcpy grok-bot cursor claude opencode herdr ghostty tailscale gh node bun go python elixir cargo gleam; do
  check "$cmd installed" "command -v $cmd"
done

check "bashrc sources dotfiles.sh once" '(( $(grep -c dotfiles.sh ~/.bashrc) == 1 ))'
check "dotfiles.sh links to this repo" "[[ ~/.config/bash/dotfiles.sh -ef $PWD/bash/dotfiles.sh ]]"
check "aliases load" 'alias gits'
check "atuin loads" '[[ -n $ATUIN_SESSION ]]'
check "ghostty is the default terminal" '[[ $(xdg-terminal-exec --print-id) == com.mitchellh.ghostty.desktop ]]'
check "git identity set" '[[ $(git config --global user.email) == nessajane@nessajane.tech ]]'
check "signed in to GitHub" 'gh auth status'

exit $fail
