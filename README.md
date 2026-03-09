# ssh-image-paste

Paste clipboard images to a remote server over SSH. Designed for Wayland (Hyprland) + kitty terminal users who work in remote SSH sessions.

## Problem

When using CLI tools like `opencode` over SSH, you can paste text but not images. The terminal protocol over SSH only carries text bytes, not clipboard objects.

## How it works

1. Press `Ctrl+Shift+I`
2. The script grabs the image from your local Wayland clipboard
3. Sends it to the remote server via `scp`
4. Copies the remote file path to your clipboard
5. `Ctrl+Shift+V` to paste the path into your remote session

## Requirements

- Arch Linux (or any Linux with Wayland)
- Hyprland
- kitty terminal with `allow_remote_control yes`
- `wl-paste` (from `wl-clipboard` package)
- `notify-send` (from `libnotify` package)
- SSH key auth set up to the remote server

## Install

```bash
git clone <repo-url>
cd ssh-image-paste
./install.sh
```

Then:

1. Set your server: `ssh-paste-remote user@your-server`
2. Add to `~/.config/hypr/conf/custom.conf` (or your hyprland config):
   ```
   bind = CTRL SHIFT, I, exec, ~/.local/bin/ssh-paste-image
   ```
3. Add to `~/.config/kitty/kitty.conf`:
   ```
   allow_remote_control yes
   ```
4. Set up SSH key auth if not done: `ssh-keygen -t ed25519 && ssh-copy-id user@your-server`
5. Reload Hyprland: `hyprctl reload`

## Usage

```bash
# Swap target server
ssh-paste-remote user@server1
ssh-paste-remote user@server2

# Check current target
ssh-paste-remote
```

Then use `Ctrl+Shift+I` to paste an image, and `Ctrl+Shift+V` to paste the resulting path.

## Compatibility

This project is built specifically for **Linux Wayland (Hyprland) + kitty terminal**. It relies on:

- `wl-paste` / `wl-copy` (Wayland clipboard)
- `notify-send` (Linux desktop notifications)
- Hyprland keybinds

If you're on a different setup (macOS, X11, Windows/WSL, different compositor or terminal), the core idea still works — only the clipboard and keybind tools need swapping. Feed this repo to an AI coding agent (Claude, ChatGPT, Copilot, etc.) and ask it to adapt the scripts for your system. The logic is simple enough that it should be a quick modification.

## Files

| File | Description |
|------|-------------|
| `ssh-paste-image` | Main script — grabs clipboard image, scps to server, copies path to clipboard |
| `ssh-paste-remote` | Helper to swap target server |
| `ssh-paste-host.example` | Template for the config file |
| `install.sh` | Copies scripts to `~/.local/bin` and creates config |
