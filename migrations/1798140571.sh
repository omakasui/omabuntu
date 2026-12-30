echo "Show Neovim once among the apps"

# Neovim 0.13 renamed its own launcher, and ours no longer takes its place.
mkdir -p ~/.local/share/applications
cp "$OMAKUB_PATH/applications/hidden/org.neovim.nvim.desktop" ~/.local/share/applications/
