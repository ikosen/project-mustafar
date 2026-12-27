-- Mustafar theme overrides for Hyprland (loaded after general.lua)
local theme = dofile(os.getenv("HOME") .. "/.config/mustafar/colors.lua")

hl.config({
	general = {
		-- Slightly more breathing room on 4K so borders stand out
		gaps_in = 4,
		gaps_out = 6,
		border_size = theme.geometry.border_window,

		col = {
			-- 45-degree Mustafar lava gradient on the active window
			active_border = {
				colors = { theme.hypr.sith_crimson, theme.hypr.lava_ember },
				angle = 45,
			},
			inactive_border = theme.hypr.ash_border,
		},
	},

	decoration = {
		rounding = theme.geometry.radius,
		rounding_power = 2.0,

		active_opacity = 1.0,
		inactive_opacity = 0.94,

		blur = {
			enabled = true,
			size = 6,
			passes = 3,
			vibrancy = 0.15,
		},

		-- Set enabled = false if you prefer a completely flat look
		shadow = {
			enabled = true,
			range = 18,
			render_power = 3,
			offset = { 0, 2 },
			color = "rgba(0B0B0D99)",
		},
	},

	misc = {
		background_color = theme.hypr.void,
	},
})