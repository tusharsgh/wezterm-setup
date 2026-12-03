local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- Find a program in common install locations (GUI apps don't inherit the shell PATH)
local function find_bin(name)
  for _, dir in ipairs { wezterm.home_dir .. '/.local/bin', '/opt/homebrew/bin', '/usr/local/bin', '/usr/bin' } do
    local f = io.open(dir .. '/' .. name, 'r')
    if f then f:close() return dir .. '/' .. name end
  end
  return name
end

-- VS Code dark look
config.colors = {
  background = '#1E1E1E',
  foreground = '#D4D4D4',
  cursor_bg = '#AEAFAD',
  selection_bg = '#264F78',
  selection_fg = '#FFFFFF',
}
config.font = wezterm.font 'Menlo'
config.font_size = 14
config.window_padding = { left = 12, right = 12, top = 8, bottom = 8 }
config.hide_tab_bar_if_only_one_tab = true

config.keys = {
  { key = 'p', mods = 'CMD|SHIFT', action = act.ActivateCommandPalette },
  { key = '\\', mods = 'CMD', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  -- Live diff pane: lazygit on the right, in the current pane's folder (auto-refreshes as files change)
  { key = 'd', mods = 'CMD|SHIFT', action = act.SplitPane {
      direction = 'Right',
      size = { Percent = 45 },
      command = { args = { find_bin 'lazygit' } },
  } },
  -- Live folder summary: which folders have changes, file counts, lines added/removed (refreshes every 2s)
  { key = 'f', mods = 'CMD|SHIFT', action = act.SplitPane {
      direction = 'Down',
      size = { Percent = 30 },
      command = { args = { find_bin 'folder-changes' } },
  } },
  { key = 'w', mods = 'CMD', action = act.CloseCurrentPane { confirm = true } },
  { key = 'LeftArrow', mods = 'CMD|OPT', action = act.ActivatePaneDirection 'Left' },
  { key = 'RightArrow', mods = 'CMD|OPT', action = act.ActivatePaneDirection 'Right' },
  { key = '[', mods = 'CMD|SHIFT', action = act.ActivateTabRelative(-1) },
  { key = ']', mods = 'CMD|SHIFT', action = act.ActivateTabRelative(1) },

  -- Editor-style text movement at the shell prompt
  { key = 'LeftArrow', mods = 'OPT', action = act.SendString '\x1bb' },
  { key = 'RightArrow', mods = 'OPT', action = act.SendString '\x1bf' },
  { key = 'LeftArrow', mods = 'CMD', action = act.SendString '\x01' },
  { key = 'RightArrow', mods = 'CMD', action = act.SendString '\x05' },
  { key = 'Backspace', mods = 'CMD', action = act.SendString '\x15' },
  { key = '|', mods = 'LEADER|SHIFT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = '-', mods = 'LEADER',       action = act.SplitVertical   { domain = 'CurrentPaneDomain' } },
  -- navigate
  { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },
  -- zoom / close
  { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },
  { key = 'x', mods = 'LEADER', action = act.CloseCurrentPane { confirm = true } },
}

return config
