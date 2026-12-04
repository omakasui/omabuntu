omakub-apt-source-add docker || exit 1

sudo apt-get update

# Remove any conflicting packages that may interfere with Docker installation
omakub-pkg-drop docker.io docker-compose docker-doc docker-buildx podman-docker containerd runc
# Install Docker packages
omakub-pkg-add docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin docker-ce-rootless-extras

# ufw-docker depends on docker.io | docker-ce: installed after docker-ce, apt
# does not pull docker.io, whose buildx clashes with docker-buildx-plugin.
omakub-pkg-add ufw-docker

# Daemon settings, container DNS and start on demand; no docker group (see omakub-sudo-docker)
omakub-pkg-add omakub-docker
