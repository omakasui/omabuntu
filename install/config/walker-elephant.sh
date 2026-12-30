# Walker starts with the session and restarts when it crashes.
mkdir -p ~/.config/autostart/
cp $OMAKUB_PATH/default/walker/walker.desktop ~/.config/autostart/

mkdir -p ~/.config/systemd/user/app-walker@autostart.service.d/
cp $OMAKUB_PATH/default/walker/restart.conf ~/.config/systemd/user/app-walker@autostart.service.d/restart.conf

# Elephant searches files with fd, which Debian and Ubuntu install as fdfind.
if omakub-cmd-missing fd; then
  mkdir -p ~/.local/bin
  ln -snf /usr/bin/fdfind ~/.local/bin/fd
fi

elephant service enable
systemctl --user start elephant.service

mkdir -p ~/.config/elephant/menus
ln -snf $OMAKUB_PATH/default/elephant/omakub_themes.lua ~/.config/elephant/menus/omakub_themes.lua
ln -snf $OMAKUB_PATH/default/elephant/omakub_background_selector.lua ~/.config/elephant/menus/omakub_background_selector.lua
ln -snf $OMAKUB_PATH/default/elephant/omakub_unlocks.lua ~/.config/elephant/menus/omakub_unlocks.lua
