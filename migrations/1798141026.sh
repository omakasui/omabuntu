echo "Let the Docker app and shortcut ask for the password when they need it"

# Both start lazydocker directly, which fails outside the docker group.
launcher=~/.local/share/applications/Docker.desktop

if [[ -f $launcher ]]; then
  sed -i 's/^Exec=xdg-terminal-exec lazydocker$/Exec=xdg-terminal-exec omakub-launch-docker-tui/' "$launcher"
fi

shortcuts=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings

for shortcut in $(dconf read "$shortcuts" | grep -oE "/[^']+"); do
  if [[ $(dconf read "${shortcut}command") == "'omakub-launch-tui lazydocker'" ]]; then
    dconf write "${shortcut}command" "'omakub-launch-tui omakub-launch-docker-tui'"
  fi
done
