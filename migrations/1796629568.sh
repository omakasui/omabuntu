echo "Stop root from running files any user can change"

# 1.x restarted Walker after every apt run with a script from the user's checkout, as root.
sudo rm -f /etc/apt/apt.conf.d/99restart-walker

# The 1.x first run removes this rule when it finishes: keep it while one is pending.
if [[ ! -f $HOME/.local/state/omakub/first-run.mode ]]; then
  sudo rm -f /etc/sudoers.d/first-run
fi

# 1.x made the browser policy folders writable by every user. Policies belong to root.
for dir in /etc/opt/chrome/policies/managed /etc/opt/edge/policies/managed /etc/brave/policies/managed /usr/lib/firefox/distribution /opt/zen-browser/distribution; do
  if [[ -d $dir ]]; then
    sudo chmod go-w "$dir"
    sudo find "$dir" -maxdepth 1 -type f ! -user root -exec chown root:root {} +
    sudo find "$dir" -maxdepth 1 -type f -perm /go+w -exec chmod go-w {} +
  fi
done
