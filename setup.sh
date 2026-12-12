#!/usr/bin/env bash
# One-line reinstall (after this file is on GitHub main):
#   curl -L https://raw.githubusercontent.com/choerrycola/nixconfig/main/setup.sh | bash -s -- desktop
set -Eeuo pipefail

REPO="https://github.com/choerrycola/nixconfig.git"
CONFIG_DIR="${HOME}/nix"
HOST="${1:-desktop}"
NIXOS_DIR="/etc/nixos"
BACKUP_DIR="${HOME}/nixos-etc-backup-$(date +%Y%m%d-%H%M%S)"
HW_FILE="${CONFIG_DIR}/hosts/${HOST}/hardware-configuration.nix"

echo "==> Host: ${HOST}"

run_git() {
  if command -v git >/dev/null 2>&1; then
    git "$@"
  else
    echo "==> git missing, using nix-shell -p git"
    nix-shell -p git --run "$(printf '%q ' git "$@")"
  fi
}

if [ ! -e "${CONFIG_DIR}" ]; then
  echo "==> Cloning ${REPO} to ${CONFIG_DIR}"
  run_git clone "${REPO}" "${CONFIG_DIR}"
elif [ ! -d "${CONFIG_DIR}/.git" ]; then
  echo "ERROR: ${CONFIG_DIR} exists but is not a git repo."
  exit 1
else
  echo "==> Using existing ${CONFIG_DIR}"
fi

if [ ! -d "${CONFIG_DIR}/hosts/${HOST}" ]; then
  echo "ERROR: hosts/${HOST} does not exist in the flake."
  echo "Valid hosts are directories under ${CONFIG_DIR}/hosts/"
  exit 1
fi

if [ -d "${NIXOS_DIR}" ] && [ ! -L "${NIXOS_DIR}" ]; then
  echo "==> Backing up ${NIXOS_DIR} to ${BACKUP_DIR}"
  mkdir -p "${BACKUP_DIR}"
  sudo cp -a "${NIXOS_DIR}/." "${BACKUP_DIR}/"
fi

echo "==> Writing ${HW_FILE}"
mkdir -p "${CONFIG_DIR}/hosts/${HOST}"

if command -v nixos-generate-config >/dev/null 2>&1; then
  nixos-generate-config --show-hardware-config > "${HW_FILE}"
elif [ -f "${NIXOS_DIR}/hardware-configuration.nix" ]; then
  cp "${NIXOS_DIR}/hardware-configuration.nix" "${HW_FILE}"
else
  echo "ERROR: cannot generate hardware-configuration.nix"
  echo "Install NixOS first, or copy hardware-configuration.nix into:"
  echo "  ${HW_FILE}"
  exit 1
fi

cd "${CONFIG_DIR}"
run_git add -- "hosts/${HOST}/hardware-configuration.nix"

echo "==> Rebuilding ${HOST}"
sudo nixos-rebuild switch --flake "${CONFIG_DIR}#${HOST}" --option cores 0 --option max-jobs auto

echo ""
echo "Done. Config is ${CONFIG_DIR} (normal git clone)."
echo "After you change files: git add, git commit, git push."
echo "Later rebuilds: sudo nixos-rebuild switch --flake ~/nix#${HOST}"
