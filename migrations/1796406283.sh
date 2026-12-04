echo "Fix the WhatsApp shortcut"

# Up to 1.5.3 the shortcut passed the app name as the URL. Only the shortcut
# as installed changes: an edited or removed one stays as it is.
broken_command='omakub-launch-webapp "WhatsApp" "https://web.whatsapp.com/" "WhatsApp"'
fixed_command='omakub-launch-webapp "https://web.whatsapp.com/" "WhatsApp"'
schema="org.gnome.settings-daemon.plugins.media-keys"

for path in $(gsettings get "$schema" custom-keybindings | grep -oP "'\K/[^']+"); do
  binding_schema="$schema.custom-keybinding:$path"
  command=$(gsettings get "$binding_schema" command)

  if [[ $command == "'$broken_command'" ]]; then
    gsettings set "$binding_schema" command "$fixed_command"
  fi
done
