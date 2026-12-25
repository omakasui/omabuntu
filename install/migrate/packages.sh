packages=(
  google-chrome-stable
  tldr
  ulauncher
)

omakub-pkg-drop "${packages[@]}"

# Omakub's Pinta is a Flatpak, Omabuntu's a package: with both, the dock shows it twice.
# Its runtimes go too, unless another app needs them.
if flatpak info --system com.github.PintaProject.Pinta &>/dev/null; then
  sudo flatpak uninstall --system -y --noninteractive com.github.PintaProject.Pinta
  sudo flatpak uninstall --system -y --noninteractive --unused
fi
