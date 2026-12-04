# Chromium from the XtraDeb PPA, pinned above the snap transition package of Ubuntu.
omakub-apt-source-add xtradeb || exit 1

omakub-apt update
omakub-pkg-add chromium
