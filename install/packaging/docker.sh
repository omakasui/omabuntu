# Docker's own packages replace these: installed together, apt refuses or mixes them.
omakub-pkg-drop docker.io docker-compose docker-doc docker-buildx podman-docker containerd runc

# docker-ce first, so the docker-ce | docker.io dependency of omakub-docker and
# ufw-docker never picks docker.io, which clashes with buildx. omakub-docker
# recommends buildx, compose, lazydocker and ufw-docker, and holds the daemon
# settings; no docker group (see omakub-sudo-docker).
omakub-pkg-add docker-ce docker-ce-cli containerd.io
omakub-pkg-add omakub-docker
