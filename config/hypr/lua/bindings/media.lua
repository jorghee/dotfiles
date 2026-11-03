--------------------------------------------------------------------------------
-- Hardware Media Keys, Audio, Brightness, and OBS Controls
-- Reference: https://wiki.hypr.land/configuring/core/binds/
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
-- Audio Control (pamixer & playerctl)

-- Volume controls (locked for lockscreen access, repeating for holding down keys)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"),              { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"),              { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("pamixer --default-source -m"), { locked = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("pamixer -t"),                { locked = true })

--------------------------------------------------------------------------------
-- Media playback controls
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd("playerctl play-pause"),      { locked = true })
hl.bind("XF86AudioPause",       hl.dsp.exec_cmd("playerctl play-pause"),      { locked = true })
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("playerctl next"),            { locked = true })
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("playerctl previous"),        { locked = true })

--------------------------------------------------------------------------------
-- Screen Brightness (brightnessctl)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s +5%"),      { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"),      { locked = true, repeating = true })

--------------------------------------------------------------------------------
-- Night Light / Reading Mode (hyprsunset)
local home = os.getenv("HOME") or ""
local nightlight = home .. "/.config/hypr/scripts/nightlight.sh"
hl.bind("SUPER + ALT + N", hl.dsp.exec_cmd(nightlight .. " toggle"))

--------------------------------------------------------------------------------
-- OBS Studio Recording Triggers
hl.bind("SUPER + Return",         hl.dsp.exec_cmd("obs-cmd recording start"))
hl.bind("SUPER + SHIFT + Return", hl.dsp.exec_cmd("obs-cmd recording stop"))
