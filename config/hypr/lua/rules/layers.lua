--------------------------------------------------------------------------------
-- Layer Surface Rules
-- Manages blur, transparency, and animations for shells and overlays
-- Reference: https://wiki.hypr.land/configuring/core/rules/
--------------------------------------------------------------------------------

hl.layer_rule({
    name         = "layer-tofi",
    match        = { namespace = "tofi" },
    ignore_alpha = 0,
})

hl.layer_rule({
    name         = "layer-dunst",
    match        = { namespace = "dunst" },
    blur         = true,
    ignore_alpha = 0,
})

hl.layer_rule({
    name    = "layer-selection",
    match   = { namespace = "selection" },
    no_anim = true,
})

hl.layer_rule({
    name    = "layer-hyprpicker",
    match   = { namespace = "hyprpicker" },
    no_anim = true,
})
