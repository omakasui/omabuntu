echo "Rewrite the third-party apt sources in deb822, with checked keys and vendor pins"

# Earlier versions wrote one-line .list files, keys in /usr/share/keyrings or
# trusted.gpg.d, and PPAs through add-apt-repository. Each definition lists those
# files in its Replaces field: a source with one of them still there is rewritten.
legacy_sources() {
  local definition
  local name
  local patterns
  local pattern
  local file

  for definition in "$OMAKUB_PATH"/default/apt-sources/*.sources; do
    name=$(basename "$definition" .sources)
    read -ra patterns <<<"$(sed -n 's/^# Replaces: //p' "$definition")"

    for pattern in "${patterns[@]}"; do
      # The patterns are globs, such as PPA files named after the release.
      for file in $pattern; do
        if [[ -e $file && $file != "/etc/apt/sources.list.d/$name.sources" ]]; then
          echo "$name"
          continue 3
        fi
      done
    done
  done
}

mapfile -t names < <(legacy_sources)

if ((${#names[@]} == 0)); then
  exit 0
fi

unchecked=()

for name in "${names[@]}"; do
  if ! omakub-apt-source-add "$name"; then
    unchecked+=("$name")
  fi
done

omakub-apt update || true

# A vendor key that cannot be fetched or checked leaves that source as it was:
# the migration runs again at the next update.
if ((${#unchecked[@]} > 0)); then
  echo -e "\e[33mKept the old apt source of ${unchecked[*]}: its key could not be checked.\e[0m"
  exit 75
fi
