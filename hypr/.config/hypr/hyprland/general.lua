-- Functional Hyprland settings (visual styling lives in theme.lua)
hl.config({
	general = {
		gaps_workspaces = 50,
		resize_on_border = true,
		no_focus_fallback = true,
		allow_tearing = false,
		layout = "master",
		snap = {
			enabled = false,
			window_gap = 4,
			monitor_gap = 5,
			respect_gaps = true,
		},
	},
	animations = {
		enabled = true,
	},
	dwindle = {
		preserve_split = true,
		smart_split = false,
		smart_resizing = false,
	},
	input = {
		kb_layout = "us",
		kb_variant = "intl",
		follow_mouse = 1,
		float_switch_override_focus = 0,
		force_no_accel = true,
		sensitivity = 0.0,
		accel_profile = "flat",
	},
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		vrr = 3,
		mouse_move_enables_dpms = true,
		key_press_enables_dpms = true,
		animate_manual_resizes = false,
		animate_mouse_windowdragging = false,
		enable_swallow = false,
		swallow_regex = "(ghostty|foot|kitty|Alacritty)",
		on_focus_under_fullscreen = 2,
		allow_session_lock_restore = true,
		session_lock_xray = true,
		initial_workspace_tracking = false,
		focus_on_activate = true,
	},
	binds = {
		scroll_event_delay = 0,
		hide_special_on_workspace_change = true,
	},
	cursor = {
		no_warps = true,
	},
	xwayland = {
		force_zero_scaling = true,
	},
})