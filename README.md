# wezterm-setup

My WezTerm setup: VS Code-style dark theme, pane shortcuts, and live views of what changed in a git project.

## Install

```bash
git clone https://github.com/tusharsgh/wezterm-setup.git ~/wezterm-setup
~/wezterm-setup/install.sh
```

The script installs lazygit with Homebrew if it's missing, then symlinks the files below into place. Any existing file is kept as `*.bak`. Because they're symlinks, editing the repo updates your live config.

| File | Goes to |
| --- | --- |
| `wezterm.lua` | `~/.wezterm.lua` |
| `bin/folder-changes` | `~/.local/bin/folder-changes` |
| `lazygit/config.yml` | `~/Library/Application Support/lazygit/config.yml` (macOS) |

## Shortcuts

| Keys | What it does |
| --- | --- |
| Cmd+Shift+D | lazygit on the right: changed files grouped by folder, with diffs |
| Cmd+Shift+F | Live summary along the bottom: files, new files and lines added/removed per folder |
| Cmd+\\ | Split pane |
| Cmd+Opt+← / → | Move between panes |
| Cmd+W | Close pane |
| Cmd+Shift+[ / ] | Previous / next tab |
| Cmd+Shift+P | Command palette |

Both change views work inside a git project only.
