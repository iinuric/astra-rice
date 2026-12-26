# ASTRA

<p align="center">
  <strong>A lightweight, minimalist Hyprland rice.</strong><br>
  Clean whites · Soft greys · Custom Waybar · No unnecessary clutter
</p>

Astra is a calm, light-coloured desktop configuration for Hyprland. It uses a restrained white, silver and grey palette with a compact custom Waybar.

> **Status:** Configurations are provided as starter files. Review them and adapt application names and bindings before use.

## Design

- Pure light palette: white, off-white, silver and cool grey.
- Compact Waybar with workspace, clock and system indicators.
- Minimal Kitty terminal styling.
- Simple Dunst notifications.
- Rofi launcher theme.
- Hyprlock styling to match the desktop.
- Lightweight components; no Quickshell dependency.

## Components

| Component | Configuration |
| --- | --- |
| Window manager | Hyprland Lua theme fragment (0.57+) |
| Bar | Waybar |
| Terminal | Kitty |
| Notifications | Dunst |
| Launcher | Rofi (Wayland) |
| Lock screen | Hyprlock |

## Repository layout

```text
.
├── hypr/
│   ├── hyprland.lua
│   ├── hyprland.conf   # legacy syntax for older Hyprland releases
│   └── hyprlock.conf
├── waybar/
│   ├── config.jsonc
│   └── style.css
├── kitty/kitty.conf
├── dunst/dunstrc
├── rofi/config.rasi
└── wallpapers/README.md
```

## Installation and safety

Astra does not include an automatic installer. Back up your current files before copying anything. The Hyprland Lua file is a **theme fragment**, not a complete replacement configuration: merge its `hl.config()` and keybind sections into your existing `~/.config/hypr/hyprland.lua`.

Hyprland 0.57+ uses Lua configuration; it no longer loads the old `hyprland.conf` file. The included `hyprland.conf` is retained only as a reference for older installations and is not the configuration to use on current releases.

Copy the Waybar files to `~/.config/waybar/`, Kitty to `~/.config/kitty/kitty.conf`, Dunst to `~/.config/dunst/dunstrc`, Rofi to `~/.config/rofi/config.rasi`, and Hyprlock to `~/.config/hypr/hyprlock.conf` as needed. Do not install packages automatically; install only the components you use.

## Customisation

Edit the files in each component directory. Waybar's modules and appearance are defined separately in `waybar/config.jsonc` and `waybar/style.css`. The launcher and audio click actions expect Rofi and `pavucontrol` respectively.

## License

MIT. See [LICENSE](LICENSE).
