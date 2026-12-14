# Bring the GNOME extensions to versions built for the new GNOME Shell.
set -e

gum confirm "Updating GNOME extensions for the new GNOME Shell needs some confirmations. Ready?" || true

gext update --yes

# Updated extensions may rename, split or add schemas.
omakub-gnome-extension-schemas
