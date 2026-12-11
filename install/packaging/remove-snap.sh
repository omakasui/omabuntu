# Remove snap packages if they exist
remove_snaps() {
    local max_attempts=5
    local attempt=0

    while (( attempt < max_attempts )); do
        local snap_pkgs=$(snap list 2>/dev/null | awk 'NR>1 && $1!="snapd" {print $1}')

        if [[ -z $snap_pkgs ]]; then
            snap_pkgs=$(snap list 2>/dev/null | awk 'NR>1 && $1=="snapd" {print $1}')
        fi

        if [[ -z $snap_pkgs ]]; then
            break
        fi

        for pkg in $snap_pkgs; do
            sudo snap remove --purge "$pkg" 2>/dev/null || true
        done

        ((attempt++))
        # Lets snapd settle.
        sleep 1
    done
}

if command -v snap >/dev/null 2>&1; then
    remove_snaps >/dev/null

    # Remove snapd and gnome-software-plugin-snap
    omakub-apt remove --purge snapd gnome-software-plugin-snap -y >/dev/null 2>&1
    omakub-apt clean
    sudo rm -rf /var/cache/snapd/ /var/lib/snapd/ /var/snap/ /snap /etc/snap >/dev/null 2>&1
    rm -rf ~/snap >/dev/null 2>&1
fi

# The apt pin in omakub-settings keeps snapd from coming back.
