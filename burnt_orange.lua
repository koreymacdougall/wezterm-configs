-- ~/.config/wezterm/burnt_orange.lua
local M = {}
M.colors = {
	-- Core colors
	foreground = "#E8D5C4", -- warm cream
	background = "#0A0705", -- very dark warm black

	-- cursor_bg = "#E8D5C4",
	-- cursor_fg = "#0A0705",
	-- cursor_border = "#E8D5C4",

	cursor_bg = "#D08040",
	cursor_fg = "#0A0705",
	cursor_border = "#E8A055",

	selection_bg = "#3D2315",
	selection_fg = "#E8D5C4",
	scrollbar_thumb = "#2E1F15",
	split = "#4A3020",

	ansi = {
		"#120E0A", -- black
		"#C97A6A", -- red (terracotta)
		"#A8A078", -- green (olive/sage complement)
		"#D9A855", -- yellow (amber)
		"#7A9BA8", -- blue (muted teal complement)
		"#B89898", -- magenta (dusty rose)
		"#7DB5A8", -- cyan (sage teal)
		"#E0D0C0", -- white (warm cream)
	},
	brights = {
		"5C4435", -- bright black
		"#E08E7A", -- bright red
		"#BDB88A", -- bright green
		"#E8B862", -- bright yellow
		"#8CADB8", -- bright blue
		"#CAABAB", -- bright magenta
		"#8FC5B8", -- bright cyan
		"#F0E4D6", -- bright white
	},

	indexed = {
		[16] = "#D4853A", -- burnt orange accent
		[17] = "#E8B862", -- amber accent
	},

	tab_bar = {
		background = "#0A0705",
		active_tab = {
			bg_color = "#1A1210",
			fg_color = "#EEDCC8",
			intensity = "Bold",
			underline = "None",
			italic = false,
			strikethrough = false,
		},
		inactive_tab = {
			bg_color = "#0A0705",
			fg_color = "#8A7565",
		},
		inactive_tab_hover = {
			bg_color = "#140E0A",
			fg_color = "#C8A888",
			italic = true,
		},
		new_tab = {
			bg_color = "#0A0705",
			fg_color = "#6A5545",
		},
		new_tab_hover = {
			bg_color = "#1A1210",
			fg_color = "#E8D5C4",
			italic = true,
		},
	},
}
return M
