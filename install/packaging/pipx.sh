pipx install terminaltexteffects

pipx install gnome-extensions-cli --system-site-packages

# Ensure pipx binaries are in PATH
pipx ensurepath

export PATH="$HOME/.local/bin:$PATH"

# For the installer, which sources .env_update to pick up the new PATH.
mkdir -p "$HOME/.local/state/omakub"
echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$HOME/.local/state/omakub/.env_update"