# Keep the session awake and unlocked while installing, without touching the
# user's settings: the inhibitor ends with the installer's shell.
if command -v gnome-session-inhibit &>/dev/null; then
  gnome-session-inhibit --inhibit idle:suspend --reason "Installing $OMAKUB_BRAND" \
    tail --pid=$$ -f /dev/null >/dev/null 2>&1 &
fi
