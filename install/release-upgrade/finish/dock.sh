# Keep Pinta in the dock: Ubuntu 24.04 has 3.0, and 3.1 renamed its launcher.
set -e

old_launcher="pinta.desktop"
new_launcher="com.github.PintaProject.Pinta.desktop"

favorites=$(gsettings get org.gnome.shell favorite-apps)

if [[ $favorites == *"'$old_launcher'"* && $favorites != *"'$new_launcher'"* ]]; then
  gsettings set org.gnome.shell favorite-apps "${favorites/"'$old_launcher'"/"'$new_launcher'"}"
fi
