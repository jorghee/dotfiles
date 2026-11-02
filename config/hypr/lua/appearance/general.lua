--------------------------------------------------------------------------------
-- General Compositor Options, Input, Gestures, and Device Overrides
-- Reference: https://wiki.hypr.land/configuring/core/config-options/
--------------------------------------------------------------------------------

hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 5,
        border_size      = 0,
        col = {
            active_border   = "rgb(8aadf4)",
            inactive_border = "rgb(24273A)",
        },
        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        vrr                      = 0,
    },

    input = {
        kb_layout    = "us",
        kb_variant   = "intl",
        kb_model     = "",
        kb_options   = "",
        kb_rules     = "",
        follow_mouse = 1,
        sensitivity  = 0.0,
        touchpad = {
            natural_scroll = true,
        },
    },
})

-- Workspace switching touch gesture
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- Custom device configuration for specific mouse
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})
