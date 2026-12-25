echo "Take the system settings from omakub-settings instead of copies in /etc"

set -e

omakub-pkg-add omakub-settings

# The settings exactly as earlier versions wrote them, comments and blank lines aside.
# The package ships them under /usr/lib, where an edited copy in /etc still wins.
settings_of() {
  grep -vE '^[[:space:]]*(#|$)' "$1" | sed 's/[[:space:]]*$//'
}

is_stock_copy() {
  local file="$1"
  shift
  local stock_settings

  if [[ ! -f $file ]]; then
    return 1
  fi

  for stock_settings in "$@"; do
    if [[ $(settings_of "$file") == "$stock_settings" ]]; then
      return 0
    fi
  done

  return 1
}

# The open-file limit has the key 1.5.6 wrote and the one systemd ignored before it.
nofile_before=$'[Manager]\nDefaultLimitNOFILESoft=65536'
nofile_after=$'[Manager]\nDefaultLimitNOFILE=65536:524288'

stock_copies=()

for file in /etc/systemd/system.conf.d/99-omakub-nofile.conf /etc/systemd/user.conf.d/99-omakub-nofile.conf; do
  if is_stock_copy "$file" "$nofile_before" "$nofile_after"; then
    stock_copies+=("$file")
  fi
done

if is_stock_copy /etc/systemd/system.conf.d/10-faster-shutdown.conf $'[Manager]\nDefaultTimeoutStopSec=5s'; then
  stock_copies+=(/etc/systemd/system.conf.d/10-faster-shutdown.conf)
fi

if is_stock_copy /etc/systemd/system/user@.service.d/faster-shutdown.conf $'[Service]\nTimeoutStopSec=5s'; then
  stock_copies+=(/etc/systemd/system/user@.service.d/faster-shutdown.conf)
fi

if is_stock_copy /etc/sysctl.d/90-omakub-file-watchers.conf 'fs.inotify.max_user_watches=524288'; then
  stock_copies+=(/etc/sysctl.d/90-omakub-file-watchers.conf)
fi

if is_stock_copy /etc/modprobe.d/hid_apple.conf 'options hid_apple fnmode=2'; then
  stock_copies+=(/etc/modprobe.d/hid_apple.conf)
fi

if ((${#stock_copies[@]} > 0)); then
  sudo rm -f "${stock_copies[@]}"

  if [[ -d /run/systemd/system ]]; then
    sudo systemctl daemon-reload
  fi
fi

# Earlier versions appended this line to /etc/sysctl.conf, behind the 99-sysctl.conf link.
if grep -qsxF 'net.ipv4.tcp_mtu_probing=1' /etc/sysctl.d/99-sysctl.conf; then
  sudo sed -i --follow-symlinks '/^net\.ipv4\.tcp_mtu_probing=1$/d' /etc/sysctl.d/99-sysctl.conf
fi

# Firefox now reads the same policies from /etc/firefox/policies.
legacy_policies=/usr/lib/firefox/distribution/policies.json
if [[ -f $legacy_policies ]] && cmp -s "$legacy_policies" /etc/firefox/policies/policies.json; then
  sudo rm -f "$legacy_policies"
fi

# The apt pin of omakub-settings keeps snapd away instead of a hold.
if apt-mark showhold 2>/dev/null | grep -qx snapd; then
  # apt-mark cannot unhold a package the pin leaves without a candidate.
  echo "snapd deinstall" | sudo dpkg --set-selections
fi
