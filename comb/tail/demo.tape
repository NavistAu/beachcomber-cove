# Interactive CLI + TUI demo for comb-tail.
# Render from this directory with `comb` and `comb-tail` on PATH:
#
#   vhs demo.tape
#
# Uses a private socket and temporary config/state so any running daemon is untouched.

Output demo.gif

Set Shell zsh
Set FontSize 16
Set Width 1420
Set Height 700
Set Padding 20
Set TypingSpeed 45ms
Set CursorBlink false
Set Theme { "name": "beachcomber", "background": "#0d1117", "foreground": "#e6edf3", "cursor": "#7fe9ff", "selection": "#264f78", "black": "#a0a9b4", "red": "#ffa198", "green": "#7ee787", "yellow": "#f2cc60", "blue": "#a5d6ff", "magenta": "#d2a8ff", "cyan": "#7fe9ff", "white": "#e6edf3", "brightBlack": "#a0a9b4", "brightRed": "#ffa198", "brightGreen": "#7ee787", "brightYellow": "#f2cc60", "brightBlue": "#a5d6ff", "brightMagenta": "#d2a8ff", "brightCyan": "#7fe9ff", "brightWhite": "#ffffff" }

Hide
Type `export PATH="$HOME/.local/bin:$PATH"; export DEMO_DIR=$(mktemp -d); export XDG_CONFIG_HOME=$DEMO_DIR/cfg; export XDG_STATE_HOME=$DEMO_DIR/state; export BEACHCOMBER_SOCKET=$DEMO_DIR/comb.sock; mkdir -p $XDG_CONFIG_HOME/beachcomber $XDG_STATE_HOME/beachcomber; PROMPT='%F{cyan}beachcomber%f $ '; PROMPT_EOL_MARK=''; setopt interactive_comments` Enter
Type `comb put myapp.step idle >/dev/null 2>&1 && comb put myapp.step building >/dev/null 2>&1 && comb put myapp.release '{"version":"0.15.0","ok":false}' >/dev/null 2>&1 && comb put myapp.release '{"version":"0.15.0","ok":true}' >/dev/null 2>&1; clear` Enter
Sleep 1.2s
Show

# 1. Pretty streaming CLI mode (recent daemon logs + state diffs)
Type "comb tail myapp -n 8" Sleep 350ms Enter
Sleep 2.2s

# 2. Launch fullscreen TUI while an app mutates state live in the background
Hide
Type `(sleep 1.2; comb put myapp.step testing >/dev/null 2>&1; sleep 0.9; comb put myapp.step deploying >/dev/null 2>&1; sleep 0.9; comb put myapp.release '{"version":"0.15.0","ok":true,"canary":100}' >/dev/null 2>&1; sleep 0.8; comb put myapp.step healthy >/dev/null 2>&1) &` Enter
Show

Type "comb tail --ui" Sleep 350ms Enter
Sleep 4.5s

# Pause & inspect a JSON diff in the detail drawer
Type "k" Sleep 350ms
Enter
Sleep 2.0s

# Close detail drawer, filter interactively to myapp.step
Enter
Sleep 400ms
Type "/" Sleep 250ms
Type "myapp.step" Sleep 350ms Enter
Sleep 1.6s
Escape
Sleep 500ms

# Briefly show help modal, then quit
Type "?" Sleep 1.8s
Escape
Sleep 400ms
Type "q"
Sleep 400ms

Hide
Type "comb kill >/dev/null 2>&1; rm -rf $DEMO_DIR" Enter
