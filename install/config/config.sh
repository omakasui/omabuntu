# Copy over Omabuntu configs
mkdir -p ~/.config
cp -R ~/.local/share/omakub/config/* ~/.config/

# Configure the bash shell using Omabuntu defaults
cp ~/.local/share/omakub/default/bashrc ~/.bashrc

# The terminal configs import the font files.
OMAKUB_FONT_HEADLESS=1 omakub-font-apply
