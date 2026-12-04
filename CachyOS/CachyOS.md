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
# Applications
## Cider Repo
```
curl -s https://repo.cider.sh/ARCH-GPG-KEY | sudo pacman-key --add -
sudo pacman-key --lsign-key A0CD6B993438E22634450CDD2A236C3F42A61682
echo '[cidercollective]' | sudo tee -a /etc/pacman.conf
echo 'SigLevel = Required TrustedOnly' | sudo tee -a /etc/pacman.conf
echo 'Server = https://repo.cider.sh/arch' | sudo tee -a /etc/pacman.conf
sudo pacman -Syu cider
```
## Yay
```
sudo pacman -S yay
```
## Install packages
```
yay -S --needed 1password bazaar bup cava claude-desktop cmake darkly discord dolphin-plugins dysk epic-games-launcher-bin extra-cmake-modules ffmpeg flatpak git go jre-openjdk klassy kup kwin-effects-better-blur-dx mission-center npm ntfs-3g ntfsprogs okular openrgb proton-vpn-gtk-app qbittorrent qdiskinfo terminus-font ttf-noto-nerd visual-studio-code-bin vlc
```
## Flatpak
```
flatpak install flathub com.rafaelmardojai.Blanket io.github.maniacx.BudsLink io.github.wartybix.Constrict com.github.huluti.Curtail com.github.tchx84.Flatseal com.github.tenderowl.frog it.mijorus.gearlever com.makemkv.MakeMKV io.github.alainm23.planify org.vinegarhq.Sober org.waywallen.waywallen app.zen_browser.zen org.blender.Blender org.gimp.GIMP fr.handbrake.ghb io.gitlab.adhami3310.Impression com.obsproject.Studio md.obsidian.Obsidian org.onlyoffice.desktopeditors org.prismlauncher.PrismLauncher com.vysp3r.ProtonPlus org.raspberrypi.rpi-imager org.mozilla.thunderbird org.gnome.gitlab.YaLTeR.VideoTrimmer us.zoom.Zoom io.github.amit9838.mousam
```
## Calibre
```
sudo -v && wget -nv -O- https://download.calibre-ebook.com/linux-installer.sh | sudo sh /dev/stdin
```
## Hardware Acceleration Scripts
```
wget -P ~/.config https://raw.githubusercontent.com/badams700/linux-setup/main/Files/chrome-flags.conf
wget -P ~/Desktop https://raw.githubusercontent.com/badams700/linux-setup/main/Files/steam_dev.cfg
```
## Fastfetch
```
mkdir ~/.config/fastfetch
wget -P ~/.config/fastfetch https://raw.githubusercontent.com/badams700/linux-setup/main/Files/config.jsonc
```
## TTY Font
```
echo 'FONT=ter-132b' | sudo tee -a /etc/vconsole.conf
```
## Orchis Theme
```
cd ~/Projects
git clone https://github.com/badams700/Orchis-kde
cd Orchis-kde/
./install.sh
```
## Window Blur
```
cd ~/Projects
wget https://raw.githubusercontent.com/badams700/linux-setup/main/Files/blur.kwinrule
```
## Papirus Icons
```
wget -qO- https://git.io/papirus-icon-theme-install | sh
```
```
wget -qO- https://git.io/papirus-folders-install | sh
```
```
papirus-folders -C palebrown --theme Papirus-Dark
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
