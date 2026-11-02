--------------------------------------------------------------------------------
-- Autostart Processes and Background Daemons
-- Listens to the compositor startup event and launches background daemons
-- Reference: https://wiki.hypr.land/configuring/core/autostart/
--------------------------------------------------------------------------------

local home = os.getenv("HOME") or ""
local wallpaper = home .. "/.config/assets/backgrounds/cat_leaves.png"

hl.on("hyprland.start", function()
    -- Sync systemd and D-Bus session environment for desktop portals and Wayland apps
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP DISPLAY HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP DISPLAY HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd("systemctl --user restart xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-hyprland")

    -- Polkit authentication agent (ensure QT_STYLE_OVERRIDE is unset for KDE agent)
    hl.exec_cmd("env --unset=QT_STYLE_OVERRIDE /usr/lib/polkit-kde-authentication-agent-1")

    -- Notification daemon and top status bar
    hl.exec_cmd("dunst")
    hl.exec_cmd("waybar")

    -- Wayland wallpaper daemon and wallpaper initialization (awww)
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("bash -c 'for i in {1..20}; do awww query >/dev/null 2>&1 && break || sleep 0.1; done; awww img \"" .. wallpaper .. "\" --transition-fps 255 --transition-type outer --transition-duration 0.8'")

    -- Clipboard history watchers (text and image support)
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Idle management daemon
    hl.exec_cmd("hypridle")
end)
