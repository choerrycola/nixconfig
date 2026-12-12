#!/usr/bin/env bash
set -Eeuo pipefail

REPO="https://github.com/choerrycola/nixconfig.git"
CONFIG_DIR="$HOME/nix"
NIXOS_DIR="/etc/nixos"
BACKUP_DIR="$HOME/nixos-backup-$(date +%Y%m%d-%H%M%S)"

echo "==> Checking dependencies..."

if ! command -v git >/dev/null 2>&1; then
    echo "ERROR: Git is missing."
    echo "Install it first with: nix-shell -p git"
    exit 1
fi

echo "==> Cloning NixOS configuration..."

if [ -e "$CONFIG_DIR" ]; then
    echo "ERROR: $CONFIG_DIR already exists."
    echo "Move or remove it before continuing."
    exit 1
fi

git clone "$REPO" "$CONFIG_DIR"

echo "==> Backing up existing NixOS configuration..."

if [ -d "$NIXOS_DIR" ] && [ ! -L "$NIXOS_DIR" ]; then
    mkdir -p "$BACKUP_DIR"

    # Preserve all existing NixOS configuration files
    sudo cp -a "$NIXOS_DIR/." "$BACKUP_DIR/"

    echo "Backup saved to $BACKUP_DIR"

    # Remove old configuration directory
    sudo rm -rf "$NIXOS_DIR"

elif [ -L "$NIXOS_DIR" ]; then
    sudo rm "$NIXOS_DIR"
fi

echo "==> Creating symlink..."

sudo ln -s "$CONFIG_DIR" "$NIXOS_DIR"

echo "==> Bootstrap complete!"

echo ""
echo "======================================"
echo "          NIXOS BOOTSTRAP"
echo "======================================"
echo ""
echo "Config directory: $CONFIG_DIR"
echo "NixOS symlink:    $NIXOS_DIR"
echo "Backup directory: $BACKUP_DIR"
echo ""
echo "IMPORTANT:"
echo "Your original hardware-configuration.nix"
echo "has been preserved in the backup."
echo ""
echo "Copy it into your new config if needed:"
echo "cp $BACKUP_DIR/hardware-configuration.nix $CONFIG_DIR/"
echo ""
echo "======================================"
echo "             NEXT STEPS"
echo "======================================"
echo ""
echo "Rebuild your system using:"
echo ""
echo "sudo nixos-rebuild switch --flake ~/nix#$(hostname)"
echo ""
echo "Make sure the hostname matches an entry"
echo "in your flake.nix under nixosConfigurations."
echo ""
