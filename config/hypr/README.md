# Hyprland Lua Configuration (v0.55+)

Modular, maintainable, and type-safe configuration migrated to Hyprland's native Lua configuration architecture.

---

## 1. Overview

Starting with **Hyprland v0.55**, the compositor introduced native Lua (`.lua`) configuration support, transitioning away from the legacy `hyprlang` syntax (`hyprland.conf`). 

This setup migrates all previous configuration directives into a decoupled, modular Lua structure using native `require()` imports. It leverages Hyprland's `hl` API (`hl.config`, `hl.bind`, `hl.on`, `hl.window_rule`, `hl.layer_rule`, and first-class `hl.dsp.*` dispatchers) to provide programmatic extensibility, faster parsing, and cleaner separation of concerns.

---

## 2. Organization & Directory Structure

All configuration files reside under `lua/` and are orchestrated by the main entrypoint:

```text
~/.config/hypr/
├── hyprland.lua                 # Main entrypoint; initializes package.path and loads modules
├── hypridle.conf                # Idle management daemon (dim, lock, DPMS off, suspend)
├── hyprlock.conf                # GPU-accelerated lockscreen configuration
├── README.md                    # Documentation of the configuration architecture
├── scripts/
│   ├── nightlight.sh            # Manual night light / reading mode controller (hyprsunset + Waybar RT signal)
│   └── screenshot.sh            # Defensive screenshot & compression wrapper (grimblast + magick)
└── lua/
    ├── core/
    │   ├── env.lua              # Environment variables (NVIDIA flags, QT theming, XDG, cursors)
    │   ├── monitors.lua         # Display outputs and mirroring preferences
    │   ├── autostart.lua        # Startup daemons (awww, waybar, dunst, cliphist, hypridle)
    │   └── permissions.lua      # Screencopy and portal ecosystem security permissions
    ├── appearance/
    │   ├── general.lua          # Gaps (5), borders (0), dwindle layout, and input settings
    │   ├── decoration.lua       # Rounding (10px) and multi-pass background blur
    │   └── animations.lua       # Custom Bézier curves (wind, winIn, winOut, liner) & motion tree
    ├── bindings/
    │   ├── apps.lua             # Launchers (tofi, kitty, browser, code, obsidian, screenshot)
    │   ├── window_mgmt.lua      # Window actions, focus, layout movement, resizing, Alt+Tab cycle
    │   ├── workspaces.lua       # Workspaces 1–10 and special magic scratchpad
    │   └── media.lua            # Hardware media keys (pamixer, playerctl, brightnessctl, OBS)
    └── rules/
        ├── windows.lua          # Window rules (floating dialogs and application behaviors)
        └── layers.lua           # Layer surface rules (blur and no-animation for tofi, dunst, slurp)
```

---

## 3. Features & Customizations

- **Application Launchers & Utilities:** Quick launch bindings for Kitty (`SUPER + T`), Firefox (`SUPER + B`), Obsidian (`SUPER + O`), VS Code (`SUPER + C`), Tofi application launcher (`SUPER + A`), Nautilus (`SUPER + E`), and Hyprpicker (`SUPER + SHIFT + X`).
- **Clipboard Management:** Integrated clipboard history using `cliphist` with Tofi selector (`SUPER + V`) supporting text and image data.
- **Window Management & Navigation:** 
  - Tiling layout powered by `dwindle` with preserved split.
  - Directional focus navigation using both Vim keys (`H`, `J`, `K`, `L`) and arrow keys.
  - Repeating resize shortcuts (`SUPER + CTRL + [H/J/K/L/Arrows]`) and fine-grained pixel motion.
  - Native Alt+Tab window cycling leveraging Hyprland's `hl.dsp.window.cycle_next()` and `hl.dsp.window.alter_zorder()`.
  - Floating toggle (`SUPER + CTRL + SPACE`), fullscreen modes (`SUPER + F` / `SUPER + M`), center (`SUPER + SHIFT + C`), and pin (`SUPER + P`).
- **Workspaces & Scratchpads:**
  - Dedicated bindings for Workspaces 1 through 10.
  - Silent minimization using a dedicated special workspace (`special:minimized`).
  - Magic scratchpad workspace (`special:magic`) accessible via `SUPER + ALT + S`.
- **Aesthetics & Motion:**
  - Smooth Bézier animations for window opens, moves, fades, and workspace transitions.
  - Multi-pass dual kawase blur with vibrancy tuning and rounded window borders (10px).
  - Fully opaque application windows (1.0 opacity) without distraction or transparency artifacts.
- **Wallpaper Daemon:** Wayland wallpaper management handled via `awww-daemon` and `awww img` with smooth outer transitions, resolving assets from the shared dotfiles directory.
- **Lockscreen & Idle Management:**
  - `hyprlock`: Blurred lockscreen background, Catppuccin-styled circular avatar, and password field.
  - `hypridle`: Progressive timeouts (backlight dim at 1m, lock at 2m, DPMS off at 5m, suspend at 15m).
- **Night Light / Reading Mode (`hyprsunset`):** Manual warm color temperature (4000K) toggle via `SUPER + ALT + N` or the Waybar status bar icon with instantaneous bidirectional state synchronization using real-time RTMIN signals and zero idle daemon overhead.
- **Screenshots:** Automated screen/window/area capture via `scripts/screenshot.sh` using `grimblast` with automatic JPG optimization via ImageMagick (`magick`) and animation suppression on layer selection.

---

## 4. Dotfiles Integration

This configuration is structured to work seamlessly with symlinked dotfile repositories:

```text
/home/george/George/I_programmer/Projects/dotfiles/
├── config/
│   ├── assets/        <───  ~/.config/assets
│   ├── dunst/         <───  ~/.config/dunst
│   ├── hypr/          <───  ~/.config/hypr
│   ├── kitty/         <───  ~/.config/kitty
│   ├── tofi/          <───  ~/.config/tofi
│   ├── waybar/        <───  ~/.config/waybar
│   └── wlogout/       <───  ~/.config/wlogout
```

- **Symlink Symbiosis:** `~/.config/hypr` links directly to `config/hypr` within the repository.
- **Asset Resolution:** Shared multimedia (such as wallpaper backgrounds and wlogout icons) are referenced via stable paths based on `$HOME/.config/assets/`, resolving reliably regardless of the working directory from which Hyprland or child processes start.
- **Self-contained Lua Modules:** `hyprland.lua` prepends the configuration directory to `package.path`, ensuring relative `require()` paths resolve correctly across the symlink.

---

## 5. References

- [Hyprland Official Documentation](https://wiki.hypr.land/)
- [Hyprland Lua Configuration Guide](https://wiki.hypr.land/configuring/)
- [Hyprland Dispatchers & Lua API](https://wiki.hypr.land/configuring/binds/)
- [Hyprland Window & Layer Rules](https://wiki.hypr.land/configuring/rules/)
- [Hyprsunset Application & Protocol](https://github.com/hyprwm/hyprsunset)
- [Awww Wayland Wallpaper Daemon](https://wiki.hypr.land/)
