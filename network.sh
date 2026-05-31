# Ensure iwd service will be started (if iwd is installed)
if [[ -f /usr/lib/systemd/system/iwd.service ]]; then
  sudo systemctl enable iwd.service
fi

# Prevent systemd-networkd-wait-online timeout on boot
sudo systemctl disable systemd-networkd-wait-online.service
sudo systemctl mask systemd-networkd-wait-online.service
