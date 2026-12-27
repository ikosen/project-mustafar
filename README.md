# Project Mustafar

A minimalist, architectural **Arch Linux + Hyprland** rice inspired by *Mustafar* and *Fortress Vader* — built around a warm obsidian palette, sharp `2px` corners, restrained Sith Crimson & Lava Ember accents, and subtle *Aurebesh* Easter eggs. Tuned for **4K @ 160Hz** and managed with **GNU Stow**.

---

## Screenshots

### Desktop (Waybar, Ghostty, Starship & Fastfetch)
![Desktop](screenshots/desktop.png)

### Control Center & Calendar (SwayNC)
![Control Center & Calendar](screenshots/swaync.png)

### Launcher (Rofi)
![Launcher](screenshots/rofi.png)

---

## Design System

| Role | Name | Hex |
| :--- | :--- | :--- |
| Surface | Void / Obsidian / Basalt / Slate / Ash Border | `#0B0B0D` · `#111114` · `#18181D` · `#222229` · `#2E2E38` |
| Text | Primary / Secondary / Muted | `#E6E2DC` · `#9A9590` · `#5F5B57` |
| Accents | Sith Crimson / Lava Ember / Bright Ember / Magma Dim | `#DC2626` · `#EA580C` · `#F59E0B` · `#4A1515` |
| Semantic | Green / Holo-Cyan / Holo-Blue / Amethyst | `#6B9E78` · `#5E9BB8` · `#4F7CAC` · `#A675A1` |

- **Typography:** `Inter` (UI) · `JetBrainsMono Nerd Font` (terminal & code) · `Aurebesh` (sparingly on Lockscreen, SDDM & Fastfetch)
- **Geometry:** `2px` corner radius · `2px` active window gradient border (`sith_crimson` → `lava_ember`) · `1px` UI panel borders

---

## Stack

| Component | Tool | Highlights |
| :--- | :--- | :--- |
| Compositor | `hyprland` | Modular native Lua config (`monitors`, `env`, `execs`, `general`, `animations`, `theme`, `rules`, `keybinds`) |
| Bar | `waybar` | Imperial HUD top bar with diagonal slanted Magma Dim / Sith Crimson end caps (Galactic Empire emblem with Rofi toggle left; unified Clock + SwayNC bell right), monitor icon, `//` divider, 3 persistent workspaces, reboot-safe AMD `k10temp` Core Temp |
| Terminal | `ghostty` | Obsidian glass look + custom GLSL lightsaber cursor trail shader |
| Shell & Prompt | `fish` + `starship` | Minimal `config.fish` + Imperial HUD Starship prompt (full path, magma fill bar) |
| System Info | `fastfetch` | Transparent Fortress Vader PNG emblem (optional Aurebesh variant) via Kitty Graphics Protocol |
| Launcher & Menus | `rofi` + `hyprhalt` | Unified Mustafar styling for app launcher, `cliphist` clipboard history, power menu & process killer; `hyprhalt` graceful shutdown overlay themed in Mustafar colors (`2px` corners) |
| Notifications | `swaync` | Urgency-coded left accent stripes (`low`/`normal`/`critical`), native Mustafar calendar widget, Do-Not-Disturb toggle, debounced 1h auto-clear (`auto-clear.sh`), transparent Imperial Emblem + Aurebesh empty state |
| Screenshots | `satty` | Annotation tool (`hyprshot` + `satty`) with Mustafar color palette, `Inter` font, and instant copy-and-exit workflow |
| Lockscreen & Login | `hyprlock` + `sddm` | Matching 1:1 Fortress Vader design with `Aurebesh` subtitle |
| File Manager & GTK | `nautilus` + GTK3/4 | `adw-gtk3-dark` + Libadwaita Mustafar CSS, `Papirus-Dark` (black folders), `Bibata-Modern-Classic` |
| Editor | `nvim` (LazyVim) | Local `mustafar.lua` colorscheme reading directly from `~/.config/mustafar/colors.lua` |
| Wallpaper | `awww` + `waypaper` | Curated 16:9 Mustafar wallpapers in `wallpapers/` |

---

