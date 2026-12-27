# ASTRA

## Hyprland compatibility

This rice targets **Hyprland 0.57.2** and uses its Lua configuration API. Use `hypr/hyprland.lua` as the Hyprland configuration source; the legacy `hyprland.conf` format is retained only as a reference for older releases.

<p align="center">
  <strong>A lightweight, minimalist Hyprland rice.</strong><br>
  Clean whites · Soft greys · Custom Waybar · No unnecessary clutter
</p>

Astra is a calm, light-coloured desktop configuration for Hyprland. It uses a restrained white, silver and grey palette with a compact custom Waybar.

> **Status:** Configurations are provided as starter files. Review them and adapt application names and bindings before use.

## Design

- Pure light palette: white, off-white, silver and cool grey.
- Compact Waybar with an original animated diamond emblem.
- Minimal Kitty terminal styling.
- Simple Dunst notifications.
- Rofi launcher theme, with an additional Fuzzel configuration.
- Hyprlock styling to match the desktop.
- Cava terminal audio visualizer.
- GTK 3/4 light preferences and Fish shell colors.
- Lightweight components; no Quickshell dependency.

## Components

| Component | Configuration |
| --- | --- |
| Window manager | Hyprland Lua theme fragment (0.57+) |
| Bar | Waybar with CPU-aware animated emblem |
| Terminal | Kitty |
| Notifications | Dunst |
| Launchers | Rofi and Fuzzel (separate alternatives) |
| Lock screen | Hyprlock |
| Audio visualizer | Cava |
| GTK appearance | GTK 3 and GTK 4 settings |
| Shell | Fish colors and PATH setup |

## Repository layout

```text
.
├── cava/config
├── fish/config.fish
├── fuzzel/fuzzel.ini
├── gtk-3.0/settings.ini
├── gtk-4.0/settings.ini
├── hypr/
│   ├── hyprland.lua
│   ├── keybindings.lua
│   ├── hyprland.conf   # legacy syntax for older Hyprland releases
│   └── hyprlock.conf
├── waybar/
│   ├── config.jsonc
│   ├── style.css
│   └── scripts/astra-diamond.sh
├── kitty/kitty.conf
├── dunst/dunstrc
├── rofi/config.rasi
└── wallpapers/README.md
```

## Keybindings

| Shortcut | Action |
|---|---|
| Super + Enter | Kitty terminal |
| Super + D | Fuzzel application launcher |

| Super + E | Dolphin file manager |
| Super + B | Brave browser (Flatpak) |
| Super + Q | Close focused window |
| Super + F | Toggle fullscreen |
| Super + V | Toggle floating |
| Super + P | Toggle pseudo-tile |
| Super + J | Toggle split |
| Super + Arrow keys | Move focus |
| Super + 1–0 | Switch workspaces 1–10 |
| Super + Shift + 1–0 | Move window to workspaces 1–10 |
| Super + S / Shift + S | Toggle / move window to special workspace |
| Super + L | Lock screen |
| Super + M | Exit Hyprland |

Laptop volume, microphone mute, brightness, media, and mouse-drag/resize bindings are also included. Optional actions require their corresponding utilities.

## Installation and safety

Astra does not include an automatic installer. Back up your current files before copying anything. Copy `hypr/keybindings.lua` to `~/.config/hypr/keybindings.lua`, then merge the theme settings from `hypr/hyprland.lua` into your existing `~/.config/hypr/hyprland.lua`. The Lua file loads the separate module with `require("keybindings")`. Remove or disable older duplicate binds in your main config. The theme file is not a complete replacement configuration.

Hyprland 0.57+ uses Lua configuration; it no longer loads the old `hyprland.conf` file. The included `hyprland.conf` is retained only as a reference for older releases.

Install the components:

```bash
sudo pacman -S cava gtk3 gtk4 fish fuzzel
```

Copy the component configurations:

```bash
mkdir -p ~/.config/{cava,fish,fuzzel,gtk-3.0,gtk-4.0}
cp cava/config ~/.config/cava/config
cp fish/config.fish ~/.config/fish/config.fish
cp fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini
cp gtk-3.0/settings.ini ~/.config/gtk-3.0/settings.ini
cp gtk-4.0/settings.ini ~/.config/gtk-4.0/settings.ini
```

The Fish file is a theme-oriented config; merge it with personal functions and settings instead of overwriting an existing personal config blindly. Cava uses PulseAudio-compatible input and ncurses terminal output. Rofi and Fuzzel are provided as separate launcher choices; the existing Rofi setup is not removed.

Copy the **contents** of the `waybar/` directory to `~/.config/waybar/`, keeping the `scripts/` subdirectory in place. This is required for the animated emblem. Copy Kitty to `~/.config/kitty/kitty.conf`, Dunst to `~/.config/dunst/dunstrc`, Rofi to `~/.config/rofi/config.rasi`, and Hyprlock to `~/.config/hypr/hyprlock.conf` as needed.

## Animated Waybar emblem

The `custom/sigil` module runs `waybar/scripts/astra-diamond.sh`. It cycles through original diamond glyphs and changes its pace based on CPU activity. The animation uses Bash and standard Linux process statistics; no special font or external animation service is required.

## Customisation

Edit the files in each component directory. Waybar's modules and appearance are defined separately in `waybar/config.jsonc` and `waybar/style.css`. The launcher and audio click actions expect Rofi and `pavucontrol` respectively. GTK settings affect GTK applications that respect them; libadwaita applications may use separate appearance controls.

## License

MIT. See [LICENSE](LICENSE).
