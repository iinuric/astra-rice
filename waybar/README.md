# Astra Waybar

Astra uses a compact floating bar with three visual zones:

- **Left:** launcher and Hyprland workspaces.
- **Center:** date and time.
- **Right:** CPU, memory, volume, network, battery and tray.

## Requirements

- Waybar built with Hyprland workspace support.
- Rofi (Wayland) for the launcher click action.
- pavucontrol for the volume click action.
- Inter or Noto Sans font.

CPU, memory and battery modules are optional. Remove them from `modules-right` if your system does not expose the corresponding hardware data. Change launcher and volume click actions to match your installed applications.

Copy these files to `~/.config/waybar/` after backing up your current configuration.
