#!/bin/sh

# Print one animated frame when a pane in the given window is running a
# foreground shell job. AI agents are handled by their pane-title spinner in
# .tmux.conf or tmux's native progress state, because their foreground process
# remains alive while they wait for input and cannot distinguish working from
# idle by itself.

window_id=$1
[ -n "$window_id" ] || exit 0

panes=$(tmux list-panes -t "$window_id" \
  -F '#{pane_dead}|#{pane_pid}|#{pane_current_command}|#{pane_pb_state}|#{pane_title}' \
  2>/dev/null) || exit 0

native_spinner=0
working=0

while IFS='|' read -r pane_dead pane_pid pane_command pane_progress pane_title; do
  [ "$pane_dead" = 1 ] && continue

  # These are the ten frames currently emitted by Codex and Claude. If one is
  # present, the status format displays it directly and this fallback stays
  # silent so a window never gets two indicators.
  case "$pane_title" in
    [⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏]' '*) native_spinner=1 ;;
  esac

  case "$pane_progress" in
    normal|indeterminate) working=1 ;;
  esac

  pane_command=${pane_command##*/}
  case "$pane_command" in
    # An interactive shell is busy only while another process group owns its
    # terminal. This also catches scripts run through bash, zsh, sh, and fish.
    ash|bash|csh|dash|elvish|fish|ksh|nu|pwsh|sh|tcsh|xonsh|zsh)
      read -r pane_pgid foreground_pgid <<EOF_GROUPS
$(ps -o pgid=,tpgid= -p "$pane_pid" 2>/dev/null)
EOF_GROUPS
      if [ -n "$pane_pgid" ] && [ -n "$foreground_pgid" ] && \
         [ "$foreground_pgid" != "$pane_pgid" ]; then
        working=1
      fi
      ;;

    # These programs stay in the foreground while idle. Agents report their
    # actual working state with the native pane-title spinner checked above.
    aider|amp|claude|codex|gemini|opencode|emacs|fzf|lazygit|less|man|more|mosh|nvim|screen|ssh|tmux|top|htop|btop|vi|view|vim)
      ;;

    # Other foreground commands are treated as running jobs. When they exit,
    # pane_current_command becomes the shell again and the indicator vanishes.
    '') ;;
    *) working=1 ;;
  esac
done <<EOF
$panes
EOF

[ "$native_spinner" = 1 ] && exit 0
[ "$working" = 1 ] || exit 0

case $(($(date +%s) % 10)) in
  0) printf '⠋' ;;
  1) printf '⠙' ;;
  2) printf '⠹' ;;
  3) printf '⠸' ;;
  4) printf '⠼' ;;
  5) printf '⠴' ;;
  6) printf '⠦' ;;
  7) printf '⠧' ;;
  8) printf '⠇' ;;
  9) printf '⠏' ;;
esac
