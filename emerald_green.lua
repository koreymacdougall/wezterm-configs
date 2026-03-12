-- ~/.config/wezterm/forest_green.lua
local M = {}

M.colors = {
	-- Core colors
	foreground = "#C8E3C2", -- soft, slightly warm greenish foreground
	background = "#050807", -- very dark forest background

	cursor_bg = "#C8E3C2",
	cursor_fg = "#050807",
	cursor_border = "#C8E3C2",

	selection_bg = "#1E3A31",
	selection_fg = "#C8E3C2",

	scrollbar_thumb = "#23372F",
	split = "#2C4338",

	-- Subtle “dim” foreground for inactive stuff
	ansi = {
		"#0F1411", -- black
		"#CC6E6E", -- red (soft, not screaming)
		"#9FD6A3", -- green
		"#D7CB8A", -- yellow
		"#7AB7C7", -- blue
		"#C19ACB", -- magenta
		"#7DC3B8", -- cyan
		"#D4E5D2", -- white
	},
	brights = {
		"#1A231F", -- bright black
		"#E18484", -- bright red
		"#B4E2B1", -- bright green
		"#E4D797", -- bright yellow
		"#8CC7D6", -- bright blue
		"#D1AEE0", -- bright magenta
		"#8FD3C8", -- bright cyan
		"#E4F1E1", -- bright white
	},

	-- Indexed extra accents (optional)
	indexed = {
		[16] = "#A1D0A0", -- extra soft green
		[17] = "#E4D797", -- extra muted yellow
	},

	-- Tab bar styling
	tab_bar = {
		background = "#050807",

		active_tab = {
			bg_color = "#101915",
			fg_color = "#D9ECD7",
			intensity = "Bold",
			underline = "None",
			italic = false,
			strikethrough = false,
		},

		inactive_tab = {
			bg_color = "#050807",
			fg_color = "#6F8773",
		},

		inactive_tab_hover = {
			bg_color = "#0C120F",
			fg_color = "#A5C2AA",
			italic = true,
		},

		new_tab = {
			bg_color = "#050807",
			fg_color = "#607565",
		},

		new_tab_hover = {
			bg_color = "#0F1713",
			fg_color = "#C8E3C2",
			italic = true,
		},
	},
}

return M
