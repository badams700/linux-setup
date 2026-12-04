#!/bin/bash 

echo "Installing Cider..."
sleep 3

curl -s https://repo.cider.sh/ARCH-GPG-KEY | sudo pacman-key --add -
sudo pacman-key --lsign-key A0CD6B993438E22634450CDD2A236C3F42A61682
echo '[cidercollective]' | sudo tee -a /etc/pacman.conf
echo 'SigLevel = Required TrustedOnly' | sudo tee -a /etc/pacman.conf
echo 'Server = https://repo.cider.sh/arch' | sudo tee -a /etc/pacman.conf
sudo pacman -Syu --noconfirm cider

echo "Installing Yay..."
sleep 3

sudo pacman -S --noconfirm yay

echo "Installing Packages via Pacman..."
sleep 3

yay -S --needed --noconfirm 1password bazaar bup cava claude-desktop cmake darkly discord dolphin-plugins dysk epic-games-launcher-bin extra-cmake-modules ffmpeg flatpak git go jre-openjdk klassy kup kwin-effects-better-blur-dx mission-center npm ntfs-3g ntfsprogs okular openrgb proton-vpn-gtk-app qbittorrent qdiskinfo terminus-font ttf-noto-nerd visual-studio-code-bin vlc

echo "Installing Flatpak packages..."
sleep 3

flatpak install -y flathub com.rafaelmardojai.Blanket io.github.maniacx.BudsLink io.github.wartybix.Constrict com.github.huluti.Curtail com.github.tchx84.Flatseal com.github.tenderowl.frog it.mijorus.gearlever com.makemkv.MakeMKV io.github.alainm23.planify org.vinegarhq.Sober org.waywallen.waywallen app.zen_browser.zen org.blender.Blender org.gimp.GIMP fr.handbrake.ghb io.gitlab.adhami3310.Impression com.obsproject.Studio md.obsidian.Obsidian org.onlyoffice.desktopeditors org.prismlauncher.PrismLauncher com.vysp3r.ProtonPlus org.raspberrypi.rpi-imager org.mozilla.thunderbird org.gnome.gitlab.YaLTeR.VideoTrimmer us.zoom.Zoom io.github.amit9838.mousam

echo "Installing Calibre..."
sleep 3

sudo -v && wget -nv -O- https://download.calibre-ebook.com/linux-installer.sh | sudo sh /dev/stdin

echo "Downloading Hardware Acceleration and Customization Scripts..."
sleep 3

wget -P ~/.config https://raw.githubusercontent.com/badams700/linux-setup/main/Files/chrome-flags.conf
wget -P ~/Desktop https://raw.githubusercontent.com/badams700/linux-setup/main/Files/steam_dev.cfg
mkdir ~/.config/fastfetch
wget -P ~/.config/fastfetch https://raw.githubusercontent.com/badams700/linux-setup/main/Files/config.jsonc
echo 'FONT=ter-132b' | sudo tee -a /etc/vconsole.conf
cd ~/Projects
wget https://raw.githubusercontent.com/badams700/linux-setup/main/Files/blur.kwinrule

echo "Installing Orchis theme and Papirus icons..."
sleep 3

cd ~/Projects
git clone https://github.com/badams700/Orchis-kde
cd Orchis-kde/
./install.sh
wget -qO- https://git.io/papirus-icon-theme-install | sh
wget -qO- https://git.io/papirus-folders-install | sh
papirus-folders -C palebrown --theme Papirus-Dark

echo "Complete!"
