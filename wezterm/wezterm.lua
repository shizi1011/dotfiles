local wezterm = require("wezterm")

local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder()
end

-- ============================================================
-- Window
-- ============================================================

-- config.default_cwd = "~"

config.window_close_confirmation = "NeverPrompt"
config.automatically_reload_config = true

config.window_decorations = "NONE"

config.adjust_window_size_when_changing_font_size = false

config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

-- ============================================================
-- Font
-- ============================================================

config.font_size = 10

config.font = wezterm.font({
	family = "JetBrainsMono Nerd Font",
	harfbuzz_features = {
		"calt=0",
		"clig=0",
		"liga=0",
	},
})
-- config.font = wezterm.font("JetBrains Mono", { weight = "Regular" })

-- ============================================================
-- Cursor
-- ============================================================

config.default_cursor_style = "SteadyBar"

-- ============================================================
-- Tabs
-- ============================================================

config.enable_tab_bar = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false

-- ============================================================
-- Appearance
-- ============================================================

config.colors = {
	background = "#282a36",
}

config.window_background_opacity = 1.0
config.text_background_opacity = 1.0

-- Optional wallpaper
-- config.window_background_image =
-- 	"/home/YOUR_USERNAME/Pictures/csm-wallpaper.png"

config.window_background_image_hsb = {
	brightness = 0.1,
	hue = 1.0,
	saturation = 1.0,
}

-- ============================================================
-- Wayland / GPU
-- ============================================================

config.front_end = "WebGpu"
-- config.front_end = "OpenGL"
config.enable_wayland = false

-- ============================================================
-- Keybindings
-- ============================================================

config.keys = {
	-- Ctrl + Enter
	{
		key = "Enter",
		mods = "CTRL",
		action = wezterm.action.SendString("\x1b[13;5u"),
	},

	-- Shift + Enter
	{
		key = "Enter",
		mods = "SHIFT",
		action = wezterm.action.SendString("\x1b[13;2u"),
	},

	-- Ctrl + Shift + N
	{
		key = "N",
		mods = "CTRL|SHIFT",
		action = wezterm.action.SpawnWindow,
	},
}

-- ============================================================
-- Hyperlinks
-- ============================================================

config.hyperlink_rules = {
	-- (URL)
	{
		regex = "\\((\\w+://\\S+)\\)",
		format = "$1",
		highlight = 1,
	},

	-- [URL]
	{
		regex = "\\[(\\w+://\\S+)\\]",
		format = "$1",
		highlight = 1,
	},

	-- {URL}
	{
		regex = "\\{(\\w+://\\S+)\\}",
		format = "$1",
		highlight = 1,
	},

	-- <URL>
	{
		regex = "<(\\w+://\\S+)>",
		format = "$1",
		highlight = 1,
	},

	-- Normal URL
	{
		regex = "[^(]\\b(\\w+://\\S+[)/a-zA-Z0-9-]+)",
		format = "$1",
		highlight = 1,
	},
}

return config
