--------------------------------------------------------------------------------
-- Application Launchers, Utilities, and System Keybindings
-- Reference: https://wiki.hypr.land/configuring/core/binds/
--------------------------------------------------------------------------------

local mainMod = "SUPER"

-- Default program definitions
local terminal     = "kitty"
local file_manager = "nautilus"
local menu         = "tofi-drun -c ~/.config/tofi/configA --drun-launch=true"
local browser      = "firefox"
local notes        = "obsidian"
local editor       = "code"
local editor_alt   = "subl"
local home         = os.getenv("HOME") or ""
local color_picker = "hyprpicker"
local screenshot   = home .. "/.config/hypr/scripts/screenshot.sh"

--------------------------------------------------------------------------------
-- Applications
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(editor_alt))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(file_manager))

--------------------------------------------------------------------------------
-- Utilities and Clipboard
--------------------------------------------------------------------------------
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(color_picker .. " | wl-copy"))
hl.bind(mainMod .. " + V",         hl.dsp.exec_cmd("cliphist list | tofi -c ~/.config/tofi/configV | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + ALT + L",   hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + ESCAPE",    hl.dsp.exec_cmd("wlogout"))
hl.bind("CTRL + ESCAPE",           hl.dsp.exec_cmd("killall waybar || waybar"))

--------------------------------------------------------------------------------
-- Screenshots (via ~/.config/hypr/scripts/screenshot.sh)
--------------------------------------------------------------------------------
hl.bind("Print",                   hl.dsp.exec_cmd(screenshot .. " screen"))
hl.bind(mainMod .. " + Print",     hl.dsp.exec_cmd(screenshot .. " active"))
hl.bind(mainMod .. " + ALT + Print", hl.dsp.exec_cmd(screenshot .. " area"))
