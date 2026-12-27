-- Project Mustafar — Crisp, architectural animations (no bouncy overshoot)

hl.curve("mustafarOut", {
	type = "bezier",
	points = { { 0.16, 1.0 }, { 0.30, 1.0 } },
})
hl.curve("mustafarIn", {
	type = "bezier",
	points = { { 0.40, 0.0 }, { 0.20, 1.0 } },
})

-- Windows
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 3,   bezier = "mustafarOut", style = "popin 88%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 2,   bezier = "mustafarIn",  style = "popin 92%" })
hl.animation({ leaf = "windowsMove",   enabled = true, speed = 3,   bezier = "mustafarOut", style = "slide" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 3,   bezier = "mustafarOut" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 2,   bezier = "mustafarIn" })

-- Smooth Crimson -> Lava border focus transition
hl.animation({ leaf = "border",        enabled = true, speed = 6,   bezier = "mustafarOut" })

-- Layers (Rofi, SwayNC)
hl.animation({ leaf = "layersIn",      enabled = true, speed = 2.5, bezier = "mustafarOut", style = "popin 94%" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 2.0, bezier = "mustafarIn",  style = "popin 94%" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 2.0, bezier = "mustafarOut" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2.0, bezier = "mustafarIn" })

-- Workspaces
hl.animation({ leaf = "workspaces",    enabled = true, speed = 4,   bezier = "mustafarOut", style = "slide" })