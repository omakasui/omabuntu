echo "Install the Omabuntu boot splash missing from earlier installs"

# Up to 1.4.3 the installer copied the Plymouth theme from a folder that does not exist.
if [[ ! -f /usr/share/plymouth/themes/omakub/omakub.plymouth ]]; then
  bash "$OMAKUB_PATH/install/login/plymouth.sh"
fi
