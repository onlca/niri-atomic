# Start niri on the first virtual console after the getty logs oplia in.
# NIRI_AUTOSTARTED keeps niri-session's re-executed login shell from starting
# a second session.
if [ -z "${NIRI_AUTOSTARTED:-}" ] &&
    [ -z "${WAYLAND_DISPLAY:-}" ] &&
    [ -z "${DISPLAY:-}" ] &&
    [ -x /usr/bin/niri-session ] &&
    [ "$(/usr/bin/tty 2>/dev/null)" = /dev/tty1 ]; then
    export NIRI_AUTOSTARTED=1
    exec niri-session
fi
