# CachyOS + LinuxBeginnings / JaKooLit Hyprland Dotfiles

Personal dotfiles and recovery scripts for **CachyOS** with **Hyprland** and **LinuxBeginnings (KooL Dots)**.

## Contents
- `config/` — Tracked `~/.config` folders (`hypr`, `waybar`, `rofi`, `kitty`, `swaync`, `wallust`, `wlogout`, `pipewire`, `wireplumber`, `fastfetch`)
- `home/` — Tracked home dotfiles (`.zshrc`, `.zprofile`)
- `scripts/` — Automated `backup.sh` and `restore.sh` utilities
- `installed-packages.txt` — Explicit package list (`pacman -Qqe`)

## Usage
- **Backup & Push:** Run `backup-dots`
- **Restore:** Clone this repo and run `./scripts/restore.sh`
