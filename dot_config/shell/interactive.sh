# ~/.config/shell/interactive.sh — sourced by bash and zsh at the end
if [ -n "${ZSH_VERSION:-}" ]; then _shell=zsh; else _shell=bash; fi

command -v eza >/dev/null && alias ls='eza' ll='eza -l --icons=auto --group-directories-first'
command -v bat >/dev/null && alias cat='bat --style=plain --paging=never'
command -v nvim >/dev/null && alias vim='nvim'
if command -v ug >/dev/null; then
  alias grep='ug' egrep='ug -E' fgrep='ug -F'
  alias xzgrep='ug -z' xzegrep='ug -zE' xzfgrep='ug -zF'
fi

# Starship's Bash init defines starship_precmd;
# its zsh init defines prompt_starship_precmd.
# If either already exists, Starship is initialized in this shell.
if command -v starship >/dev/null &&
  ! command -v starship_precmd >/dev/null 2>&1 &&
  ! command -v prompt_starship_precmd >/dev/null 2>&1; then
  eval "$(starship init "$_shell")"
fi
command -v zoxide >/dev/null && eval "$(zoxide init "$_shell")"
command -v fzf >/dev/null && eval "$(fzf --"$_shell")"
# command -v direnv >/dev/null && eval "$(direnv hook "$_shell")"
# command -v mise >/dev/null && eval "$(mise activate "$_shell")"

unset _shell
