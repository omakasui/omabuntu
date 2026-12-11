echo "Point GNOME shortcuts at the renamed Omabuntu commands"

# Old name, new name. The old names are gone: a shortcut or hook still using one fails.
RENAMES=(
  "omakub-install-vscode|omakub-install-editor vscode"
  "omakub-install-doom-emacs|omakub-install-editor emacs"
  "omakub-install-ollama|omakub-install-ai-ollama"
  "omakub-remove-ollama|omakub-remove-ai-ollama"
  "omakub-setup-sudoless-docker|omakub-setup-security-sudoless-docker"
  "omakub-remove-sudoless-docker|omakub-remove-security-sudoless-docker"
  "omakub-restart-pipewire|omakub-restart-audio"
  "omakub-brightness-apple-display|omakub-brightness-display-apple"
  "omakub-dev-benchmark|omakub-dev-benchmark-cli"
  "omakub-setup-dns|omakub-dns"
  "omakub-system-logout|omakub-system logout"
  "omakub-system-reboot|omakub-system reboot"
  "omakub-system-shutdown|omakub-system shutdown"
  "omakub-plymouth-set-by-theme|omakub-theme-set-splash"
)

# A whole command name only: omakub-dev-benchmark must not match omakub-dev-benchmark-cli.
rename_commands() {
  local text="$1"
  local rename=""
  local old=""
  local new=""

  for rename in "${RENAMES[@]}"; do
    old=${rename%%|*}
    new=${rename#*|}
    text=$(sed -E "s/(^|[^a-z0-9-])$old([^a-z0-9-]|\$)/\\1$new\\2/g" <<<"$text")
  done

  echo "$text"
}

uses_old_name() {
  local file="$1"
  local rename=""

  for rename in "${RENAMES[@]}"; do
    # Comments don't count: the shipped menu extension shows old names in examples.
    if grep -vE '^[[:space:]]*#' "$file" | grep -qE "(^|[^a-z0-9-])${rename%%|*}([^a-z0-9-]|\$)"; then
      return 0
    fi
  done

  return 1
}

KEYBINDINGS_KEY=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings

if command -v dconf >/dev/null 2>&1; then
  for path in $(dconf read "$KEYBINDINGS_KEY" | grep -oE "'[^']+'" | tr -d "'"); do
    command=$(dconf read "${path}command")
    [[ -n $command ]] || continue

    renamed=$(rename_commands "$command")
    if [[ $renamed != "$command" ]]; then
      dconf write "${path}command" "$renamed"
    fi
  done
fi

# Hooks and menu extensions are the user's own: named, not rewritten.
for file in "$HOME"/.config/omakub/hooks/* "$HOME"/.config/omakub/hooks/*.d/* "$HOME"/.config/omakub/extensions/*; do
  [[ -f $file && $file != *.sample ]] || continue

  if uses_old_name "$file"; then
    echo -e "\e[33m${file/#$HOME/\~} calls an Omabuntu command that was renamed: see omakub commands for the new name.\e[0m"
  fi
done
