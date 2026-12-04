# Time
```
timedatectl set-local-rtc 1
```
# Snapshots
```
sudo pacman -S cachyos-snapper-support btrfs-assistant
```
Configure and take a base snapshot.
# Bootloader Configuration (systemd-boot)
## Edit /boot/loader/loader.conf
```
sudo vim /boot/loader/loader.conf
```
```
default linux-cachyos.conf
timeout 0
console-mode max
```
## Run Secure Boot setup through eac-setup
```
sudo eac-setup
```
## Reboot to firmware and enable Secure Boot
```
systemctl reboot --firmware-setup
```
## Check EAC v2 
```
sudo eac-setup boot
```
```
sudo eac-status
```
## CachyOS Recovery
```
sudo pacman -S cachyos-recovery
```
## Configuration
```
cd ~/Projects
sudo wget https://raw.githubusercontent.com/badams700/linux-setup/main/CachyOS/config.sh
chmod +x config.sh
./config.sh
```
## Install from KDE Widgets
- CatWalk
- Plasmusic Toolbar
- KDE Control Station
- Simple Separator
- Window Title Reborn
- Plasma Audio Visualizer
- Panel Colorizer
- HDR Toggle
