# Use Wayland by default
sudo sed -i 's/^WaylandEnable=false/#WaylandEnable=false/' /etc/gdm3/custom.conf

sudo systemctl enable gdm3

# The Omabuntu logo and background on the login screen.
omakub-gdm-reset
