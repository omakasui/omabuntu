# Omabuntu's own variables live in files named after it, so replacing ~/.bashrc
# or an app config never loses the omakub commands.
install -D -m 0644 "$OMAKUB_PATH/default/environment.d/10-omakub.conf" ~/.config/environment.d/10-omakub.conf
sudo install -D -m 0644 "$OMAKUB_PATH/default/profile.d/omakub.sh" /etc/profile.d/omakub.sh
