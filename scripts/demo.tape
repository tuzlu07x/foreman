# The README demo GIF: `foreman demo` with two approvals denied.
#
# Re-record after a TUI change, from the repo root:
#
#   npm run build
#   vhs scripts/demo.tape
#
# Needs vhs (https://github.com/charmbracelet/vhs, `brew install vhs`).
# `foreman demo` runs in a throwaway folder with its own FOREMAN_HOME, so the
# recording never touches your real Foreman home, agents or keys. TMPDIR=/tmp
# keeps that folder's path short and free of anything machine-specific.

Output docs/images/foreman-demo.gif

Require node

Set Shell "bash"
Set FontSize 16
Set Width 1400
Set Height 840
Set Padding 16
Set WindowBar Colorful
Set BorderRadius 8
Set Framerate 20
Set TypingSpeed 60ms

Env TMPDIR "/tmp"

Hide
Type "alias foreman='node dist/cli/index.js'" Enter
Type "clear" Enter
Show

Sleep 500ms
Type "foreman demo --speed 2"
Sleep 600ms
Enter

# The scripted day starts. Two agents reach for something they shouldn't:
# the CMO's agent reads .env, a poisoned page tells the CFO's to curl | bash.
# They arrive in either order, so wait until both are queued.
Wait+Screen@60s /2 waiting/
Sleep 3s

# Deny the first, then the second.
Type "d"
Wait+Screen@10s /1 waiting/
Sleep 2.5s
Type "d"
Wait+Screen@10s /nothing waiting/
Sleep 3s

# The inbox: reports, the question for you and the budget alert.
Type "n"
Sleep 4s

Type "q"
Sleep 2.5s
