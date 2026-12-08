# Raise the file descriptor limit from systemd's default of 1024 to 65536, up
# to 524288, so dev tools (VS Code, Docker, dev servers, databases) get the
# headroom they need. systemd reads DefaultLimitNOFILE as soft:hard.
sudo mkdir -p /etc/systemd/system.conf.d /etc/systemd/user.conf.d

sudo tee /etc/systemd/system.conf.d/99-omakub-nofile.conf >/dev/null <<'EOF'
[Manager]
DefaultLimitNOFILE=65536:524288
EOF

sudo cp /etc/systemd/system.conf.d/99-omakub-nofile.conf \
        /etc/systemd/user.conf.d/99-omakub-nofile.conf
