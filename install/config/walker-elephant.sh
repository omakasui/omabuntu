# Ensure Walker service is started automatically on boot
mkdir -p ~/.config/autostart/
cp $OMAKUB_PATH/default/walker/walker.desktop ~/.config/autostart/

# And is restarted if it crashes or is killed
mkdir -p ~/.config/systemd/user/app-walker@autostart.service.d/
cp $OMAKUB_PATH/default/walker/restart.conf ~/.config/systemd/user/app-walker@autostart.service.d/restart.conf

# Link the visual theme menu config
mkdir -p ~/.config/elephant/menus
ln -snf $OMAKUB_PATH/default/elephant/omakub_themes.lua ~/.config/elephant/menus/omakub_themes.lua
ln -snf $OMAKUB_PATH/default/elephant/omakub_background_selector.lua ~/.config/elephant/menus/omakub_background_selector.lua
ln -snf $OMAKUB_PATH/default/elephant/omakub_unlocks.lua ~/.config/elephant/menus/omakub_unlocks.lua
