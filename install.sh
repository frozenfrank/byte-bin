#!/usr/bin/env bash

set -e

REPO_URL="https://github.com/frozenfrank/byte-bin.git"
INSTALL_DIR="$HOME/.dotfiles"

BASHRC_FILE="$HOME/.bashrc"

echo "Installing dotfiles..."

# Clone or update repo
if [ ! -d "$INSTALL_DIR" ]; then
    git clone --single-branch --branch dotfiles "$REPO_URL" "$INSTALL_DIR"
else
    echo "Repo exists. Pulling latest..."
    git -C "$INSTALL_DIR" pull
fi

# -----------------------------
# Insert into .bashrc (auto-update)
# -----------------------------
BASHRC_MARK="# >>> dotfiles bashrc >>>"
BASHRC_LINE='[ -f "$HOME/.dotfiles/bashrc.sh" ] && source "$HOME/.dotfiles/bashrc.sh"'

if ! grep -q "$BASHRC_MARK" "$BASHRC_FILE" 2>/dev/null; then
    echo "" >> "$BASHRC_FILE"
    echo "$BASHRC_MARK" >> "$BASHRC_FILE"
    echo "$BASHRC_LINE" >> "$BASHRC_FILE"
    echo "# <<< dotfiles bashrc <<<" >> "$BASHRC_FILE"
    echo "Added auto-update hook to .bashrc"
else
    echo ".bashrc already configured"
fi

source "$INSTALL_DIR/bash_profile.sh"
echo "Inspect the available commands at this file:"
echo "  $INSTALL_DIR/.bash_aliases"

echo ""
echo "Installed!"
