# zsh-autosuggestions: fish-like inline suggestions (grey text) based on history.
# Accept the whole suggestion with Right arrow / End, one word with Alt+Right.
# Symlinked by nix to ~/.local/share/zsh-plugins/zsh-autosuggestions.
local zas="$HOME/.local/share/zsh-plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"

if [ -f "$zas" ]; then
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
  ZSH_AUTOSUGGEST_USE_ASYNC=1
  source "$zas"
fi
