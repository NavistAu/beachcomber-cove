# Interactive TUI demo for comb-ui (combtop).
# Render from this directory with `comb` and `comb-ui` on PATH:
#
#   vhs demo.tape
#
# Uses a private socket and temporary config so any running daemon is untouched.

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
Type "export DEMO_DIR=$(mktemp -d); export XDG_CONFIG_HOME=$DEMO_DIR/cfg; export XDG_STATE_HOME=$DEMO_DIR/state; export BEACHCOMBER_SOCKET=$DEMO_DIR/comb.sock; mkdir -p $XDG_CONFIG_HOME/beachcomber/conf.d; cp ../showcase/showcase.toml $XDG_CONFIG_HOME/beachcomber/conf.d/99-showcase.toml; PROMPT='%F{cyan}beachcomber%f $ '; PROMPT_EOL_MARK=''; setopt interactive_comments" Enter
Type "comb get showcase.metric showcase.decaying showcase.cluster showcase.summary showcase.layered showcase.status showcase.badge showcase.memo_banner showcase.health >/dev/null 2>&1" Enter
Type `comb persist showcase.layered '"from-persist"' >/dev/null 2>&1 && comb put showcase.layered '"from-put"' >/dev/null 2>&1` Enter
Type "for n in 18 32 45 28 61 54 79 66; do comb persist -P history showcase.spark $n >/dev/null 2>&1; done; clear" Enter
Sleep 1.5s
Show

Type "comb ui" Sleep 400ms Enter
Sleep 1.8s

# Expand showcase provider in default tree view
Enter
Sleep 1.4s

# Expand showcase.layered inline to show facet cascade, stats, cache, history
Type "j" Sleep 250ms
Type "j" Sleep 250ms
Type "j" Sleep 250ms
Type "j" Sleep 250ms
Enter
Sleep 1.8s

# Cycle through views: tree -> sourced -> flat -> tree
Type "v" Sleep 1.4s
Type "v" Sleep 1.4s
Type "v" Sleep 1.2s

# Filter live to showcase.badge
Type "/" Sleep 250ms
Type "badge" Sleep 350ms Enter
Sleep 1.5s
Escape
Sleep 600ms

# Briefly show help modal, then quit
Type "?" Sleep 1.8s
Escape
Sleep 400ms
Type "q"
Sleep 500ms

Hide
Type "comb kill >/dev/null 2>&1; rm -rf $DEMO_DIR" Enter
