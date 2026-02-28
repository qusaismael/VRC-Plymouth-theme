#!/usr/bin/env bash

set -euo pipefail

THEME_NAME="VRC-theme"
THEME_DIR="/usr/share/plymouth/themes/${THEME_NAME}"
# Get the exact directory where this script is located
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=> Creating theme directory at ${THEME_DIR}..."
sudo mkdir -p "${THEME_DIR}"

echo "=> Copying theme contents..."
sudo cp -r "${SRC_DIR}/"* "${THEME_DIR}/"

echo "=> Setting default Plymouth theme and rebuilding initramfs..."
if command -v plymouth-set-default-theme &>/dev/null; then
  # The -R flag automatically rebuilds the initramfs/dracut
  sudo plymouth-set-default-theme -R "${THEME_NAME}"
else
  echo "! Error: plymouth command not found. Ensure Plymouth and its script plugins are installed."
  exit 1
fi

echo "=> Updating GRUB config..."
if command -v grub2-mkconfig &>/dev/null; then
  # Fedora / RHEL / SUSE
  sudo grub2-mkconfig -o /boot/grub2/grub.cfg
elif command -v update-grub &>/dev/null; then
  # Debian / Ubuntu
  sudo update-grub
elif command -v grub-mkconfig &>/dev/null; then
  # Arch / Gentoo
  sudo grub-mkconfig -o /boot/grub/grub.cfg
else
  echo "! Warning: Could not detect GRUB update command. You may need to update GRUB manually."
fi

echo "=> All done! Theme will be applied after reboot."
