#!/bin/sh
# Runs inside the Flatpak sandbox; opens a full-screen terminal on the host.
SESSION="$(cat /app/share/claude-code-launcher/session.sh)"
# In Game Mode, Steam tells us which Xwayland display games belong on.
# Forward it (and Steam's app ids) so the window lands in Game Mode, not the desktop.
set --
[ -n "${STEAM_GAME_DISPLAY_0:-}" ] && set -- "$@" "--env=DISPLAY=$STEAM_GAME_DISPLAY_0"
for v in SteamAppId SteamGameId SteamOverlayGameId; do
  eval "val=\${$v:-}"; [ -n "$val" ] && set -- "$@" "--env=$v=$val"
done
exec flatpak-spawn --host --watch-bus "$@" --env=QT_QPA_PLATFORM=xcb bash -c '
if command -v konsole >/dev/null; then
  exec konsole --separate --qwindowicon "$2" --hide-menubar --hide-tabbar --fullscreen \
    -p TerminalMargin=12 -p TerminalCenter=true \
    -p "Font=Monospace,14,-1,5,400,0,0,0,0,0,0,0,0,0,0,1" \
    -e bash -lc "$1"
else
  exec xterm -fa Monospace -fs 14 -e bash -lc "$1"
fi' claude-code-launcher "$SESSION" "${FLATPAK_ID:-com.citelao.ClaudeLauncher}"
