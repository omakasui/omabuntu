omakub-apt-source-add docker || exit 1

sudo apt-get update

omakub-pkg-add docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin docker-ce-rootless-extras

# Daemon settings, container DNS and start on demand; no docker group (see omakub-sudo-docker)
omakub-pkg-add omakub-docker
