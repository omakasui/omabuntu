# Favorite apps for dock
apps=(
	"chromium.desktop"
	"Alacritty.desktop"
	"nvim.desktop"
	"code.desktop"
	"WhatsApp.desktop"
	"spotify.desktop"
	"pinta.desktop"
	"com.github.PintaProject.Pinta.desktop"
	"Docker.desktop"
	"org.gnome.Settings.desktop"
	"org.gnome.Nautilus.desktop"
	"localsend_app.desktop"
)

installed_apps=()

desktop_dirs=(
	"/var/lib/flatpak/exports/share/applications"
	"/usr/share/applications"
	"/usr/local/share/applications"
	"$HOME/.local/share/applications"
)

for app in "${apps[@]}"; do
	for dir in "${desktop_dirs[@]}"; do
		if [[ -f $dir/$app ]]; then
			installed_apps+=("$app")
			break
		fi
	done
done

favorites_list=$(printf "'%s'," "${installed_apps[@]}")
favorites_list="[${favorites_list%,}]"

gsettings set org.gnome.shell favorite-apps "$favorites_list"
