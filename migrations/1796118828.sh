echo "Restore the default terminal for xdg-terminal-exec"

# Migration 1762334713 removed the terminal lists, then failed to write the new one.
if [[ ! -f ~/.config/ubuntu-xdg-terminals.list && ! -f ~/.config/xdg-terminals.list ]]; then
  for terminal in alacritty ghostty kitty; do
    if omakub-cmd-present "$terminal"; then
      omakub-default-terminal "$terminal"
      break
    fi
  done
fi
