# Use Wayland by default
for conf in /etc/gdm3/custom.conf /etc/gdm3/daemon.conf; do
  if [[ -f $conf ]]; then
    sudo sed -i 's/^WaylandEnable=false/#WaylandEnable=false/' "$conf"
  fi
done

sudo systemctl enable gdm3

# The Omabuntu logo and background on the login screen.
omakub-refresh-gdm
