# The package, not the command: Debian keeps /usr/sbin out of the users' PATH.
if omakub-pkg-present ufw; then
  # Allow nothing in, everything out
  sudo ufw default deny incoming
  sudo ufw default allow outgoing

  # Allow ports for LocalSend
  sudo ufw allow 53317/udp
  sudo ufw allow 53317/tcp

  if omakub-cmd-present docker; then
    # Allow Docker containers to use DNS on host
    sudo ufw allow in proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment 'allow-docker-dns'
  fi

  sudo ufw --force enable
  sudo systemctl enable ufw

  if omakub-cmd-present ufw-docker; then
    # Turn on Docker protections
    sudo ufw-docker install
    sudo ufw reload
  fi
fi
