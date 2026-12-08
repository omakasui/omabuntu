echo "Raise the open-file limit, which systemd ignored"

# systemd has no DefaultLimitNOFILESoft key: the limit stayed at 1024.
# Only the files this setup wrote, unchanged, are replaced.
for file in /etc/systemd/system.conf.d/99-omakub-nofile.conf /etc/systemd/user.conf.d/99-omakub-nofile.conf; do
  if [[ $(grep -vE '^[[:space:]]*(#|$)' "$file" 2>/dev/null) == $'[Manager]\nDefaultLimitNOFILESoft=65536' ]]; then
    printf '[Manager]\nDefaultLimitNOFILE=65536:524288\n' | sudo tee "$file" >/dev/null
    omakub-state set reboot-required
  fi
done
