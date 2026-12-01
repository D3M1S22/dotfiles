# Zsh plugins index.
# Each plugin lives in ./<name>/<name>.zsh. Order matters: plugins are loaded top to bottom.
# Packages are installed by nix/home/module/zsh-plugins/zsh-plugins.nix.
local plugins_dir="${${(%):-%N}:A:h}"

local -a zsh_plugins=(
  zsh-autosuggestions   # inline grey suggestions while typing (load before atuin)
  atuin                 # Rust: searchable shell history (Ctrl-R / Up arrow)
)

for plugin in $zsh_plugins; do
  [ -f "$plugins_dir/$plugin/$plugin.zsh" ] && source "$plugins_dir/$plugin/$plugin.zsh"
done
unset plugin
