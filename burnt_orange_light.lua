-- ~/.config/wezterm/burnt_orange_light.lua
-- Light companion to burnt_orange.lua
local M = {}
M.colors = {
	-- Core colors
	foreground = "#3D2315", -- dark warm brown
	background = "#FBF1E6", -- warm cream

	cursor_bg = "#D08040",
	cursor_fg = "#FBF1E6",
	cursor_border = "#D08040",

	selection_bg = "#E8C9A8",
	selection_fg = "#3D2315",
	scrollbar_thumb = "#D8C0A8",
	split = "#D4A878",

	ansi = {
		"#3D2315", -- black (dark brown)
		"#B04030", -- red (deep terracotta)
		"#5A7038", -- green (olive)
		"#A07020", -- yellow (dark amber)
		"#3A6878", -- blue (deep teal)
		"#885060", -- magenta (muted rose)
		"#387868", -- cyan (deep sage)
		"#5C4435", -- white (medium brown, for contrast)
	},
	brights = {
		"#6A5545", -- bright black
		"#C85040", -- bright red
		"#6A8040", -- bright green
		"#B88030", -- bright yellow
		"#4A7888", -- bright blue
		"#A06878", -- bright magenta
		"#488878", -- bright cyan
		"#1A1210", -- bright white (near-black)
	},

	indexed = {
		[16] = "#C06820", -- burnt orange accent
		[17] = "#B88030", -- amber accent
	},

	tab_bar = {
		background = "#F0E4D6",
		active_tab = {
			bg_color = "#FBF1E6",
			fg_color = "#3D2315",
			intensity = "Bold",
			underline = "None",
			italic = false,
			strikethrough = false,
		},
		inactive_tab = {
			bg_color = "#F0E4D6",
			fg_color = "#8A7565",
		},
		inactive_tab_hover = {
			bg_color = "#F5EBD8",
			fg_color = "#5C4435",
			italic = true,
		},
		new_tab = {
			bg_color = "#F0E4D6",
			fg_color = "#8A7565",
		},
		new_tab_hover = {
			bg_color = "#F5EBD8",
			fg_color = "#3D2315",
			italic = true,
		},
	},
}
return M
