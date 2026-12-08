echo "Apply the Blur My Shell dock settings"

# A broken line in the installer left these two settings out.
if gsettings list-schemas | grep -qx org.gnome.shell.extensions.blur-my-shell.dash-to-dock; then
  gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock style-dash-to-dock 0
  gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock override-background true
fi
