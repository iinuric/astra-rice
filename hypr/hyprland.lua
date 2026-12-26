-- ASTRA — Hyprland 0.57+ Lua configuration starter
-- Merge this into your existing ~/.config/hypr/hyprland.lua.
-- Do not replace a working full configuration with this theme layer.

-- Fixed 1.0 scaling, tested on the 1920x1080 eDP-1 display.
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 1,
        col = {
            active_border = "rgba(bfc5ccff)",
            inactive_border = "rgba(e5e7ebff)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 8,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        shadow = { enabled = false },
        blur = { enabled = false },
    },
    animations = { enabled = true },
})

hl.bind("SUPER + RETURN", function()
    hl.exec_cmd("kitty")
end)

hl.bind("SUPER + D", function()
    hl.exec_cmd("rofi -show drun")
end)

hl.bind("SUPER + Q", function()
    hl.exec_cmd("hyprctl dispatch killactive")
end)

hl.bind("SUPER + F", function()
    hl.exec_cmd("hyprctl dispatch fullscreen")
end)

-- Start Waybar only if your existing config does not already start it.
-- Uncomment the following line if needed:
-- hl.exec_cmd("waybar")
