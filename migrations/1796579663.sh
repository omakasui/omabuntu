echo "Remove the Rounded Window Corners, Undecorate and Quick Settings Tweaks extensions"

# Their settings go first, while gsettings still has the schemas.
for schema in org.gnome.shell.extensions.rounded-window-corners-reborn org.gnome.shell.extensions.quick-settings-tweaks; do
  if gsettings list-schemas | grep -qx "$schema"; then
    gsettings reset-recursively "$schema"
  fi
done

# Omabuntu installed them in home.
for uuid in rounded-window-corners@fxgn undecorate@sun.wxg@gmail.com quick-settings-tweaks@qwreey; do
  if [[ -d $HOME/.local/share/gnome-shell/extensions/$uuid ]]; then
    gnome-extensions uninstall "$uuid" 2>/dev/null || rm -rf "$HOME/.local/share/gnome-shell/extensions/$uuid"
  fi
done

rm -f ~/.config/omakub/current/theme/rounded-window-corners-reborn.theme
omakub-gnome-extension-schemas
