# Chromium from the XtraDeb PPA, pinned above the snap transition package of Ubuntu.
omakub-apt-source-add xtradeb || exit 1

sudo apt-get update
omakub-pkg-add chromium
