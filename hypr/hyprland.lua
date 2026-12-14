-- Hyprland 0.57.2 Modular Configuration
-- Docs: https://wiki.hypr.land/configuring/
local theme = require("theme")
-- Monitors
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme " .. theme.cursor)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size " .. theme.cursor_size)
    hl.exec_cmd("hyprctl setcursor " .. theme.cursor .. " " .. theme.cursor_size)
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("swaybg -i $HOME/Pictures/Wallpapers/knight-building.png -m fill")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

-- Environment Variables
hl.env("XCURSOR_THEME", theme.cursor)
hl.env("XCURSOR_SIZE", theme.cursor_size)
hl.env("HYPRCURSOR_THEME", theme.cursor)
hl.env("HYPRCURSOR_SIZE", theme.cursor_size)
hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("QT_QPA_PLATFORMTHEME", "kde")

-- Load Modules
require("modules.appearance")
require("modules.input")
require("modules.keybinds")
require("modules.screenshots")
require("modules.rules")
