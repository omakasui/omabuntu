echo "Show the Omabuntu login screen on Debian too"

# Debian's greeter reads the Debian-gdm dconf profile, which the first 2.0
# release candidate left without the gdm system database.
if [[ -f /etc/dconf/db/gdm.d/96-omakub-theme ]]; then
  omakub-gdm-profile
  sudo dconf update
fi
