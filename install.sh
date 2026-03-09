#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="$HOME/.local/bin"
CONFIG_FILE="$HOME/.config/ssh-paste-host"

mkdir -p "$BIN_DIR"

cp "$SCRIPT_DIR/ssh-paste-image" "$BIN_DIR/ssh-paste-image"
cp "$SCRIPT_DIR/ssh-paste-remote" "$BIN_DIR/ssh-paste-remote"
chmod +x "$BIN_DIR/ssh-paste-image" "$BIN_DIR/ssh-paste-remote"

if [ ! -f "$CONFIG_FILE" ]; then
  cp "$SCRIPT_DIR/ssh-paste-host.example" "$CONFIG_FILE"
  echo "Created config at $CONFIG_FILE — edit it with your server address"
else
  echo "Config already exists at $CONFIG_FILE, skipping"
fi

echo ""
echo "Installed:"
echo "  $BIN_DIR/ssh-paste-image"
echo "  $BIN_DIR/ssh-paste-remote"
echo ""
echo "Next steps:"
echo "  1. Edit $CONFIG_FILE with your server address"
echo "  2. Add to your Hyprland config:"
echo "     bind = CTRL SHIFT, I, exec, ~/.local/bin/ssh-paste-image"
echo "  3. Add to your kitty.conf:"
echo "     allow_remote_control yes"
echo "  4. Set up SSH key auth: ssh-copy-id user@your-server"
echo "  5. Reload Hyprland: hyprctl reload"
