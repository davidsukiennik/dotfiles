# ~/.config/shell/interactive.sh — sourced by bash and zsh at the end
if [ -n "${ZSH_VERSION:-}" ]; then _shell=zsh; else _shell=bash; fi

# bling sets BLING_SOURCED=1 after it has set aliases and hooks;
# only provide a baseline when bling isn't present (work machines, other distros)
if [ "${BLING_SOURCED:-0}" != "1" ]; then
  command -v eza >/dev/null && alias ls='eza' ll='eza -l --icons=auto --group-directories-first'
  command -v bat >/dev/null && alias cat='bat --style=plain --pager=never'
  command -v ug >/dev/null && alias grep='ug'
  command -v starship >/dev/null && eval "$(starship init "$_shell")"
  command -v zoxide >/dev/null && eval "$(zoxide init "$_shell")"
  command -v direnv >/dev/null && eval "$(direnv hook "$_shell")"
  command -v mise >/dev/null && eval "$(mise activate "$_shell")"
fi

eval "$(fzf --"$_shell")"

# yours on every machine
command -v nvim >/dev/null && alias vim='nvim'
unset _shell
