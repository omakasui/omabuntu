# Center new windows in the middle of the screen
gsettings set org.gnome.mutter center-new-windows true

# Set Cascadia Mono as the default monospace font
gsettings set org.gnome.desktop.interface monospace-font-name 'CaskaydiaMono Nerd Font 10'

# Reveal week numbers in the Gnome calendar
gsettings set org.gnome.desktop.calendar show-weekdate true

# No ambient light sensor for brightness.
gsettings set org.gnome.settings-daemon.plugins.power ambient-enabled false

# Use 6 fixed workspaces instead of dynamic mode
gsettings set org.gnome.mutter dynamic-workspaces false
gsettings set org.gnome.desktop.wm.preferences num-workspaces 6

# Dash to Dock hotkeys clash with ours.
gsettings set org.gnome.shell.extensions.dash-to-dock hot-keys false

# Disable the night light feature by default
gsettings set org.gnome.settings-daemon.plugins.color night-light-enabled false
# Manual schedule, so it never turns on by itself.
gsettings set org.gnome.settings-daemon.plugins.color night-light-schedule-automatic false
gsettings set org.gnome.settings-daemon.plugins.color night-light-schedule-from 0.0
gsettings set org.gnome.settings-daemon.plugins.color night-light-schedule-to 0.0