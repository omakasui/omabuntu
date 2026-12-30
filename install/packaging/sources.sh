# Third-party sources first, so a single update covers them all.
. /etc/os-release

sources=(docker mise)

# Ubuntu ships Chromium as a snap: the XtraDeb PPA has the deb.
if [[ $ID == "ubuntu" ]]; then
  sources+=(xtradeb)
fi

for source in "${sources[@]}"; do
  omakub-apt-source-add "$source" || exit 1
done

omakub-apt update
