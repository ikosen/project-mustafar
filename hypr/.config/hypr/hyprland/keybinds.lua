local mainMod = "SUPER"

-- Caps / Escape Swap
hl.config({
	input = {},
})

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("ghostty"))
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprshot -m region --raw | satty --filename -"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("google-chrome-stable --enable-blink-features=MiddleClickAutoscroll"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("rofi -modi 'drun,mustafar:~/.config/rofi/command-center.sh' -show drun"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd([[cliphist list | rofi -dmenu -display-columns 2 -p "CLIP" | cliphist decode | wl-copy]]))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("~/.config/rofi/powermenu.sh"))
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("waypaper"))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))

for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + ALT + W", hl.dsp.submap("wow_mode"))

-- WoW Submap Definition
hl.define_submap("wow_mode", function()
	-- Taste 7 (mouse:274) - Drücken und Loslassen
	hl.bind("mouse:274", hl.dsp.exec_cmd("ydotool key 8:1"), { submap = "wow_mode" })
	hl.bind("mouse:274", hl.dsp.exec_cmd("ydotool key 8:0 "), { submap = "wow_mode", release = true })

	hl.bind("SHIFT + mouse:274", hl.dsp.exec_cmd("ydotool key 8:1"), { submap = "wow_mode" })
	hl.bind("SHIFT + mouse:274", hl.dsp.exec_cmd("ydotool key 8:0"), { submap = "wow_mode", release = true })

	hl.bind("CTRL + mouse:274", hl.dsp.exec_cmd("ydotool key 8:1"), { submap = "wow_mode" })
	hl.bind("CTRL + mouse:274", hl.dsp.exec_cmd("ydotool key 8:0"), { submap = "wow_mode", release = true })

	hl.bind("ALT + mouse:274", hl.dsp.exec_cmd("ydotool key 8:1"), { submap = "wow_mode" })
	hl.bind("ALT + mouse:274", hl.dsp.exec_cmd("ydotool key 8:0"), { submap = "wow_mode", release = true })

	-- Taste 9 (mouse:275) - Drücken und Loslassen
	hl.bind("mouse:275", hl.dsp.exec_cmd("ydotool key 10:1"), { submap = "wow_mode" })
	hl.bind("mouse:275", hl.dsp.exec_cmd("ydotool key 10:0"), { submap = "wow_mode", release = true })

	hl.bind("SHIFT + mouse:275", hl.dsp.exec_cmd("ydotool key 10:1"), { submap = "wow_mode" })
	hl.bind("SHIFT + mouse:275", hl.dsp.exec_cmd("ydotool key 10:0"), { submap = "wow_mode", release = true })

	hl.bind("CTRL + mouse:275", hl.dsp.exec_cmd("ydotool key 10:1"), { submap = "wow_mode" })
	hl.bind("CTRL + mouse:275", hl.dsp.exec_cmd("ydotool key 10:0"), { submap = "wow_mode", release = true })

	hl.bind("ALT + mouse:275", hl.dsp.exec_cmd("ydotool key 10:1"), { submap = "wow_mode" })
	hl.bind("ALT + mouse:275", hl.dsp.exec_cmd("ydotool key 10:0"), { submap = "wow_mode", release = true })

	-- Taste 8 (mouse:276) - Drücken und Loslassen
	hl.bind("mouse:276", hl.dsp.exec_cmd("ydotool key 9:1"), { submap = "wow_mode" })
	hl.bind("mouse:276", hl.dsp.exec_cmd("ydotool key 9:0"), { submap = "wow_mode", release = true })

	hl.bind("SHIFT + mouse:276", hl.dsp.exec_cmd("ydotool key 9:1"), { submap = "wow_mode" })
	hl.bind("SHIFT + mouse:276", hl.dsp.exec_cmd("ydotool key 9:0"), { submap = "wow_mode", release = true })

	hl.bind("CTRL + mouse:276", hl.dsp.exec_cmd("ydotool key 9:1"), { submap = "wow_mode" })
	hl.bind("CTRL + mouse:276", hl.dsp.exec_cmd("ydotool key 9:0"), { submap = "wow_mode", release = true })

	hl.bind("ALT + mouse:276", hl.dsp.exec_cmd("ydotool key 9:1"), { submap = "wow_mode" })
	hl.bind("ALT + mouse:276", hl.dsp.exec_cmd("ydotool key 9:0"), { submap = "wow_mode", release = true })

	hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
	hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

	hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprshot -m region --raw | satty --filename -"))

	hl.bind(mainMod .. " + Q", hl.dsp.window.close())
	hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
	hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))

	for i = 1, 10 do
		local key = i % 10
		hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
		hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
	end

	-- Fallback zum manuellen Beenden der Submap
	hl.bind("SUPER + ALT + Escape", hl.dsp.submap("reset"))
end)
