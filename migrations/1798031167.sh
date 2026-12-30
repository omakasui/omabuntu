echo "Keep Pinta in the dock after its launcher was renamed"

OLD_LAUNCHER="pinta.desktop"
NEW_LAUNCHER="com.github.PintaProject.Pinta.desktop"

FAVORITES=$(gsettings get org.gnome.shell favorite-apps)

# Pinta 3.1 has the new name, 3.0 the old one. GNOME skips the one that is not installed.
if [[ $FAVORITES == *"'$OLD_LAUNCHER'"* && $FAVORITES != *"'$NEW_LAUNCHER'"* ]]; then
  gsettings set org.gnome.shell favorite-apps "${FAVORITES/"'$OLD_LAUNCHER'"/"'$OLD_LAUNCHER', '$NEW_LAUNCHER'"}"
fi
