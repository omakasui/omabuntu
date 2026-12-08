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

# unattended-upgrades can hold the package lock for minutes after boot.
echo "Installing git: this waits if the system is still installing updates..."
sudo apt-get -o DPkg::Lock::Timeout=600 update >/dev/null
sudo apt-get -o DPkg::Lock::Timeout=600 install -y git >/dev/null

if ! command -v git &>/dev/null; then
  echo -e "\e[31mgit could not be installed: check that APT can install packages (sudo apt-get install git).\e[0m"
  exit 1
fi

# Use custom repo if specified, otherwise use default
OMAKUB_REPO="${OMAKUB_REPO:-omakasui/omabuntu}"

# Use custom brand if specified, otherwise use default
OMAKUB_BRAND="${OMAKUB_BRAND:-Omabuntu}"

echo -e "\nCloning $OMAKUB_BRAND from: https://github.com/${OMAKUB_REPO}.git"
rm -rf ~/.local/share/omakub
if ! git clone https://github.com/$OMAKUB_REPO.git ~/.local/share/omakub >/dev/null; then
  echo -e "\e[31mCould not clone https://github.com/${OMAKUB_REPO}.git\e[0m"
  exit 1
fi

# Use custom branch if instructed, otherwise default to main
OMAKUB_REF="${OMAKUB_REF:-main}"
echo -e "\e[32mUsing branch: $OMAKUB_REF\e[0m"
cd ~/.local/share/omakub
if ! git fetch origin "${OMAKUB_REF}" || ! git checkout "${OMAKUB_REF}"; then
  echo -e "\e[31mBranch ${OMAKUB_REF} not found in ${OMAKUB_REPO}\e[0m"
  exit 1
fi
cd -

# Set channel based on branch: dev and the release candidate (rc) use the dev
# packages, everything else uses stable.
if [[ $OMAKUB_REF == "dev" || $OMAKUB_REF == "rc" ]]; then
  export OMAKUB_CHANNEL=dev
else
  export OMAKUB_CHANNEL=stable
fi

echo -e "\nInstallation starting..."
source ~/.local/share/omakub/install.sh
