--------------------------------------------------------------------------------
-- Window Rules and Behavioral Policies
-- Sets floating properties and behavioral policies for applications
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

-- Floating Windows
hl.window_rule({
    name  = "float-jome",
    match = { class = "^(jome)$" },
    float = true,
})

hl.window_rule({
    name  = "float-ark",
    match = { class = "^(org\\.kde\\.ark)$" },
    float = true,
})

hl.window_rule({
    name  = "float-nwglook",
    match = { class = "^(nwg-look)$" },
    float = true,
})

hl.window_rule({
    name  = "float-qt5ct",
    match = { class = "^(qt5ct)$" },
    float = true,
})

hl.window_rule({
    name  = "float-qt6ct",
    match = { class = "^(qt6ct)$" },
    float = true,
})

hl.window_rule({
    name  = "float-kvantummanager",
    match = { class = "^(kvantummanager)$" },
    float = true,
})

hl.window_rule({
    name  = "float-pavucontrol",
    match = { class = "^(pavucontrol)$" },
    float = true,
})

hl.window_rule({
    name  = "float-blueman",
    match = { class = "^(blueman-manager)$" },
    float = true,
})

hl.window_rule({
    name  = "float-nmapplet",
    match = { class = "^(nm-applet)$" },
    float = true,
})

hl.window_rule({
    name  = "float-nmconnection",
    match = { class = "^(nm-connection-editor)$" },
    float = true,
})

hl.window_rule({
    name         = "float-portal-gtk",
    match        = { class = "^(xdg-desktop-portal-gtk)$" },
    float        = true,
    center       = true,
    stay_focused = true,
})

hl.window_rule({
    name  = "float-polkit-kde",
    match = { class = "^(org\\.kde\\.polkit-kde-authentication-agent-1)$" },
    float = true,
})
