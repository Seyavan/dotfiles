# dotfiles

![My Arch Linux desktop](screenshots/desktop.png)

My Arch Linux setup for an old Dell Latitude (6th-gen Intel, 16 GB RAM, 512 GB SSD). I wanted something simple enough for daily use, with a bit of customization along the way. The setup is inspired by [ThePrimeagen's dev environment](https://github.com/ThePrimeagen/dev).

I use Hyprland, Waybar, Kitty, Zsh and Neovim. The theme is based on a sunset from southern Sri Lanka. The little cloud made of 8s in the sky reacts to audio.

## Setup on another laptop

Start with Arch Linux and a working Hyprland session. These files use the Lua configuration introduced in Hyprland 0.55; I configured and used them on 0.57.2.

Clone the repo:

```sh
git clone https://github.com/Seyavan/dotfiles.git
cd dotfiles
```

Install the packages from the official Arch repositories:

```sh
bash -c 'sudo pacman -Syu --needed $(cat packages.txt)'
```

Install Vicinae from the AUR using your preferred helper, or manually with the [official instructions](https://docs.vicinae.com/install/linux). I use the stable prebuilt package, vicinae-bin.

Then copy the configs:

```sh
./install.sh
chsh -s /usr/bin/zsh
```

The script backs up the existing files it replaces in ~/.local/state/dotfiles-backups. Log out and back in, or reboot. Check the monitor resolution, Wi-Fi and power profiles if you are using different hardware. I have tested the desktop on my Dell, but haven't tested a fresh installation on another laptop yet.

## Shortcuts I use

| Shortcut | Action |
| --- | --- |
| Super + Q | Open Kitty |
| Alt + Space | Open Vicinae |
| Super + 1–0 | Switch workspaces |
| Super + Shift + number | Move a window to a workspace |
| Super + V | Toggle floating mode |
| Ctrl + L | Clear the terminal |
| Ctrl + Enter | Ask AI for a shell command |

Vicinae uses its own Alt + Space shortcut. If it isn't active, configure it in Vicinae settings or use its official Hyprland guide.

## Terminal

Starship shows the current directory and Git status. Kitty supports right-click to copy a selection, then right-click again to paste.

I also added a small Zsh widget for GitHub Copilot CLI. Type a request, press Ctrl + Enter, and it puts the suggested command in the prompt with a short explanation. Nothing runs until I press Enter.

Copilot is optional. Install it from [GitHub's official guide](https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/install-copilot-cli), then sign in using your own account. Use GNOME Keyring for secure token storage. Never add your token, shell history or keyring to this repository.

## Credits

- Desktop inspiration: [ThePrimeagen](https://github.com/ThePrimeagen/dev).
- Wallpaper: [Robin Grevers on Unsplash](https://unsplash.com/photos/sunset-over-the-ocean-with-palm-trees-kcGmnmNHhy8), under the [Unsplash License](https://unsplash.com/license).
- Kitty mouse behavior: [Kitty community discussion](https://github.com/kovidgoyal/kitty/discussions/7920).

