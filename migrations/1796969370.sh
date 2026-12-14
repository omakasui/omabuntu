echo "Move the web app and TUI icons to the standard icon folder and mark their launchers"

LEGACY_ICON_DIR="$HOME/.local/share/applications/icons"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"

# Web apps run omakub-launch-webapp, TUIs run in xdg-terminal-exec: the key lets
# omakub-webapp-remove and omakub-tui-remove find them.
launcher_key() {
  local file="$1"

  if grep -q '^Exec=omakub-launch-webapp ' "$file"; then
    echo "X-Omakub-WebApp=true"
  elif grep -q '^Exec=xdg-terminal-exec ' "$file"; then
    echo "X-Omakub-TUI=true"
  fi
}

# Only launchers with an icon in the old folder are ours: hand-written ones stay as they are.
for file in "$HOME"/.local/share/applications/*.desktop; do
  if [[ ! -f $file ]] || ! grep -q "^Icon=$LEGACY_ICON_DIR/" "$file"; then
    continue
  fi

  key=$(launcher_key "$file")

  sed -i "s|^Icon=$LEGACY_ICON_DIR/|Icon=$ICON_DIR/|" "$file"

  if [[ -n $key ]] && ! grep -qx "$key" "$file"; then
    echo "$key" >>"$file"
  fi
done

if [[ -d $LEGACY_ICON_DIR ]]; then
  mkdir -p "$ICON_DIR"
  cp -a "$LEGACY_ICON_DIR"/. "$ICON_DIR"/
  rm -rf "$LEGACY_ICON_DIR"
fi

update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
