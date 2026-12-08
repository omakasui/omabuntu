echo "Turn off kitty remote control"

# Nothing uses it, and "yes" lets any program writing to the terminal control kitty.
if [[ -f ~/.config/kitty/kitty.conf ]]; then
  sed -i 's/^allow_remote_control yes$/allow_remote_control no/' ~/.config/kitty/kitty.conf
fi
