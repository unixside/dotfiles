local wezterm = require('wezterm')

-- Wezterm Configuration
-- local theme = require('lua/rose-pine').main
local config = wezterm.config_builder()

-- local dark = 'Ibm3270 (Gogh)'
local dark = 'Modus-Vivendi'
-- local dark = 'tokyonight_night'
-- local light = 'rose-pine-dawn'
local light = 'Modus-Operandi'

function get_appearance()
    if wezterm.gui then
        return wezterm.gui.get_appearance()
    end
    return 'Dark'
end

function scheme_for_appearance(appearance)
    if appearance:find 'Dark' then
        return dark
    else
        return light
    end
end

function transparency_when_dark(appearance, opacity)
    if appearance:find 'Dark' and opacity < 1.0  then
        config.colors = {  background  = '#000000', }
        return opacity
    else
        return 1.0
    end
end

config.term = "wezterm"
config.font = wezterm.font_with_fallback {
    { family = "Terminus (TTF)", weight = 'Medium' },
    { family = "JetBrains Mono NL", weight = 'Light' },
    { family = "Source Code Pro", weight = 'Regular' },
    { family = "Aporetic Sans Mono", weight = 'Regular' },
    { family = "Iosevka NF", weight = 'Regular' },
    -- { family = "Ibm Plex Mono", weight = 'Regular' },
    -- { family = "Roboto Mono" , weight = 'Medium' },    
    "Symbols Nerd Font",
    "Noto Color Emoji",
}

config.font_size = 14.0
config.line_height = 1.0
config.enable_wayland = true
config.front_end = "WebGpu"
config.color_scheme = scheme_for_appearance(get_appearance())
config.tab_bar_at_bottom = false
config.use_fancy_tab_bar = false
config.window_background_opacity = transparency_when_dark(get_appearance(), 0.85)
config.default_cursor_style = 'BlinkingBar'
config.animation_fps = 100
config.cursor_blink_ease_in = 'Constant'
config.cursor_blink_ease_out = 'Constant'
config.cursor_blink_rate = 500
config.adjust_window_size_when_changing_font_size = false
config.window_decorations = " NONE "

local padding = 5

config.window_padding = {
	left = padding,
	right = padding,
	top = padding,
	bottom = padding,
}

config.keys = {
    { key = 'l', mods = 'ALT', action = wezterm.action.ShowLauncher },
    { key = '9', mods = 'ALT',
      action = wezterm.action.ShowLauncherArgs { flags = 'FUZZY|TABS|WORKSPACES'} },
}

wezterm.on('update-right-status', function(window)
    local date = wezterm.strftime '%Y-%m-%d %H:%M:%S'

    window:set_right_status(wezterm.format {
        { Attribute = { Italic = true } },
        -- { Attribute = { Intensity = "Normal" } },
        { Foreground = { Color = "white"} },
        { Text = date .. " " },
    })
end)

return config
