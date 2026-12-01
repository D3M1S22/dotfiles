# atuin (Rust): replaces shell history with a SQLite database + fuzzy search UI.
# Ctrl-R / Up arrow open the search; also feeds zsh-autosuggestions as a strategy.
# Import existing history once with: atuin import auto
if command -v atuin >/dev/null 2>&1; then
  eval "$(atuin init zsh)"
fi
