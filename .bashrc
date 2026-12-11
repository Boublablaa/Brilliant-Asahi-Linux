# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
export MOZ_ENABLE_WAYLAND=1


# Snapshot all installed apps & configs into ~/dotfiles
sync-rice() {
    dnf repoquery --userinstalled --qf "%{name}" > ~/dotfiles/packages.txt
    cp -rf ~/.config/sway ~/.config/waybar ~/.config/foot ~/.config/fuzzel ~/.config/swaylock ~/dotfiles/.config/
    [ -f ~/.config/codium-flags.conf ] && cp -f ~/.config/codium-flags.conf ~/dotfiles/.config/
    [ -f ~/.config/VSCodium/User/settings.json ] && cp -f ~/.config/VSCodium/User/settings.json ~/dotfiles/.config/VSCodium/User/
    cp -rf ~/.local/bin/* ~/dotfiles/.local/bin/
    cp -rf ~/.local/share/applications/*.desktop ~/dotfiles/.local/share/applications/ 2>/dev/null || true
    cp -f ~/.bashrc ~/dotfiles/.bashrc
    PROFILE_DIR=$(find ~/.config/mozilla/firefox ~/.mozilla/firefox -maxdepth 1 -name "*.default*" 2>/dev/null | head -n 1)
    [ -n "$PROFILE_DIR" ] && [ -f "$PROFILE_DIR/chrome/userChrome.css" ] && cp -f "$PROFILE_DIR/chrome/userChrome.css" ~/dotfiles/firefox/userChrome.css
    echo "All configs, apps, Firefox CSS, and shortcuts synced to ~/dotfiles!"
}
