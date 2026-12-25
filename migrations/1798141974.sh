echo "Show the app grid button in the dock again"

# Since settings version 12 of Blur my Shell, the 0 the installer wrote means light
# instead of transparent: dark dots on a dark dock. Older values convert themselves.
blur_my_shell=org.gnome.shell.extensions.blur-my-shell

settings_version=$(gsettings get $blur_my_shell settings-version 2>/dev/null)
dock_style=$(gsettings get $blur_my_shell.dash-to-dock style-dash-to-dock 2>/dev/null)

if [[ $settings_version -ge 12 && $dock_style == 0 ]]; then
  gsettings reset $blur_my_shell.dash-to-dock style-dash-to-dock
fi
