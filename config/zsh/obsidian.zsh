# Obsidian Minimal Shell — source this from ~/.zshrc
eval "$(/opt/homebrew/bin/brew shellenv)"
export TERMINAL="Ghostty"

# Modern CLI replacements
alias ls="eza --icons --group-directories-first"
alias ll="eza -la --icons --git --group-directories-first"
alias lt="eza --tree --level=2 --icons"
alias cat="bat --style=plain --paging=never"
alias top="btop"

# Smarter cd (zoxide) & fuzzy search (fzf)
eval "$(zoxide init zsh)"
source <(fzf --zsh)
export FZF_DEFAULT_OPTS="--color=bg+:#1b1f28,bg:#0b0d12,spinner:#ffffff,hl:#ffffff,fg:#cbd5e1,header:#8c96a8,info:#e5e7eb,pointer:#ffffff,marker:#ffffff,fg+:#ffffff,prompt:#ffffff,hl+:#ffffff,border:#3a3f4b --height=45% --layout=reverse --border=rounded"

# Starship prompt
eval "$(starship init zsh)"
