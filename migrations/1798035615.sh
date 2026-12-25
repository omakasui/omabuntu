echo "Install notify-send, and end a first run of 1.x that stopped without it"

FIRST_RUN_MODE="$HOME/.local/state/omakub/first-run.mode"

omakub-pkg-add libnotify-bin

# The first run of 1.x set up the firewall and Elephant, and its command is gone:
# do its work here when it is still pending.
if [[ -f $FIRST_RUN_MODE ]]; then
  bash "$OMAKUB_PATH/install/config/firewall.sh"
  bash "$OMAKUB_PATH/install/config/walker-elephant.sh"

  systemctl --user disable omakub-first-run.service
  sudo rm -f /etc/sudoers.d/first-run
  rm -f "$FIRST_RUN_MODE"
fi

rm -f ~/.config/systemd/user/omakub-first-run.service
