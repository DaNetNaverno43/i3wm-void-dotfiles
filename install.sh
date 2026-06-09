#!/usr/bin/env bash

set -e

echo "[*] Starting installation of dotfiles..."

# Creating backup directory
BACKUP_DIR="$HOME/.config/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
echo "[*] Creating backup directory at: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"
mkdir -p "$HOME/.config"

# --- 1. ALACRITTY ---
if [ -d "$HOME/.config/alacritty" ]; then
    echo "[!] Moving old Alacritty config to backup..."
    mv "$HOME/.config/alacritty" "$BACKUP_DIR/"
fi
cp -r alacritty "$HOME/.config/"
echo "[+] Alacritty installed."

# --- 2. i3wm ---
if [ -d "$HOME/.config/i3" ]; then
    echo "[!] Moving old i3 config to backup..."
    mv "$HOME/.config/i3" "$BACKUP_DIR/"
fi
cp -r i3 "$HOME/.config/"
echo "[+] i3wm installed."

# --- 3. POLYBAR ---
if [ -d "$HOME/.config/polybar" ]; then
    echo "[!] Moving old Polybar config to backup..."
    mv "$HOME/.config/polybar" "$BACKUP_DIR/"
fi
cp -r polybar "$HOME/.config/"
echo "[+] Polybar installed."

# --- 4. FASTFETCH ---
if [ -d "$HOME/.config/fastfetch" ]; then
    echo "[!] Moving old Fastfetch config to backup..."
    mv "$HOME/.config/fastfetch" "$BACKUP_DIR/"
fi
cp -r fastfetch "$HOME/.config/"
echo "[+] Fastfetch installed."

# --- 5. PICOM ---
if [ -d "$HOME/.config/picom" ]; then
    echo "[!] Moving old Picom config to backup..."
    mv "$HOME/.config/picom" "BACKUP_DIR"
fir
cp -r picom "$HOME/.config/"
echo "[+] Picom installed."

# --- Font ---
echo "[!] Installing font..."
cp font/* ~/.local/share/fonts/
echo "[+] Font installed."

echo "[*] Installation completed successfully."
echo "[*] Please restart i3wm (Mod+Shift+R) to apply changes."
