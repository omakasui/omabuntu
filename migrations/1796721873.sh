echo "Replace stale GNOME extension schema copies"

# A stale copy that defines the same schema as a newer one breaks the compilation.
if [[ -d /usr/share/glib-2.0/schemas ]]; then
  omakub-gnome-extension-schemas
fi
