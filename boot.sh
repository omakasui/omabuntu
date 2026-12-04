#!/bin/bash

set -o pipefail

ascii_art='
 ▄██████▄    ▄▄▄▄███▄▄▄▄      ▄████████ ▀█████████▄  ███    █▄  ███▄▄▄▄       ███     ███    █▄
███    ███ ▄██▀▀▀███▀▀▀██▄   ███    ███   ███    ███ ███    ███ ███▀▀▀██▄ ▀█████████▄ ███    ███
███    ███ ███   ███   ███   ███    ███   ███    ███ ███    ███ ███   ███    ▀███▀▀██ ███    ███
███    ███ ███   ███   ███   ███    ███  ▄███▄▄▄██▀  ███    ███ ███   ███     ███   ▀ ███    ███
███    ███ ███   ███   ███ ▀███████████ ▀▀███▀▀▀██▄  ███    ███ ███   ███     ███     ███    ███
███    ███ ███   ███   ███   ███    ███   ███    ██▄ ███    ███ ███   ███     ███     ███    ███
███    ███ ███   ███   ███   ███    ███   ███    ███ ███    ███ ███   ███     ███     ███    ███
 ▀██████▀   ▀█   ███   █▀    ███    █▀  ▄█████████▀  ████████▀   ▀█   █▀     ▄████▀   ████████▀
'
clear
echo -e "\n$ascii_art\n"

# Right after a boot unattended-upgrades can hold the package lock for minutes:
# apt waits for it, silently with its output hidden.
echo "Installing git: this waits if the system is still installing updates..."
sudo apt-get -o DPkg::Lock::Timeout=600 update >/dev/null
sudo apt-get -o DPkg::Lock::Timeout=600 install -y git >/dev/null

# Use custom repo if specified, otherwise use default
OMAKUB_REPO="${OMAKUB_REPO:-omakasui/omabuntu}"

# Use custom brand if specified, otherwise use default
OMAKUB_BRAND="${OMAKUB_BRAND:-Omabuntu}"

echo -e "\nCloning $OMAKUB_BRAND from: https://github.com/${OMAKUB_REPO}.git"
rm -rf ~/.local/share/omakub
git clone https://github.com/$OMAKUB_REPO.git ~/.local/share/omakub >/dev/null

# Use custom branch if instructed, otherwise default to main
OMAKUB_REF="${OMAKUB_REF:-main}"
echo -e "\e[32mUsing branch: $OMAKUB_REF\e[0m"
cd ~/.local/share/omakub
git fetch origin "${OMAKUB_REF}" && git checkout "${OMAKUB_REF}"
cd -

# Set channel based on branch: dev and the release candidate (rc) use the dev
# packages, everything else uses stable. OMAKUB_CHANNEL set by the caller wins,
# e.g. to test another branch against dev packages.
if [[ -n ${OMAKUB_CHANNEL:-} ]]; then
  export OMAKUB_CHANNEL
elif [[ $OMAKUB_REF == "dev" || $OMAKUB_REF == "rc" ]]; then
  export OMAKUB_CHANNEL=dev
else
  export OMAKUB_CHANNEL=stable
fi

echo -e "\nInstallation starting..."
source ~/.local/share/omakub/install.sh