## Single Source of Truth (`theme/`)

All colors, fonts, and geometry live in one file: **`theme/palette.toml`**.

Running `./theme/generate.py` (uses Python 3 stdlib only — `tomllib` & `pathlib`, zero extra dependencies) regenerates:

- `mustafar/.config/mustafar/colors.css` *(Waybar, SwayNC, GTK3/4)*
- `mustafar/.config/mustafar/colors.rasi` *(Rofi — underscores automatically converted to hyphens)*
- `mustafar/.config/mustafar/colors.lua` *(Hyprland & Neovim)*
- `mustafar/.config/mustafar/ghostty.conf` *(Ghostty font + 16 ANSI colors)*
- `starship/.config/starship.toml` *(from `theme/templates/starship.toml`)*
- `waybar/.config/waybar/config.jsonc` *(from `theme/templates/waybar.jsonc`)*
- `hypr/.config/hypr/hyprlock.conf` *(from `theme/templates/hyprlock.conf`)*
- `sddm/mustafar/theme.conf` *(from `theme/templates/sddm.conf`)*
- `satty/.config/satty/config.toml` *(from `theme/templates/satty.toml`)*
- `hyprhalt/.config/hyprhalt/config.toml` *(from `theme/templates/hyprhalt.toml`)*

> Edit `theme/palette.toml`, run `./theme/generate.py`, and the entire desktop updates together.

---

## Installation (Arch Linux)

### 1. Install Packages

```bash
# Official repositories
sudo pacman -S stow hyprland hyprlock hypridle waybar rofi swaync \
    ghostty fish starship fastfetch nautilus satty hyprshot adw-gtk-theme \
    papirus-icon-theme inter-font ttf-jetbrains-mono-nerd \
    xdg-desktop-portal-gtk cliphist wl-clipboard

# AUR (using yay)
yay -S bibata-cursor-theme-bin otf-aurebesh papirus-folders-git waypaper awww hyprhalt
```

### 2. Generate Theme Files

```bash
git clone <your-repo-url> ~/rice
cd ~/rice
./theme/generate.py
```

### 3. Symlink Packages with GNU Stow

```bash
cd ~/rice
stow -t ~ mustafar hypr waybar rofi swaync ghostty starship fastfetch fish gtk satty hyprhalt
```

For **LazyVim** (keeping your existing LazyVim config and adding the Mustafar colorscheme alongside it):

```bash
stow --no-folding -t ~ nvim
```

> **Note:** Check `hypr/.config/hypr/hyprland/monitors.lua` (output/mode/scale), `theme/templates/waybar.jsonc` (`hwmon-path-abs` CPU sensor path), and `hypr/.config/hypr/hyprland/execs.lua` for your own hardware. `waybar/scripts/` (`steam_controller.sh`, `discord.sh`) are personal scripts — remove or adjust if not needed.

### 4. GTK4 / Nautilus & Folder Icons

```bash
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'
gsettings set org.gnome.desktop.interface font-name 'Inter 11'

papirus-folders -C black --theme Papirus-Dark
xdg-mime default org.gnome.Nautilus.desktop inode/directory
```

### 5. SDDM Login Theme

SDDM runs before user login and cannot read symlinked files from a private home directory, so copy the theme system-wide:

```bash
sudo rm -rf /usr/share/sddm/themes/mustafar
sudo cp -r ~/rice/sddm/mustafar /usr/share/sddm/themes/mustafar
```

Then set `Current=mustafar` under `[Theme]` in `/etc/sddm.conf.d/theme.conf` (or `/etc/sddm.conf`).

### 6. Locale (Monday Week Start in Waybar Calendar)

Uncomment `en_GB.UTF-8 UTF-8` in `/etc/locale.gen` and run:

```bash
sudo locale-gen
```

---

## Credits

- **Co-design & assistance:** Built step-by-step with assistance from Antigravity (Google DeepMind)
- **Ghostty `us-intl` dead keys tip:** `GTK_IM_MODULE=simple` (already set in `hyprland/env.lua`)
- **Theme generator:** pure Python 3 standard library (`tomllib`, `pathlib`)
