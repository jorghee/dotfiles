#!/usr/bin/env bash
#
# Hyprland Screenshot & Compression Wrapper
# Captures screen/window/area, saves original PNG in ~/Pictures,
# and generates a compressed JPG copy in ~/Pictures/compressed.
#
# Built following bash-defensive-patterns guidelines.

set -Eeuo pipefail
trap 'echo "ERROR: Screenshot wrapper failed at line $LINENO" >&2' ERR

# Configuration and Absolute Paths
readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
readonly SCRIPT_NAME="$(basename -- "${BASH_SOURCE[0]}")"

# System binaries
readonly GRIMBLAST_BIN="${GRIMBLAST_BIN:-/usr/bin/grimblast}"
readonly MAGICK_BIN="${MAGICK_BIN:-/usr/bin/magick}"
readonly HYPRCTL_BIN="${HYPRCTL_BIN:-/usr/bin/hyprctl}"

# Directories
readonly PICTURES_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}"
readonly COMPRESSED_DIR="${PICTURES_DIR}/compressed"

# Compression settings
readonly JPG_QUALITY=85

usage() {
    cat <<EOF
Usage: $SCRIPT_NAME [TARGET]

Targets:
  screen    Capture all visible monitors (default)
  active    Capture currently active window
  area      Manually select a region or window with slurp
  output    Capture currently active monitor

Options:
  -h, --help    Show this help message
EOF
    exit "${1:-0}"
}

validate_environment() {
    if ! command -v "$GRIMBLAST_BIN" >/dev/null 2>&1; then
        echo "ERROR: Required tool 'grimblast' not found at '$GRIMBLAST_BIN'" >&2
        exit 1
    fi

    if [[ ! -d "$PICTURES_DIR" ]]; then
        mkdir -p "$PICTURES_DIR" || {
            echo "ERROR: Failed to create pictures directory: $PICTURES_DIR" >&2
            exit 1
        }
    fi

    if [[ ! -d "$COMPRESSED_DIR" ]]; then
        mkdir -p "$COMPRESSED_DIR" || {
            echo "ERROR: Failed to create compressed directory: $COMPRESSED_DIR" >&2
            exit 1
        }
    fi

    # Defensive check: Ensure Hyprland layer rules disable slurp animations
    if command -v "$HYPRCTL_BIN" >/dev/null 2>&1; then
        "$HYPRCTL_BIN" keyword layerrule "no_anim = true, match:namespace = selection" >/dev/null 2>&1 || true
        "$HYPRCTL_BIN" keyword layerrule "no_anim = true, match:namespace = hyprpicker" >/dev/null 2>&1 || true
    fi
}

compress_to_jpg() {
    local -r src_png="$1"

    if [[ ! -f "$src_png" ]]; then
        return 0
    fi

    local -r file_name="$(basename -- "$src_png")"
    local -r base_name="${file_name%.*}"
    local -r dst_jpg="${COMPRESSED_DIR}/${base_name}.jpg"

    # Convert with ImageMagick 7 (magick), with fallbacks to convert and ffmpeg
    if command -v "$MAGICK_BIN" >/dev/null 2>&1; then
        "$MAGICK_BIN" "$src_png" -strip -quality "$JPG_QUALITY" "$dst_jpg" 2>/dev/null || {
            echo "WARN: ImageMagick conversion to JPG failed for: $src_png" >&2
        }
    elif command -v convert >/dev/null 2>&1; then
        convert "$src_png" -strip -quality "$JPG_QUALITY" "$dst_jpg" 2>/dev/null || {
            echo "WARN: convert conversion to JPG failed for: $src_png" >&2
        }
    elif command -v ffmpeg >/dev/null 2>&1; then
        ffmpeg -y -i "$src_png" -q:v 3 "$dst_jpg" >/dev/null 2>&1 || {
            echo "WARN: ffmpeg conversion to JPG failed for: $src_png" >&2
        }
    else
        echo "WARN: No image conversion tool available (magick/convert/ffmpeg)" >&2
    fi

    return 0
}

main() {
    local target="screen"

    if [[ $# -gt 0 ]]; then
        case "$1" in
            -h|--help)
                usage 0
                ;;
            screen|active|area|output)
                target="$1"
                ;;
            *)
                echo "ERROR: Invalid target '$1'" >&2
                usage 1
                ;;
        esac
    fi

    validate_environment

    # Execute screenshot via grimblast
    # Grimblast returns non-zero if cancelled by user (e.g. Esc in slurp) or on error.
    local png_file=""
    if ! png_file="$("$GRIMBLAST_BIN" --notify copysave "$target" 2>/dev/null)"; then
        # Selection cancelled or harmless exit
        exit 0
    fi

    # Trim whitespace/newlines
    png_file="$(echo "$png_file" | tr -d '\r\n')"

    if [[ -n "$png_file" && -f "$png_file" ]]; then
        compress_to_jpg "$png_file"
        echo "$png_file"
    fi

    return 0
}

main "$@"
