# Sourced from ~/.bashrc

alias be="bundle exec"
alias gitl="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"
alias gits="git status -sb"
alias gitd="git diff"

if command -v uv >/dev/null; then
  eval "$(uv generate-shell-completion bash)"
  eval "$(uvx --generate-shell-completion bash)"
fi

if command -v atuin >/dev/null; then
  [[ -f /usr/share/bash-preexec/bash-preexec.sh ]] && source /usr/share/bash-preexec/bash-preexec.sh
  eval "$(atuin init bash)"
fi
