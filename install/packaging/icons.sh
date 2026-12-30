# Bundled icons for the web apps and TUIs, in the standard icon folder.
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"
mkdir -p "$ICON_DIR"
cp ~/.local/share/omakub/applications/icons/*.png "$ICON_DIR/"
