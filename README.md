# CachyOS + LinuxBeginnings / JaKooLit Hyprland Dotfiles

Personal backup and restoration repository for **CachyOS** running **Hyprland 0.57.2** with **LinuxBeginnings (KooL Dots v2.3.28.3)**.

## Repository Structure
- `config/` — Tracked `~/.config` directories (`hypr`, `waybar`, `rofi`, `kitty`, `swaync`, `wallust`, `wlogout`)
- `scripts/backup.sh` — Syncs live `~/.config` directories and explicit package list into this repo and pushes to GitHub
- `scripts/restore.sh` — Restores backed-up configs to `~/.config` on a fresh install (automatically backing up existing configs first)
- `installed-packages.txt` — Explicit Pacman and AUR package list (`pacman -Qqe`)

## Quick Usage
- **Sync & Push Changes:** Run `backup-dots` (or `~/cachyos-jakoolit-dotfiles/scripts/backup.sh`)
- **Restore on Fresh System:** Clone this repo and run `./scripts/restore.sh`
