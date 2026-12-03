# Thin files in home that include the omakub-configs defaults: files the user
# already has are never overwritten. OMAKUB_DOTFILES comes from the preflight.
case "${OMAKUB_DOTFILES:-all}" in
all) omakub dotfiles install ;;
none) omakub dotfiles install --none ;;
*) omakub dotfiles install --only "$OMAKUB_DOTFILES" ;;
esac
