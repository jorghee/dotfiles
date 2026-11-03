#!/usr/bin/env bash
#
# Hyprland Night Light / Reading Mode Toggle Wrapper
# Manages hyprsunset lifecycle and sends real-time signals to Waybar.
#
# Usage:
#   nightlight.sh [toggle|status|on|off]
#

set -Eeuo pipefail

# Ensure WAYLAND_DISPLAY is available even when invoked outside a login Wayland terminal
if [[ -z "${WAYLAND_DISPLAY:-}" ]]; then
    for sock in "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/wayland-*; do
        if [[ -S "$sock" ]]; then
            export WAYLAND_DISPLAY="$(basename "$sock")"
            break
        fi
    done
fi

readonly NIGHTLIGHT_TEMP="${NIGHTLIGHT_TEMP:-4000}"
readonly WAYBAR_SIGNAL=8

is_running() {
    pidof hyprsunset >/dev/null 2>&1
}

notify_waybar() {
    pkill -RTMIN+"${WAYBAR_SIGNAL}" waybar 2>/dev/null || true
}

toggle_nightlight() {
    if is_running; then
        killall -w -q hyprsunset || true
    else
        nohup hyprsunset -t "$NIGHTLIGHT_TEMP" >/dev/null 2>&1 &
        sleep 0.1
    fi
    notify_waybar
}

turn_on() {
    if ! is_running; then
        nohup hyprsunset -t "$NIGHTLIGHT_TEMP" >/dev/null 2>&1 &
        sleep 0.1
        notify_waybar
    fi
}

turn_off() {
    if is_running; then
        killall -w -q hyprsunset || true
        notify_waybar
    fi
}

print_status() {
    if is_running; then
        printf '{"text":"󱩌","alt":"on","tooltip":"Modo nocturno: Activado (%sK)","class":"active"}\n' "$NIGHTLIGHT_TEMP"
    else
        printf '{"text":"󰛨","alt":"off","tooltip":"Modo nocturno: Desactivado","class":"inactive"}\n'
    fi
}

main() {
    local action="${1:-toggle}"

    case "$action" in
        toggle)
            toggle_nightlight
            ;;
        status)
            print_status
            ;;
        on)
            turn_on
            ;;
        off)
            turn_off
            ;;
        *)
            echo "Uso: $0 [toggle|status|on|off]" >&2
            exit 1
            ;;
    esac
}

main "$@"
