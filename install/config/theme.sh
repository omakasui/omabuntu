# User themes live here; a reinstall keeps them.
mkdir -p ~/.config/omakub/themes

# Set initial theme
omakub-theme-set "Tokyo Night"

# Set specific app links for current theme
mkdir -p ~/.config/btop/themes
ln -snf ~/.config/omakub/current/theme/btop.theme ~/.config/btop/themes/current.theme