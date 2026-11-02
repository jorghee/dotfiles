--------------------------------------------------------------------------------
-- Workspace Navigation, Management, and Special Workspaces
-- Reference: https://wiki.hypr.land/configuring/core/binds/
--------------------------------------------------------------------------------

local mainMod = "SUPER"

--------------------------------------------------------------------------------
-- Workspaces 1 to 10
--------------------------------------------------------------------------------
for i = 1, 10 do
    local key = i % 10 -- Maps 10 to physical key 0

    -- Switch to workspace [1-9, 0]
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

    -- Move active window to workspace [1-9, 0]
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

--------------------------------------------------------------------------------
-- Special Workspace (Magic Scratchpad)
--------------------------------------------------------------------------------
-- Move window to special magic workspace
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Toggle special magic workspace visibility
hl.bind(mainMod .. " + ALT + S",   hl.dsp.workspace.toggle_special("magic"))

--------------------------------------------------------------------------------
-- Sequential Navigation
--------------------------------------------------------------------------------
-- Navigate sequentially through existing workspaces using keyboard
hl.bind(mainMod .. " + ALT + Left",  hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + ALT + Right", hl.dsp.focus({ workspace = "e+1" }))

-- Navigate sequentially using mouse wheel on root/panel
hl.bind(mainMod .. " + mouse_down",  hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",    hl.dsp.focus({ workspace = "e-1" }))
