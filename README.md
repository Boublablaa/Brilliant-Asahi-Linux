# Asahi Linux Minimal Sway Setup (MacBook Air M1)

Personal dotfiles and bootstrap installer for turning a blank **Fedora Asahi Remix Minimal** install on a **MacBook Air M1** into a lightweight, low-RAM (`~350–450 MB` idle) translucent dark-glass Wayland desktop.

## What's Included
- **Window Manager:** `sway` (1.5x Retina scaling, clean gaps, Apple `fnmode=1` media keys, `swayidle` + `swaylock` lid lock)
- **Status Bar:** `waybar` (floating monochrome glass modules with interactive Fuzzel popups for Wi-Fi, Bluetooth, Battery/Brightness/Power Profiles, Calendar, and Volume OSD)
- **Terminal & Launcher:** `foot` (82% dark-glass opacity, JetBrains Mono) & `fuzzel`
- **Apps & Shortcuts:** `firefox` (native Wayland, borderless dark `userChrome.css`, auto tab unloading), `VSCodium` (translucent dark-glass theme), terminal file manager (`nnn` / `ranger`), and web app shortcuts (Gemini, YouTube, Discord)

---

## Fresh Install Guide (Blank Minimal Asahi -> Full Setup)

### 1. Connect to Wi-Fi & Install Git
On a brand-new minimal install (TTY or fresh Sway session), connect to Wi-Fi and install `git`:
```bash
nmcli device wifi connect "YOUR_WIFI_NAME" password "YOUR_WIFI_PASSWORD"
sudo dnf install -y git
```

### 2. Clone & Run the Installer
Clone this repo into `~/dotfiles` and run `install.sh` (replace `YOUR_USERNAME` with your GitHub username):
```bash
git clone https://github.com ~/dotfiles
chmod +x ~/dotfiles/install.sh
~/dotfiles/install.sh
```

### 3. Apply Firefox Theme (One-Time Step)
Firefox only creates its profile folder after its first launch:
1. Open **Firefox** once, uncheck **Title Bar** in *Customize Toolbar*, and close it (`Ctrl+Q`).
2. Re-run `~/dotfiles/install.sh` so `userChrome.css` and `user.js` copy into your new profile.

### 4. Reboot
Reboot once so the Apple keyboard `fnmode=1` module setting and systemd services (`bluetooth`, `power-profiles-daemon`) load cleanly:
```bash
sudo reboot
```

---

## Keybinds & Quick Controls
- **`Cmd + Enter`**: Open `foot` terminal
- **`Cmd + D`**: Open `fuzzel` app launcher (also launches Gemini, YouTube, Discord, Bluetooth)
- **`Cmd + Shift + F`**: Open terminal file manager
- **`Cmd + Shift + W`**: Wallpaper switcher (drop images into `~/Pictures/wallpapers/`)
- **`Cmd + Escape`**: Lock screen (`swaylock`)
- **`Cmd + Shift + C`**: Reload Sway config
- **Waybar Top Bar**:
  - **Left (Workspaces)**: Click or `Cmd + 1..9` to switch tabs
  - **Center (Clock)**: Click for interactive calendar (`←` / `→` arrows change months)
  - **Right (Wi-Fi / Bluetooth / Battery)**: Click any icon for its Fuzzel menu; two-finger scroll over Battery to adjust brightness

---

## Updating Your Backup Later
Whenever you install new packages or tweak configs on your current machine, run:
```bash
sync-rice
cd ~/dotfiles && git add . && git commit -m "Update rice" && git push
```
