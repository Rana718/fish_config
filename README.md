# 🐟 Fish Shell Config

A portable fish shell configuration with Pure prompt, eza aliases, bat man pages, fastfetch greeting, and `!!`/`!$` history expansion.

## What's Included

| Feature | Description |
|---------|-------------|
| **Pure prompt** | Minimal, pretty prompt with git integration |
| **eza aliases** | `ls`, `la`, `ll`, `lt` with colors & icons |
| **bat** | Colorized man pages |
| **fastfetch** | System info greeting on new shell |
| **done** | Desktop notification when long commands finish |
| **!! / !$** | Bash-style history expansion |
| **Utility functions** | `c` (clear), `backup`, `copy`, `history` with timestamps |

## Quick Install (One Command)

```bash
git clone <this-repo> ~/config_fish && cd ~/config_fish && bash setup.sh
```

Or manually:

```bash
cd config_fish
bash setup.sh
```

The script auto-detects your OS and installs everything.

---

## Manual Installation by OS

### Ubuntu / Debian / Pop!_OS / Linux Mint

```bash
# Install fish (latest from PPA)
sudo apt install -y software-properties-common
sudo apt-add-repository -y ppa:fish-shell/release-4
sudo apt update
sudo apt install -y fish

# Install dependencies
sudo apt install -y eza bat
sudo ln -sf /usr/bin/batcat /usr/local/bin/bat

# Install fastfetch (not in Ubuntu repos)
curl -sL https://github.com/fastfetch-cli/fastfetch/releases/latest/download/fastfetch-linux-amd64.deb -o /tmp/fastfetch.deb
sudo dpkg -i /tmp/fastfetch.deb && rm /tmp/fastfetch.deb
```

### Arch / CachyOS / EndeavourOS / Manjaro

```bash
sudo pacman -S fish eza bat fastfetch
```

### Fedora

```bash
sudo dnf install fish eza bat fastfetch
```

### openSUSE

```bash
sudo zypper install fish eza bat fastfetch
```

### NixOS / Nix

```bash
# Option 1: In configuration.nix
environment.systemPackages = with pkgs; [
  fish
  eza
  bat
  fastfetch
];

# Option 2: User-level
nix-env -iA nixpkgs.fish nixpkgs.eza nixpkgs.bat nixpkgs.fastfetch
```

Then set fish as default shell in NixOS:

```nix
# configuration.nix
programs.fish.enable = true;
users.users.yourusername.shell = pkgs.fish;
```

### macOS (Homebrew)

```bash
brew install fish eza bat fastfetch
```

---

## Copy Config Files

```bash
mkdir -p ~/.config/fish/{functions,completions,conf.d}
cp config.fish ~/.config/fish/config.fish
cp functions/*.fish ~/.config/fish/functions/
cp conf.d/*.fish ~/.config/fish/conf.d/
```

## Install Fisher + Plugins

```bash
# Start fish first
fish

# Install Fisher (plugin manager)
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher

# Install Pure prompt
fisher install pure-fish/pure

# Install done (long-command notifications)
fisher install franciscolourenco/done
```

## Set Fish as Default Shell

```bash
# Add fish to allowed shells (if not already there)
echo $(which fish) | sudo tee -a /etc/shells

# Change default shell
chsh -s $(which fish)
```

---

## Distrobox / Container Usage

If running inside a Distrobox container, your home directory is shared so the config works automatically. Just install fish + dependencies inside the container:

```bash
# Enter container
distrobox enter your-container-name

# Run setup inside
bash ~/config_fish/setup.sh
```

---

## File Structure

```
config_fish/
├── config.fish          # Main config
├── functions/
│   └── c.fish           # clear shortcut
├── conf.d/
│   └── done.fish        # notification plugin placeholder
├── setup.sh             # Auto-install script
└── README.md            # This file
```

## Customization

Add your personal paths/env vars in `~/.fish_profile` — it's sourced automatically:

```fish
# ~/.fish_profile
set -x ANDROID_HOME /path/to/sdk
fish_add_path ~/your/custom/path
```

This keeps the main config portable and your personal stuff separate.
