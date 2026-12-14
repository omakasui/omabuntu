# Plymouth may break encrypted boot on LVM: the boot screen stays as it is.
if omakub-system-lvm; then
  echo "LVM detected: skipping the Plymouth boot screen."
  exit 0
fi

# Keep the boot screen until the login screen is up.
sudo mkdir -p /etc/systemd/system/plymouth-quit.service.d
sudo tee /etc/systemd/system/plymouth-quit.service.d/wait-for-graphical.conf >/dev/null <<'CONF'
[Unit]
After=multi-user.target
CONF

if ! systemctl is-enabled plymouth-quit-wait.service | grep -q masked; then
  sudo systemctl mask plymouth-quit-wait.service
fi
sudo systemctl daemon-reload

# GRUB shows Plymouth only with splash on the kernel command line: Ubuntu has
# it, Debian not. A drop-in leaves /etc/default/grub to the distro.
if [[ -f /etc/default/grub ]]; then
  sudo install -D -m 0644 /dev/stdin /etc/default/grub.d/90-omakub-splash.cfg <<'CONF'
case " $GRUB_CMDLINE_LINUX_DEFAULT " in
*" splash "*) ;;
*) GRUB_CMDLINE_LINUX_DEFAULT="$GRUB_CMDLINE_LINUX_DEFAULT splash" ;;
esac
CONF
  sudo update-grub
fi

omakub-refresh-plymouth
