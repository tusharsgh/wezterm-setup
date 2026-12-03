#!/bin/bash
# Links this repo's files into place. Existing files are backed up as *.bak.
set -e
cd "$(dirname "$0")"; REPO="$PWD"
command -v lazygit >/dev/null || { command -v brew >/dev/null && brew install lazygit; }
link() { mkdir -p "$(dirname "$2")"; [ -e "$2" ] && [ ! -L "$2" ] && mv "$2" "$2.bak"; ln -sfn "$REPO/$1" "$2"; echo "linked $2"; }
link wezterm.lua            "$HOME/.wezterm.lua"
link bin/folder-changes     "$HOME/.local/bin/folder-changes"
case "$(uname)" in
  Darwin) link lazygit/config.yml "$HOME/Library/Application Support/lazygit/config.yml" ;;
  *)      link lazygit/config.yml "${XDG_CONFIG_HOME:-$HOME/.config}/lazygit/config.yml" ;;
esac
echo "Done. Reload WezTerm with Cmd+Shift+R."
