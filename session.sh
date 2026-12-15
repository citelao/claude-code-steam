# Runs on the host, inside the terminal window.
# Claude Code never remembers folder trust for $HOME itself, so use a
# dedicated workspace; accept the trust prompt there once and it sticks.
WORKDIR="${CLAUDE_LAUNCHER_DIR:-$HOME/Claude}"
mkdir -p "$WORKDIR" && cd "$WORKDIR"
CLAUDE="$(command -v claude || echo "$HOME/.local/bin/claude")"
if [ ! -x "$CLAUDE" ]; then
  echo "Claude Code isn't installed yet."
  read -r -p "Install it now with the official installer from claude.ai? [Y/n] " a
  case "$a" in [nN]*) ;; *) curl -fsSL https://claude.ai/install.sh | bash ;; esac
  CLAUDE="$HOME/.local/bin/claude"
fi
[ -x "$CLAUDE" ] && "$CLAUDE"
echo; echo "Claude exited. Run 'claude -c' to resume, or 'exit' to close."
exec bash -l
