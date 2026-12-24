#!/usr/bin/env bash
set -euo pipefail

if (( EUID == 0 )); then
  echo 'Run this as your normal user, not root.' >&2
  exit 1
fi
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p "$HOME/.local/state/dotfiles-backups" "$HOME/.cache/copilot-command-ask"
backup=$(mktemp -d "$HOME/.local/state/dotfiles-backups/backup.XXXXXX")

while IFS= read -r -d '' file; do
  target="$HOME/$file"
  if [[ -e "$target" || -L "$target" ]]; then
    mkdir -p "$backup/$(dirname -- "$file")"
    cp -a -- "$target" "$backup/$file"
  fi
  mkdir -p "$(dirname -- "$target")"
  cp -a --remove-destination -- "$file" "$target"
done < <(printf '%s\0' .zshrc; find .config -type f -print0)

printf 'Configs installed. Backups: %s\n' "$backup"
