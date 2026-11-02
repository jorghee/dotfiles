--------------------------------------------------------------------------------
-- Window Decoration and Visual Effects
-- Rounding, transparency, and background blur passes
-- Reference: https://wiki.hypr.land/configuring/core/config-options/#decoration
--------------------------------------------------------------------------------

hl.config({
    decoration = {
        rounding         = 10,
        rounding_power   = 2,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        blur = {
            enabled        = true,
            size           = 3,
            passes         = 3,
            vibrancy       = 0.1696,
            ignore_opacity = true,
        },
    },
})
