#!/usr/bin/env bash
set -e

REPO="https://github.com/wesleyxfce/i3-rice.git"
TMP="$(mktemp -d)"

trap 'rm -rf "$TMP"' EXIT

echo "=================================="
echo " Installing JetBrains Mono Nerd"
echo "=================================="

sudo pacman -Syu --needed --noconfirm ttf-jetbrains-mono-nerd

echo "=================================="
echo " Installing i3 programs"
echo "=================================="

sudo pacman -S --needed --noconfirm \
    git \
    i3-wm \
    i3status \
    xfce4-terminal \
    fastfetch \
    dunst \
    neovim \
    rofi \
    feh \
    thunar \
    btop

echo "=================================="
echo " Downloading settings"
echo "=================================="

git clone --depth 1 "$REPO" "$TMP"

mkdir -p \
    "$HOME/.config" \
    "$HOME/Pictures/wallpapers" \
    "$HOME/.local/share/rofi/themes"

echo "=================================="
echo " Applying settings"
echo "=================================="

cp -r "$TMP/configs/." "$HOME/.config/"
cp -r "$TMP/wallpapers/." "$HOME/Pictures/wallpapers/"
cp -r "$TMP/tema-rofi/." "$HOME/.local/share/rofi/themes/"

fc-cache -f

echo "=================================="
echo " Installation complete!"
echo "=================================="

echo "Installed programs:"
echo "i3wm, i3status, xfce4-terminal"
echo "fastfetch, dunst, neovim, rofi"
echo "feh, thunar, btop"
echo "JetBrains Mono Nerd Font"

echo ""
echo "Settings: ~/.config"
echo "Wallpapers: ~/Pictures/wallpapers"
echo "Tema Rofi: ~/.local/share/rofi/themes"
echo ""
echo "Restart your session and select i3."

