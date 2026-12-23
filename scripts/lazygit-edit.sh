#!/usr/bin/env bash
# lazygit's editor (see lazygit/config.yml): opens the file in the parent nvim and hides lazygit.
set -eu

file="${1:-}"
line="${2:-1}"

[ -z "$file" ] && exit 0

if [ -z "${NVIM:-}" ]; then
  exec nvim "+${line}" -- "$file"
fi

# Double any single quotes so the name is safe inside a Vim single-quoted string.
esc_file=${file//\'/\'\'}
nvim --server "$NVIM" --remote-expr "v:lua.LazygitEdit('${esc_file}', ${line})" >/dev/null
