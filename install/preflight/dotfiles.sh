# Asked up front, so the rest of the install runs unattended. OMAKUB_DOTFILES
# skips the question: all, none, or a comma-separated list of apps.
# The list mirrors /usr/share/omakub-configs/apps, not installed yet at this point.
if [[ -z ${OMAKUB_DOTFILES:-} ]]; then
  dotfiles_all="Use the Omabuntu configs (recommended)"
  dotfiles_some="Only for some apps"
  dotfiles_none="None: I manage my dotfiles"

  case "$(gum choose --header "Omabuntu configs: thin files in home that include the defaults" "$dotfiles_all" "$dotfiles_some" "$dotfiles_none")" in
  "$dotfiles_some")
    OMAKUB_DOTFILES=$(gum choose --no-limit --header "Apps that get the Omabuntu configs (space to select)" \
      bash alacritty kitty tmux git xcompose starship opencode fastfetch btop ghostty imv zellij | paste -sd ,)
    OMAKUB_DOTFILES="${OMAKUB_DOTFILES:-none}"
    ;;
  "$dotfiles_none") OMAKUB_DOTFILES=none ;;
  *) OMAKUB_DOTFILES=all ;;
  esac

  unset dotfiles_all dotfiles_some dotfiles_none
fi

export OMAKUB_DOTFILES
