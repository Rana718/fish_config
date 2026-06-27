#!/usr/bin/env bash
# ─── Fish Shell Setup Script ────────────────────────────────────────────────
# Works on: Ubuntu/Debian, Fedora, Arch, macOS, NixOS, Distrobox containers
set -e

echo "🐟 Fish Shell Setup"
echo "==================="

# Detect OS
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
elif [ "$(uname)" = "Darwin" ]; then
    OS="macos"
else
    OS="unknown"
fi

echo "Detected OS: $OS"

# ─── Install Fish ────────────────────────────────────────────────────────────
install_fish() {
    case "$OS" in
        ubuntu|debian|linuxmint|pop)
            echo "→ Adding Fish PPA (for latest version)..."
            sudo apt-get install -y software-properties-common
            sudo apt-add-repository -y ppa:fish-shell/release-4
            sudo apt-get update
            sudo apt-get install -y fish
            ;;
        fedora)
            sudo dnf install -y fish
            ;;
        arch|cachyos|endeavouros|manjaro)
            sudo pacman -S --noconfirm fish
            ;;
        opensuse*|suse*)
            sudo zypper install -y fish
            ;;
        nixos)
            echo "→ Add 'fish' to environment.systemPackages in configuration.nix"
            echo "  Or run: nix-env -iA nixpkgs.fish"
            nix-env -iA nixpkgs.fish 2>/dev/null || true
            ;;
        macos)
            brew install fish
            ;;
        *)
            echo "⚠️  Unknown OS. Install fish manually: https://fishshell.com"
            exit 1
            ;;
    esac
}

# ─── Install Dependencies ────────────────────────────────────────────────────
install_deps() {
    echo "→ Installing dependencies (eza, bat, fastfetch)..."
    case "$OS" in
        ubuntu|debian|linuxmint|pop)
            sudo apt-get install -y eza bat 2>/dev/null || true
            # bat is named batcat on Debian/Ubuntu — create symlink
            if command -v batcat &>/dev/null && ! command -v bat &>/dev/null; then
                sudo ln -sf "$(which batcat)" /usr/local/bin/bat
            fi
            # fastfetch from GitHub release (not in Ubuntu repos)
            if ! command -v fastfetch &>/dev/null; then
                echo "→ Installing fastfetch from GitHub..."
                curl -sL https://github.com/fastfetch-cli/fastfetch/releases/latest/download/fastfetch-linux-amd64.deb -o /tmp/fastfetch.deb
                sudo dpkg -i /tmp/fastfetch.deb
                rm /tmp/fastfetch.deb
            fi
            ;;
        fedora)
            sudo dnf install -y eza bat fastfetch
            ;;
        arch|cachyos|endeavouros|manjaro)
            sudo pacman -S --noconfirm eza bat fastfetch
            ;;
        opensuse*|suse*)
            sudo zypper install -y eza bat fastfetch 2>/dev/null || true
            ;;
        nixos)
            nix-env -iA nixpkgs.eza nixpkgs.bat nixpkgs.fastfetch 2>/dev/null || true
            ;;
        macos)
            brew install eza bat fastfetch
            ;;
    esac
}

# ─── Copy Config ─────────────────────────────────────────────────────────────
copy_config() {
    echo "→ Copying fish config..."
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    FISH_DIR="$HOME/.config/fish"

    mkdir -p "$FISH_DIR/functions" "$FISH_DIR/completions" "$FISH_DIR/conf.d"
    cp "$SCRIPT_DIR/config.fish" "$FISH_DIR/config.fish"
    cp "$SCRIPT_DIR/functions/"*.fish "$FISH_DIR/functions/" 2>/dev/null || true
    cp "$SCRIPT_DIR/conf.d/"*.fish "$FISH_DIR/conf.d/" 2>/dev/null || true
}

# ─── Install Fisher + Plugins ────────────────────────────────────────────────
install_plugins() {
    echo "→ Installing Fisher plugin manager..."
    fish -c "curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher" 2>/dev/null

    echo "→ Installing Pure prompt theme..."
    fish -c "fisher install pure-fish/pure"

    echo "→ Installing done (notification plugin)..."
    fish -c "fisher install franciscolourenco/done"
}

# ─── Set Fish as Default Shell ────────────────────────────────────────────────
set_default_shell() {
    FISH_PATH="$(which fish)"
    if ! grep -q "$FISH_PATH" /etc/shells 2>/dev/null; then
        echo "$FISH_PATH" | sudo tee -a /etc/shells
    fi
    echo "→ Set fish as default shell? (y/n)"
    read -r answer
    if [ "$answer" = "y" ]; then
        chsh -s "$FISH_PATH"
        echo "✓ Default shell set to fish"
    fi
}

# ─── Run ──────────────────────────────────────────────────────────────────────
if ! command -v fish &>/dev/null; then
    install_fish
else
    echo "✓ Fish already installed: $(fish --version)"
fi

install_deps
copy_config
install_plugins

echo ""
echo "✅ Done! Start fish with: fish"
echo ""

set_default_shell
