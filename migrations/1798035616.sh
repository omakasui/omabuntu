echo "Let the launcher search files"

# Elephant searches files with fd, which Debian and Ubuntu install as fdfind.
if omakub-cmd-missing fd; then
  mkdir -p ~/.local/bin
  ln -snf /usr/bin/fdfind ~/.local/bin/fd
fi
