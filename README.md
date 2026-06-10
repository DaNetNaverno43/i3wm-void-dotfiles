# Void Linux + i3wm Dotfiles

Minimalist and lightweight configuration files for Void Linux using i3wm.

## Features
* **WM:** i3wm
* **Bar:** Polybar
* **Terminal:** Alacritty (with opacity set to `0.8`)
* **Shell:** Fish
* **Fetch:** Fastfetch (includes custom sharp ASCII logo)

## Repository Structure
```text
.
├── i3/           # i3wm configuration
├── polybar/      # Polybar configuration
├── alacritty/    # Alacritty terminal configuration
├── fastfetch/    # Fastfetch config and custom ASCII art
├── picom/        # Picom config
├── font/         # My font (Caskaydia Mono)
├── install.sh    # Installation script
└── LICENSE       # Apache 2.0 License
```
## Installation

### Automatic Installation

The repository includes an install.sh script. It automatically moves your existing configurations to a backup directory inside ~/.config/ and copies the new configuration files.

To run the installation, execute:
Bash

chmod +x install.sh && ./install.sh

### Manual Installation

If you prefer to configure your system manually, copy the directories directly to your ~/.config folder:
Bash

mkdir -p ~/.config/{i3,polybar,alacritty,fastfetch}

cp -r i3/* ~/.config/i3/
cp -r polybar/* ~/.config/polybar/
cp -r alacritty/* ~/.config/alacritty/
cp -r fastfetch/* ~/.config/fastfetch/
