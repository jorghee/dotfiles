--------------------------------------------------------------------------------
-- Ecosystem and Security Permissions
-- Grants required permissions for screen capture, desktop portals, and plugins
-- Reference: https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
--------------------------------------------------------------------------------

-- Screencopy permissions for screenshots and screen sharing tools
hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/grimblast", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/slurp", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")

-- Plugin management permissions
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")
