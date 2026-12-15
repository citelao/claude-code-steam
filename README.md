# Claude Code launcher for SteamOS

Opens [Claude Code](https://code.claude.com) in a full-screen terminal, straight from the **Apps** list in SteamOS Game Mode (Steam Frame, Steam Deck). You don't need Desktop Mode or to open a terminal yourself.

> Unofficial community project, not affiliated with or endorsed by Anthropic.

## How it works

The SteamOS Apps list shows installed Flatpaks. This repo builds a tiny Flatpak (about 2 kB) that contains only a launcher. When you open it, it uses `flatpak-spawn --host` to open a full-screen Konsole (or xterm) outside the sandbox and runs `claude` in `~/Claude` (set `CLAUDE_LAUNCHER_DIR` to change it; your home folder is avoided because Claude Code never remembers trust for it).

- In Game Mode, the terminal opens on Steam's game display (`STEAM_GAME_DISPLAY_0`), so it behaves like any other app.
- If Claude Code isn't installed, it offers to install it with Anthropic's [official installer](https://code.claude.com/docs/en/setup). Claude Code itself isn't bundled.
- When Claude exits you land in a shell: run `claude -c` to resume, or `exit` to close.

**Permissions:** to launch a terminal outside the sandbox, the Flatpak needs `--talk-name=org.freedesktop.Flatpak`. That means it can run commands on your system as your user. Read `launcher.sh` and `session.sh` before installing; they're short.

## Install

From a release bundle:

```sh
flatpak install --user claude-code-launcher.flatpak
```

Or build from source (needs no SDK or flatpak-builder; uses the `org.freedesktop.Platform//25.08` runtime):

```sh
./build.sh            # build and install for this user
./build.sh --bundle   # also write claude-code-launcher.flatpak
```

Then open **Claude Code** from the Apps list. A Bluetooth keyboard is strongly recommended; otherwise use the on-screen keyboard (Steam + X).

## Customize

- Font, margins: the `-p` options in `launcher.sh`
- What runs: `session.sh`
- Rebuild with `./build.sh` after changes.

## Uninstall

```sh
flatpak uninstall --user com.citelao.ClaudeLauncher
flatpak --user remote-delete claude-launcher-local   # if you built from source
```

## Tested on

Steam Frame (SteamOS, aarch64). It should also work on Steam Deck (x86_64), but that hasn't been tested yet.

## License

MIT. See [LICENSE](LICENSE).
