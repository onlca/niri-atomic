#!/usr/bin/env bash
set -euo pipefail

# niri auto-creates ~/.config/niri/config.kdl from its embedded default config,
# which starts waybar. Noctalia is used instead, so create a system-wide
# /etc/niri/config.kdl (niri's system config fallback) without the waybar spawn.

SRC="/usr/share/doc/niri/default-config.kdl"

if [[ ! -f "$SRC" ]]; then
    echo "ERROR: $SRC not found (is the niri package installed?)" >&2
    exit 1
fi

install -d /etc/niri
{
    echo "// System-wide niri default config."
    echo "// Generated from the niri default config without the waybar autostart,"
    echo "// because Noctalia is used as the desktop shell."
    echo "// Copy this file to ~/.config/niri/config.kdl to customize it."
    echo
    sed -e '/This line starts waybar/d' \
        -e '/spawn-at-startup "waybar"/d' \
        "$SRC"
} > /etc/niri/config.kdl
chmod 644 /etc/niri/config.kdl
