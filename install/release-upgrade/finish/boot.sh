# Keep the Omabuntu boot splash and login screen after the boot and GDM packages changed.
set -e

plymouth_theme=/usr/share/plymouth/themes/omakub/omakub.plymouth

# Older installs listed plymouth, which is not a kernel module, among the initramfs modules.
if [[ -f /etc/initramfs-tools/modules ]]; then
  sudo sed -i "/^plymouth$/d" /etc/initramfs-tools/modules
fi

if [[ -f $plymouth_theme ]]; then
  sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth "$plymouth_theme" 100
  sudo update-alternatives --set default.plymouth "$plymouth_theme"
  sudo update-initramfs -u
fi

# The Omabuntu login settings live in the gdm system database, which only a
# profile in /etc makes the greeter read.
if [[ -d /etc/dconf/db/gdm.d ]]; then
  omakub-gdm-profile
fi

sudo dconf update
