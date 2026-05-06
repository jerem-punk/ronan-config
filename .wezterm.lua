local wezterm = require 'wezterm'
local act = wezterm.action

local config = wezterm.config_builder()

-- wsl
config.default_prog = { 'wsl.exe', '--cd', '~' }

-- police qui va bien
config.font = wezterm.font 'DejaVuSansM Nerd Font'
config.font_size = 11

-- curseur clignotant
config.default_cursor_style = 'BlinkingBlock'
config.cursor_blink_rate = 800

-- scrollbar
config.enable_scroll_bar = true

-- panels inactifs sombres
config.inactive_pane_hsb = {
  saturation = 0.7,
  brightness = 0.45,
}

-- ctrl+shift+e/o = split
-- alt + flèche = focus sur un panel
config.keys = {
  {
    key = 'e',
    mods = 'CTRL|SHIFT',
    action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  {
    key = 'o',
    mods = 'CTRL|SHIFT',
    action = act.SplitVertical { domain = 'CurrentPaneDomain' },
  },

  {
    key = 'LeftArrow',
    mods = 'ALT',
    action = act.ActivatePaneDirection 'Left',
  },
  {
    key = 'RightArrow',
    mods = 'ALT',
    action = act.ActivatePaneDirection 'Right',
  },
  {
    key = 'UpArrow',
    mods = 'ALT',
    action = act.ActivatePaneDirection 'Up',
  },
  {
    key = 'DownArrow',
    mods = 'ALT',
    action = act.ActivatePaneDirection 'Down',
  },
}

return config
