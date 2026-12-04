# shellcheck shell=bash
# Shared by omakub-upgrade-to-2 and generate-defaults.sh. Sourced, never executed.
#
# A 1.x config counts as untouched when, after normalize_config, it matches one
# of the defaults Omabuntu ever shipped (the defaults file, one sha256 per
# version). Normalizing removes what 1.x commands wrote into the files: the
# font chosen with font-set and font-size-set, the variables of env-set, the
# git identity of the installer.

# Path in the checkout's history and path in home, per app. Read by the scripts
# that source this file.
# shellcheck disable=SC2034
declare -A UPGRADE_SOURCE=(
  [bash]=default/bashrc
  [alacritty]=config/alacritty/alacritty.toml
  [kitty]=config/kitty/kitty.conf
  [ghostty]=config/ghostty/config
  [tmux]=config/tmux/tmux.conf
  [git]=config/git/config
  [btop]=config/btop/btop.conf
  [imv]=config/imv/config
  [starship]=config/starship.toml
  [opencode]=config/opencode/opencode.json
  [fastfetch]=config/fastfetch/config.jsonc
  [environment]=config/environment.d/omakub.conf
  [terminals]=config/ubuntu-xdg-terminals.list
)

# shellcheck disable=SC2034
declare -A UPGRADE_TARGET=(
  [bash]=.bashrc
  [alacritty]=.config/alacritty/alacritty.toml
  [kitty]=.config/kitty/kitty.conf
  [ghostty]=.config/ghostty/config
  [tmux]=.config/tmux/tmux.conf
  [git]=.config/git/config
  [btop]=.config/btop/btop.conf
  [imv]=.config/imv/config
  [starship]=.config/starship.toml
  [opencode]=.config/opencode/opencode.json
  [fastfetch]=.config/fastfetch/config.jsonc
  [environment]=.config/environment.d/omakub.conf
  [terminals]=.config/ubuntu-xdg-terminals.list
)

UPGRADE_APPS=(bash alacritty kitty ghostty tmux git btop imv starship opencode fastfetch environment terminals)

# Launchers 1.x copied to ~/.local/share/applications, paths in the checkout's
# history. omakub-configs ships them in its XDG layer, which a home copy hides.
# shellcheck disable=SC2034
UPGRADE_LAUNCHERS=(
  applications/Alacritty.desktop
  applications/imv.desktop
  applications/mpv.desktop
  applications/nvim.desktop
  applications/typora.desktop
  applications/hidden/btop.desktop
  applications/hidden/display-im6.q16.desktop
  applications/hidden/display-im7.q16.desktop
  applications/hidden/htop.desktop
  applications/hidden/libreoffice-base.desktop
  applications/hidden/libreoffice-draw.desktop
  applications/hidden/libreoffice-math.desktop
  applications/hidden/libreoffice-startcenter.desktop
  applications/hidden/libreoffice-xsltfilter.desktop
  applications/hidden/org.flameshot.Flameshot.desktop
  applications/hidden/org.gnome.SystemMonitor.desktop
  applications/hidden/vim.desktop
)

# Reads a config on stdin, prints it without the parts 1.x commands changed,
# trailing spaces and the trailing blank lines. Font lines are replaced as
# greedily as 1.x font-set did, which also dropped the style of alacritty fonts.
normalize_config() {
  local app="$1"
  local edits=()

  case $app in
  alacritty) edits=(-e 's/family = ".*"/family = "FONT"/' -e 's/^size = .*/size = SIZE/') ;;
  kitty) edits=(-e 's/^font_family .*/font_family FONT/' -e 's/^font_size .*/font_size SIZE/') ;;
  ghostty) edits=(-e 's/^font-family = .*/font-family = FONT/' -e 's/^font-size = .*/font-size = SIZE/') ;;
  bash) edits=(-e '/^export \(EDITOR\|TERMINAL\)=/d') ;;
  git) edits=(-e '/^\[user\]$/d' -e '/^[[:space:]]*\(name\|email\) = /d') ;;
  *) edits=(-e '') ;;
  esac

  # $a\ ends the last line with a newline when the file lacks one.
  # shellcheck disable=SC1003
  sed "${edits[@]}" -e 's/[[:space:]]*$//' -e '$a\' | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}'
}

normalized_sha256() {
  local app="$1"

  normalize_config "$app" | sha256sum | cut -d ' ' -f 1
}
