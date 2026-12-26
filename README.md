# ASTRA

<p align="center">
  <strong>A lightweight, minimalist Hyprland rice.</strong><br>
  Clean whites · Soft greys · Custom Waybar · No unnecessary clutter
</p>

Astra is a calm, light-coloured desktop configuration for Hyprland. It uses a restrained white, silver and grey palette with a compact custom Waybar.

> **Status:** Early development. Configurations are starting points and may need adapting to your system.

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
| Window manager | Hyprland |
| Bar | Waybar |
| Terminal | Kitty |
| Notifications | Dunst |
| Launcher | Rofi (Wayland) |
| Lock screen | Hyprlock |

## Repository layout

```text
.
├── hypr/
│   ├── hyprland.conf
│   └── hyprlock.conf
├── waybar/
│   ├── config.jsonc
│   └── style.css
├── kitty/
│   └── kitty.conf
├── dunst/
│   └── dunstrc
├── rofi/
│   └── config.rasi
└── wallpapers/
    └── README.md
```

## Safety and installation

Astra does not include an automatic installer yet. Review each configuration and back up your existing files before copying anything into `~/.config`. The example Hyprland config is deliberately conservative and does not overwrite your existing setup.

Install the components you actually want using your distribution's package manager. Astra does not run imported scripts or install packages for you.

## Customisation

Edit the files in each component directory. Waybar's modules and appearance are defined separately in `waybar/config.jsonc` and `waybar/style.css`.

## License

MIT. See [LICENSE](LICENSE).
