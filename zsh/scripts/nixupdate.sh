#!/usr/bin/env bash
# Update flake inputs in ~/dotfiles/nix.
#
# Usage:
#   nixupdate                 interactive menu
#   nixupdate 7               by menu number (7 = all)
#   nixupdate nixpkgs nvf     by name, one or more
#   nixupdate all             every input in flake.lock (nix-darwin included)
#   nixupdate --list          print "name:description" (used by tab completion)
#
# Exits non-zero when nothing was updated, so `nixupdate && nixswitch` skips the rebuild.

# Menu order: keep it stable, the numbers are muscle memory.
inputs=(nixpkgs dotfiles home-manager nixgl zen-browser nvf)
menu=("${inputs[@]}" all Exit)

usage() {
  echo "Usage: nixupdate [number|input ...]"
  local i=1
  for item in "${menu[@]}"; do printf '  %d) %s\n' "$i" "$item"; i=$((i + 1)); done
}

# Turn a menu number into its name; names pass through unchanged.
resolve() {
  if [[ "$1" =~ ^[0-9]+$ ]]; then
    (( $1 >= 1 && $1 <= ${#menu[@]} )) || { echo "Not a valid number: $1" >&2; usage >&2; exit 1; }
    echo "${menu[$1 - 1]}"
  else
    echo "$1"
  fi
}

case "${1:-}" in
  --list)
    i=1
    for item in "${inputs[@]}"; do echo "$item:[$i] update $item"; i=$((i + 1)); done
    echo "all:[$i] update every input"
    exit 0 ;;
  -h|--help) usage; exit 0 ;;
esac

if [ $# -eq 0 ]; then
  PS3="Choose what do you want to update (number): "
  select choice in "${menu[@]}"; do
    [[ -n "$choice" ]] && break
    echo "Not a valid choice, retry"
  done
  set -- "$choice"
fi

targets=()
for arg in "$@"; do
  name=$(resolve "$arg") || exit 1
  case "$name" in
    Exit|"") exit 1 ;;
    all|tutto) targets=(); all=1; break ;;
    *) targets+=("$name") ;;
  esac
done

cd ~/dotfiles/nix || exit 1

# Only use sudo if flake.lock isn't writable (sudo would leave it root-owned)
nix_cmd=(nix)
[[ -e flake.lock && ! -w flake.lock ]] && nix_cmd=(sudo nix)
if [[ -n "${all:-}" ]]; then
  echo "Updating all inputs on $(uname)"
  "${nix_cmd[@]}" flake update
else
  echo "Updating ${targets[*]} on $(uname)"
  "${nix_cmd[@]}" flake update "${targets[@]}"
fi
