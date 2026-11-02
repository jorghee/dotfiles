--------------------------------------------------------------------------------
-- Hyprland Main Configuration File (Hyprland v0.55+ Lua API)
-- Architecture: Modular structure using native Lua require()
-- Author: George (Migrated to Lua)
--------------------------------------------------------------------------------

-- Ensure the Hyprland configuration directory is in Lua's package.path
local home = os.getenv("HOME") or ""
local hypr_dir = home .. "/.config/hypr/"
package.path = hypr_dir .. "?.lua;" .. hypr_dir .. "lua/?.lua;" .. package.path

--------------------------------------------------------------------------------
-- Core System Configuration
--------------------------------------------------------------------------------
-- Environment variables must be set before graphics and toolkits initialize
require("lua.core.env")

-- Display, monitors, and output mirroring
require("lua.core.monitors")

-- Autostart background processes and daemons
require("lua.core.autostart")

-- Application permissions (screencopy, portals, plugins)
require("lua.core.permissions")

--------------------------------------------------------------------------------
-- Visual Appearance & Decorations
--------------------------------------------------------------------------------
-- General options, layout (dwindle), input settings, and devices
require("lua.appearance.general")

-- Window decorations, rounding, opacity, and blur passes
require("lua.appearance.decoration")

-- Animation curves and motion definitions
require("lua.appearance.animations")

--------------------------------------------------------------------------------
-- Keybindings and Input Controls
--------------------------------------------------------------------------------
-- Application launchers and system tools
require("lua.bindings.apps")

-- Window state management (focus, resize, move, float, pin)
require("lua.bindings.window_mgmt")

-- Workspaces and special workspaces (minimized, magic)
require("lua.bindings.workspaces")

-- Hardware controls (audio, brightness, media, OBS)
require("lua.bindings.media")

--------------------------------------------------------------------------------
-- Rules and Behavioral Policies
--------------------------------------------------------------------------------
-- Window rules (floating, opacity, class matches)
require("lua.rules.windows")

-- Layer rules (tofi, dunst, selection, hyprpicker)
require("lua.rules.layers")
