echo "Take the Docker settings from omakub-docker"

if ! omakub-pkg-present docker-ce; then
  exit 0
fi

set -e

if ! omakub-pkg-present omakub-docker; then
  # On its first install omakub-docker starts Docker from its socket instead of at
  # boot. A docker.service enabled before stays enabled: containers with a restart
  # policy keep starting at boot.
  service_was_enabled=false
  if systemctl is-enabled --quiet docker.service 2>/dev/null; then
    service_was_enabled=true
  fi

  # --force-confold keeps a daemon.json the user changed; an unchanged one is the
  # same file the package ships. Its recommends are already installed.
  omakub-apt -y --no-install-recommends \
    -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold \
    install omakub-docker

  if [[ $service_was_enabled == true ]]; then
    sudo systemctl enable docker.service >/dev/null 2>&1 || true
  fi
fi

# Earlier versions opened the stub listener for containers in this drop-in;
# omakub-docker ships the same setting as 20-omakub-docker-dns.conf.
legacy_dns_dropin=/etc/systemd/resolved.conf.d/20-docker-dns.conf
legacy_dns_settings=$(grep -vE '^[[:space:]]*(#|$)' "$legacy_dns_dropin" 2>/dev/null || true)

if [[ $legacy_dns_settings == $'[Resolve]\nDNSStubListenerExtra=172.17.0.1' ]]; then
  sudo rm -f "$legacy_dns_dropin"

  if systemctl is-active --quiet systemd-resolved; then
    sudo systemctl restart systemd-resolved
  fi
fi
