local wezterm = require("wezterm")
local emerald_green = require("emerald_green")
local burnt_orange = require("burnt_orange")
local burnt_orange_light = require("burnt_orange_light")

local function get_appearance()
	if wezterm.gui then
		return wezterm.gui.get_appearance()
	end
	return "Dark"
end

local function colors_for_appearance(appearance)
	if appearance:find("Dark") then
		return burnt_orange.colors
	else
		return burnt_orange_light.colors
	end
end

return {
	font_size = 13.5,

	colors = colors_for_appearance(get_appearance()),

	-- window_decorations = "NONE",
	window_decorations = "RESIZE",
	use_fancy_tab_bar = false,
	show_tabs_in_tab_bar = true,
	hide_tab_bar_if_only_one_tab = true,

	-- Pane navigation
	keys = {
		{ key = "h", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Left") },
		{ key = "j", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Down") },
		{ key = "k", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Up") },
		{ key = "l", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Right") },

		-- Leader key activation (Ctrl+Space)
		{
			key = "Space",
			mods = "CTRL",
			action = wezterm.action.ActivateKeyTable({
				name = "leader",
				timeout_milliseconds = 3000,
			}),
		},

		-- Split horizontally
		{
			key = "s",
			mods = "CTRL|SHIFT",
			action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
		},
		{
			key = '"',
			mods = "CTRL|SHIFT",
			action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
		},
		-- Split vertically
		{
			key = "v",
			mods = "CTRL|SHIFT",
			action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "%",
			mods = "CTRL|SHIFT",
			action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
		},
		-- Switch to next tab (Ctrl + ])
		{
			key = "]",
			mods = "CTRL",
			action = wezterm.action.ActivateTabRelative(1),
		},
		-- Switch to previous tab (Ctrl + [)
		{
			key = "[",
			mods = "CTRL",
			action = wezterm.action.ActivateTabRelative(-1),
		},
	},

	-- Key tables should be at the top level, not inside keys
	key_tables = {
		leader = {
			-- Pane splitting (tmux-style)
			{
				key = '"',
				action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
			},
			{
				key = "%",
				action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
			},
			{
				key = "v",
				action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
			},
			{
				key = "s",
				action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
			},

			-- Create equal splits
			{
				key = "3",
				action = wezterm.action_callback(function(window, pane)
					local tab = window:active_tab()
					tab:set_zoomed(false)
					pane:split({ direction = "Right", size = 0.33 })
					pane:split({ direction = "Right", size = 0.5 })
				end),
			},
			{
				key = "4",
				action = wezterm.action_callback(function(window, pane)
					local tab = window:active_tab()
					tab:set_zoomed(false)
					pane:split({ direction = "Right", size = 0.25 })
					pane:split({ direction = "Right", size = 0.33 })
					pane:split({ direction = "Right", size = 0.5 })
				end),
			},

			-- Create 2x2 grid
			{
				key = "g",
				action = wezterm.action_callback(function(window, pane)
					local tab = window:active_tab()
					tab:set_zoomed(false)
					local bottom_pane = pane:split({ direction = "Bottom", size = 0.5 })
					pane:split({ direction = "Right", size = 0.5 })
					bottom_pane:split({ direction = "Right", size = 0.5 })
				end),
			},

			-- Tmux-style pane management
			{
				key = "x",
				action = wezterm.action.CloseCurrentPane({ confirm = true }),
			},
			{
				key = "z",
				action = wezterm.action.TogglePaneZoomState,
			},
			{
				key = "!",
				action = wezterm.action.MoveTabRelative(-1),
			},

			-- Tab management (tmux-style)
			{
				key = "c",
				action = wezterm.action.SpawnTab("CurrentPaneDomain"),
			},
			{
				key = "n",
				action = wezterm.action.ActivateTabRelative(1),
			},
			{
				key = "p",
				action = wezterm.action.ActivateTabRelative(-1),
			},
			{
				key = "&",
				action = wezterm.action.CloseCurrentTab({ confirm = true }),
			},
			{
				key = ",",
				action = wezterm.action.PromptInputLine({
					description = "Enter new name for tab",
					action = wezterm.action_callback(function(window, pane, line)
						if line then
							window:active_tab():set_title(line)
						end
					end),
				}),
			},

			-- close current window
			{
				key = "W",
				mods = "SHIFT",
				action = wezterm.action.CloseCurrentTab({ confirm = true }),
			},
			-- Pane resizing (enter resize mode)
			{
				key = "r",
				action = wezterm.action.ActivateKeyTable({
					name = "resize_pane",
					one_shot = false,
				}),
			},

			-- Detach (close WezTerm - tmux detach equivalent)
			{
				key = "d",
				action = wezterm.action.QuitApplication,
			},

			-- Reload config (tmux source-file equivalent)
			{
				key = "R",
				mods = "SHIFT",
				action = wezterm.action.ReloadConfiguration,
			},
		},

		-- Resize mode (activated by leader+r)
		resize_pane = {
			{
				key = "h",
				action = wezterm.action.AdjustPaneSize({ "Left", 5 }),
			},
			{
				key = "l",
				action = wezterm.action.AdjustPaneSize({ "Right", 5 }),
			},
			{
				key = "k",
				action = wezterm.action.AdjustPaneSize({ "Up", 5 }),
			},
			{
				key = "j",
				action = wezterm.action.AdjustPaneSize({ "Down", 5 }),
			},
			-- Exit resize mode
			{
				key = "Escape",
				action = "PopKeyTable",
			},
			{
				key = "Enter",
				action = "PopKeyTable",
			},
		},
	},

	-- Glow effect (dimmer inactive panes)
	inactive_pane_hsb = { saturation = 0.8, brightness = 0.3 },
	-- window_background_opacity = 0.9,

	-- Configure word selection boundaries (exclude punctuation like xterm)
	selection_word_boundary = " \t\n{}[]()\"'`,;:@",
}
