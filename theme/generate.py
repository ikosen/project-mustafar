#!/usr/bin/env python3
"""Generate theme files from palette.toml."""

from pathlib import Path
import tomllib

THEME_DIR = Path(__file__).resolve().parent
PALETTE_FILE = THEME_DIR / "palette.toml"
OUT_DIR = THEME_DIR.parent / "mustafar" / ".config" / "mustafar"

def load_palette() -> dict:
    """Load and parse palette.toml."""
    with open(PALETTE_FILE, "rb") as file:
        return tomllib.load(file)

def flatten_colors(palette: dict) -> dict[str, str]:
    """Flatten all color groups into a single name -> hex dict."""
    colors = {}
    for group in palette["colors"].values():
        colors.update(group)
    return colors

def generate_css(colors: dict[str, str]) -> str:
    """Build GTK CSS color definitions for Waybar and SwayNC."""
    lines = ["/* Auto-generated from palette.toml — do not edit manually */", ""]
    for name, hex_code in colors.items():
        lines.append(f"@define-color {name} {hex_code};")
    return "\n".join(lines) + "\n"

def generate_rasi(colors: dict[str, str]) -> str:
    """Build .rasi color definitions for Rofi."""
    lines = [
    "/* Auto-generated from palette.toml — do not edit manually */",
    "",
    "* {",
]
    for name, hex_code in colors.items():
        rasi_name = name.replace("_", "-")
        lines.append(f"    {rasi_name}: {hex_code};")
    lines.append("}")
    return "\n".join(lines) + "\n"

def generate_lua(palette: dict, colors: dict[str, str]) -> str:
    """Build a Lua theme module for Hyprland."""
    lines = [
        "-- Auto-generated from palette.toml — do not edit manually",
        "local M = {}",
        "",
        "M.colors = {",
    ]
    for name, hex_code in colors.items():
        lines.append(f'    {name} = "{hex_code}",')

    lines.extend(["}", "", "M.hypr = {"])
    for name, hex_code in colors.items():
        # Hyprland expects rgb(RRGGBB) without the leading '#'
        lines.append(f'    {name} = "rgb({hex_code.lstrip("#")})",')

    lines.extend(["}", "", "M.fonts = {"])
    for name, font in palette["fonts"].items():
        lines.append(f'    {name} = "{font}",')

    lines.extend(["}", "", "M.geometry = {"])
    for name, value in palette["geometry"].items():
        lines.append(f"    {name} = {value},")

    lines.extend(["}", "", "return M"])
    return "\n".join(lines) + "\n"

def generate_ghostty(palette: dict, colors: dict[str, str]) -> str:
    """Build Ghostty color and font settings."""
    ansi = [
        colors["basalt"],       # 0: black
        colors["sith_crimson"], # 1: red
        colors["green"],        # 2: green
        colors["bright_ember"], # 3: yellow
        colors["holo_blue"],    # 4: blue
        colors["amethyst"],     # 5: magenta
        colors["holo_cyan"],    # 6: cyan
        colors["secondary"],    # 7: white
        colors["muted"],        # 8: bright black
        colors["lava_ember"],   # 9: bright red
        colors["green"],        # 10: bright green
        colors["bright_ember"], # 11: bright yellow
        colors["holo_cyan"],    # 12: bright blue
        colors["amethyst"],     # 13: bright magenta
        colors["holo_cyan"],    # 14: bright cyan
        colors["primary"],      # 15: bright white
    ]

    lines = [
        "# Auto-generated from palette.toml — do not edit manually",
        "",
        f"font-family = {palette['fonts']['mono']}",
        "",
        f"background = {colors['obsidian']}",
        f"foreground = {colors['primary']}",
        f"cursor-color = {colors['lava_ember']}",
        f"cursor-text = {colors['obsidian']}",
        f"selection-background = {colors['magma_dim']}",
        f"selection-foreground = {colors['primary']}",
        "",
    ]
    for index, hex_code in enumerate(ansi):
        lines.append(f"palette = {index}={hex_code}")
    return "\n".join(lines) + "\n"

def generate_starship(colors: dict[str, str]) -> str:
    """Combine the Starship template with generated Mustafar palette colors."""
    template = (THEME_DIR / "templates" / "starship.toml").read_text(encoding="utf-8")
    lines = [
        "# Auto-generated from palette.toml + templates/starship.toml — do not edit manually",
        "",
        template.rstrip(),
        "",
        "[palettes.mustafar]",
    ]
    for name, hex_code in colors.items():
        lines.append(f'{name} = "{hex_code}"')
    return "\n".join(lines) + "\n"

def render_template(template_name: str, colors: dict[str, str]) -> str:
    """Replace {{color_name}} and {{color_name_raw}} placeholders in a template."""
    content = (THEME_DIR / "templates" / template_name).read_text(encoding="utf-8")
    for name, hex_code in colors.items():
        content = content.replace(f"{{{{{name}}}}}", hex_code)
        content = content.replace(f"{{{{{name}_raw}}}}", hex_code.lstrip("#"))
    return content

if __name__ == "__main__":
    palette = load_palette()
    colors = flatten_colors(palette)

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    outputs = {
        "colors.css": generate_css(colors),
        "colors.rasi": generate_rasi(colors),
        "colors.lua": generate_lua(palette, colors),
        "ghostty.conf": generate_ghostty(palette, colors),
    }

    for filename, content in outputs.items():
        target = OUT_DIR / filename
        target.write_text(content, encoding="utf-8")
        print(f"Generated {target}")

    starship_target = THEME_DIR.parent / "starship" / ".config" / "starship.toml"
    starship_target.parent.mkdir(parents=True, exist_ok=True)
    starship_target.write_text(generate_starship(colors), encoding="utf-8")
    print(f"Generated {starship_target}")

    waybar_target = THEME_DIR.parent / "waybar" / ".config" / "waybar" / "config.jsonc"
    waybar_target.parent.mkdir(parents=True, exist_ok=True)
    waybar_target.write_text(render_template("waybar.jsonc", colors), encoding="utf-8")
    print(f"Generated {waybar_target}")

    hyprlock_target = THEME_DIR.parent / "hypr" / ".config" / "hypr" / "hyprlock.conf"
    hyprlock_target.parent.mkdir(parents=True, exist_ok=True)
    hyprlock_target.write_text(render_template("hyprlock.conf", colors), encoding="utf-8")
    print(f"Generated {hyprlock_target}")

    sddm_target = THEME_DIR.parent / "sddm" / "mustafar" / "theme.conf"
    sddm_target.parent.mkdir(parents=True, exist_ok=True)
    sddm_target.write_text(render_template("sddm.conf", colors), encoding="utf-8")
    print(f"Generated {sddm_target}")

    satty_target = THEME_DIR.parent / "satty" / ".config" / "satty" / "config.toml"
    satty_target.parent.mkdir(parents=True, exist_ok=True)
    satty_target.write_text(render_template("satty.toml", colors), encoding="utf-8")
    print(f"Generated {satty_target}")

    hyprhalt_target = THEME_DIR.parent / "hyprhalt" / ".config" / "hyprhalt" / "config.toml"
    hyprhalt_target.parent.mkdir(parents=True, exist_ok=True)
    hyprhalt_target.write_text(render_template("hyprhalt.toml", colors), encoding="utf-8")
    print(f"Generated {hyprhalt_target}")