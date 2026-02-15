sleep 1
# Stop the services using systemd
systemctl --user stop xdg-desktop-portal-hyprland
systemctl --user stop xdg-desktop-portal-gtk
systemctl --user stop xdg-desktop-portal

# Kill any remaining processes just in case
killall -9 xdg-desktop-portal-hyprland || true
killall -9 xdg-desktop-portal-gtk || true
killall -9 xdg-desktop-portal || true

sleep 1

# Start them back up
systemctl --user start xdg-desktop-portal-hyprland
systemctl --user start xdg-desktop-portal-gtk
systemctl --user start xdg-desktop-portal
