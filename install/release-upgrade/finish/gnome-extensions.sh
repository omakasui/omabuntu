# Bring the GNOME extensions to versions built for the new GNOME Shell.
set -e

extensions_dir="$HOME/.local/share/gnome-shell/extensions"

gum confirm "Updating GNOME extensions for the new GNOME Shell needs some confirmations. Ready?" || true

# Quick Settings Tweaks has no release for the GNOME Shell shipped with resolute.
if [[ $(omakub-version-codename) == "resolute" && -d $extensions_dir/quick-settings-tweaks@qwreey ]]; then
  gext uninstall quick-settings-tweaks@qwreey
fi

gext update --yes

# Updated extensions may rename, split or add schemas.
omakub-gnome-extension-schemas
