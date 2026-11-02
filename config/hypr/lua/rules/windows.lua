--------------------------------------------------------------------------------
-- Window Rules and Behavioral Policies
-- Sets opacity, floating properties, and matches for applications
-- Reference: https://wiki.hypr.land/configuring/core/rules/
--------------------------------------------------------------------------------

-- Standard Wayland & XWayland fixes
hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

--------------------------------------------------------------------------------
-- Floating Windows
--------------------------------------------------------------------------------
hl.window_rule({
    name  = "float-jome",
    match = { class = "^(jome)$" },
    float = true,
})

hl.window_rule({
    name    = "float-ark",
    match   = { class = "^(org\\.kde\\.ark)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-nwglook",
    match   = { class = "^(nwg-look)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-qt5ct",
    match   = { class = "^(qt5ct)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-qt6ct",
    match   = { class = "^(qt6ct)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-kvantummanager",
    match   = { class = "^(kvantummanager)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-pavucontrol",
    match   = { class = "^(pavucontrol)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-blueman",
    match   = { class = "^(blueman-manager)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-nmapplet",
    match   = { class = "^(nm-applet)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-nmconnection",
    match   = { class = "^(nm-connection-editor)$" },
    float   = true,
    opacity = 0.80,
})

hl.window_rule({
    name    = "float-polkit-kde",
    match   = { class = "^(org\\.kde\\.polkit-kde-authentication-agent-1)$" },
    float   = true,
    opacity = 0.80,
})

--------------------------------------------------------------------------------
-- Application Opacity Policies
--------------------------------------------------------------------------------
hl.window_rule({
    name    = "opacity-thorium",
    match   = { class = "^(Thorium-browser)$" },
    opacity = 0.90,
})

hl.window_rule({
    name    = "opacity-code",
    match   = { class = "^(Code)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-arduino",
    match   = { class = "^(Arduino IDE)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-warp",
    match   = { class = "^(dev\\.warp\\.Warp)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-obsidian",
    match   = { class = "^(obsidian)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-codeurl",
    match   = { class = "^(code-url-handler)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-codeinsiders",
    match   = { class = "^(code-insiders-url-handler)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-kitty",
    match   = { class = "^(kitty)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-nautilus",
    match   = { class = "^(org\\.gnome\\.Nautilus)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-spotify",
    match   = { class = "^(Spotify)$" },
    opacity = 0.70,
})

hl.window_rule({
    name    = "opacity-spotify-free",
    match   = { initial_title = "^(Spotify Free)$" },
    opacity = 0.70,
})

hl.window_rule({
    name    = "opacity-polkit-gnome",
    match   = { class = "^(polkit-gnome-authentication-agent-1)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-portal-gtk",
    match   = { class = "^(org\\.freedesktop\\.impl\\.portal\\.desktop\\.gtk)$" },
    opacity = 0.80,
})

hl.window_rule({
    name    = "opacity-portal-hyprland",
    match   = { class = "^(org\\.freedesktop\\.impl\\.portal\\.desktop\\.hyprland)$" },
    opacity = 0.80,
})
