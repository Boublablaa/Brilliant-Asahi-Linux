#!/usr/bin/env bash
set -e

echo "==> Adding third-party repositories (VSCodium)..."
if [ -f ~/dotfiles/repos/vscodium.repo ]; then
    sudo rpmkeys --import https://gitlab.com
    sudo cp -f ~/dotfiles/repos/vscodium.repo /etc/yum.repos.d/vscodium.repo
fi

echo "==> Installing all saved packages..."
sudo dnf install -y --skip-unavailable $(cat ~/dotfiles/packages.txt)

echo "==> Deploying configs, scripts, and web-app shortcuts..."
mkdir -p ~/.config/VSCodium/User ~/.local/bin ~/.local/share/applications ~/Pictures/wallpapers

cp -rf ~/dotfiles/.config/* ~/.config/
cp -rf ~/dotfiles/.local/bin/* ~/.local/bin/
cp -rf ~/dotfiles/.local/share/applications/* ~/.local/share/applications/ 2>/dev/null || true
cp -f ~/dotfiles/.bashrc ~/.bashrc
chmod +x ~/.local/bin/*

# Fallback wallpaper symlink so Sway never throws a missing file error
ln -sf /usr/share/backgrounds/sway/Sway_Wallpaper_Blue_1920x1080.png ~/.current_wallpaper

# Apply Firefox dark-glass theme if a profile exists
PROFILE_DIR=$(find ~/.config/mozilla/firefox ~/.mozilla/firefox -maxdepth 1 -name "*.default*" 2>/dev/null | head -n 1)
if [ -n "$PROFILE_DIR" ] && [ -f ~/dotfiles/firefox/userChrome.css ]; then
    mkdir -p "$PROFILE_DIR/chrome"
    cp -f ~/dotfiles/firefox/userChrome.css "$PROFILE_DIR/chrome/userChrome.css"
    cp -f ~/dotfiles/firefox/user.js "$PROFILE_DIR/user.js"
fi

sudo systemctl enable --now bluetooth power-profiles-daemon 2>/dev/null || true
echo "options hid_apple fnmode=1" | sudo tee /etc/modprobe.d/hid_apple.conf >/dev/null

echo "==> Setup complete! Reload Sway ($mod+Shift+c) or reboot."
