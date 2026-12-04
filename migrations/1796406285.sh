echo "Fix the Ghostty font"

# Up to 1.5.3 the Ghostty config named a font family that doesn't exist.
ghostty_config="$HOME/.config/ghostty/config"

if [[ -f $ghostty_config ]]; then
  sed -i 's/^font-family = "Cascadia Mono Nerd Font"$/font-family = "CaskaydiaMono Nerd Font"/' "$ghostty_config"
fi
