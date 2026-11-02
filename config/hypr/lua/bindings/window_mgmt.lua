--------------------------------------------------------------------------------
-- Window State Management, Layout Manipulation, and Focus Navigation
-- Reference: https://wiki.hypr.land/configuring/core/binds/
--------------------------------------------------------------------------------

local mainMod = "SUPER"

--------------------------------------------------------------------------------
-- Window Actions
--------------------------------------------------------------------------------
-- Close active window
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Toggle floating state
hl.bind(mainMod .. " + CTRL + SPACE", hl.dsp.window.float({ action = "toggle" }))

-- Fullscreen (0: exclusive full screen, 1: maximize keep gaps/bars)
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized",  action = "toggle" }))

-- Center floating window (assigned to SUPER+SHIFT+C to resolve collision with SUPER+C code editor)
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.center())

-- Pin floating window across workspaces
hl.bind(mainMod .. " + P",         hl.dsp.window.pin())
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin())

-- Minimize window to special workspace and toggle visibility
hl.bind(mainMod .. " + N",        hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.workspace.toggle_special("minimized"))

-- Window switcher (Alt+Tab cycle next and bring to top)
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

--------------------------------------------------------------------------------
-- Focus Movement
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + H",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L",     hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",     hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",     hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

--------------------------------------------------------------------------------
-- Move Window in Layout
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + SHIFT + H",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L",     hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K",     hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J",     hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

--------------------------------------------------------------------------------
-- Resize Active Window (Continuous / Repeating)
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + CTRL + H",     hl.dsp.window.resize({ x = -30, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + L",     hl.dsp.window.resize({ x = 30,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + K",     hl.dsp.window.resize({ x = 0,   y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + J",     hl.dsp.window.resize({ x = 0,   y = 30,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + Left",  hl.dsp.window.resize({ x = -30, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + Right", hl.dsp.window.resize({ x = 30,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + Up",    hl.dsp.window.resize({ x = 0,   y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + Down",  hl.dsp.window.resize({ x = 0,   y = 30,  relative = true }), { repeating = true })

--------------------------------------------------------------------------------
-- Relative Motion / Precise Pixel Shifting
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + SHIFT + CTRL + H", hl.dsp.window.move({ x = -20, y = 0,   relative = true }))
hl.bind(mainMod .. " + SHIFT + CTRL + L", hl.dsp.window.move({ x = 20,  y = 0,   relative = true }))
hl.bind(mainMod .. " + SHIFT + CTRL + K", hl.dsp.window.move({ x = 0,   y = -20, relative = true }))
hl.bind(mainMod .. " + SHIFT + CTRL + J", hl.dsp.window.move({ x = 0,   y = 20,  relative = true }))

--------------------------------------------------------------------------------
-- Mouse and Key Drag / Resize
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + Z",         hl.dsp.window.drag())
hl.bind(mainMod .. " + X",         hl.dsp.window.resize())
