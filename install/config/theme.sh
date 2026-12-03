# Setup user theme folder
if [[ -d ~/.config/omakub/themes ]]; then
  rm -rf ~/.config/omakub/themes
fi
mkdir -p ~/.config/omakub/themes

# Set initial theme
omakub-theme-set "Tokyo Night"
