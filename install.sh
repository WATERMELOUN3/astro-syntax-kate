#!/bin/bash
set -e

SYNTAX_DIR="$HOME/.local/share/org.kde.syntax-highlighting/syntax"
LSP_DIR="$HOME/.config/kate/lspclient"
LSP_CONFIG="$LSP_DIR/settings.json"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

install_syntax() {
    echo "Installing Astro syntax highlighting..."
    mkdir -p "$SYNTAX_DIR"
    cp "$SCRIPT_DIR/astro.xml" "$SYNTAX_DIR/astro.xml"
    echo "Installed to $SYNTAX_DIR/astro.xml"
}

install_lsp_config() {
    echo "Configuring Astro LSP in Kate..."
    mkdir -p "$LSP_DIR"

    if [ ! -f "$LSP_CONFIG" ]; then
        cat > "$LSP_CONFIG" << 'EOF'
{
    "servers": {
        "astro": {
            "command": ["astro-ls", "--stdio"],
            "url": "https://github.com/withastro/language-tools",
            "rootIndicationFileNames": ["astro.config.mjs", "astro.config.ts", "package.json"],
            "highlightingModeRegex": "^Astro$",
            "initializationOptions": {
                "typescript": {
                    "tsdk": "./node_modules/typescript/lib"
                }
            }
        }
    }
}
EOF
        echo "Created $LSP_CONFIG with Astro LSP config."
    elif grep -q '"astro"' "$LSP_CONFIG"; then
        echo "Astro LSP entry already exists in $LSP_CONFIG, skipping."
    elif command -v jq &> /dev/null; then
        tmp=$(mktemp)
        jq '.servers.astro = {
            "command": ["astro-ls", "--stdio"],
            "url": "https://github.com/withastro/language-tools",
            "rootIndicationFileNames": ["astro.config.mjs", "astro.config.ts", "package.json"],
            "highlightingModeRegex": "^Astro$",
            "initializationOptions": {
                "typescript": {
                    "tsdk": "./node_modules/typescript/lib"
                }
            }
        }' "$LSP_CONFIG" > "$tmp" && mv "$tmp" "$LSP_CONFIG"
        echo "Added Astro LSP entry to $LSP_CONFIG."
    else
        echo "WARNING: $LSP_CONFIG already exists but jq is not installed."
        echo "Please manually add the Astro LSP entry. See README.md for the config."
    fi
}

install_astro_ls() {
    if command -v astro-ls &> /dev/null; then
        echo "astro-ls is already installed."
        return
    fi

    echo ""
    echo "astro-ls (the Astro language server) is not installed."
    echo "Install it now? (y/n)"
    read -r answer
    if [[ "$answer" != "y" && "$answer" != "Y" ]]; then
        echo "Skipping astro-ls installation. You can install it manually later."
        return
    fi

    # Detect distro/package manager
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        DISTRO="$ID"
    else
        DISTRO="unknown"
    fi

    case "$DISTRO" in
        arch|endeavouros|manjaro|garuda|cachyos)
            # Check for AUR helpers
            if command -v paru &> /dev/null; then
                paru -S --needed astrojs-language-server
            elif command -v yay &> /dev/null; then
                yay -S --needed astrojs-language-server
            else
                echo "No AUR helper found (paru/yay). Install via npm instead:"
                echo "  npm install -g @astrojs/language-server"
            fi
            ;;
        ubuntu|debian|linuxmint|pop)
            if command -v npm &> /dev/null; then
                sudo npm install -g @astrojs/language-server
            else
                echo "npm is not installed. Install it first:"
                echo "  sudo apt install npm"
                echo "Then run:"
                echo "  sudo npm install -g @astrojs/language-server"
            fi
            ;;
        fedora|rhel|centos|rocky|alma)
            if command -v npm &> /dev/null; then
                sudo npm install -g @astrojs/language-server
            else
                echo "npm is not installed. Install it first:"
                echo "  sudo dnf install npm"
                echo "Then run:"
                echo "  sudo npm install -g @astrojs/language-server"
            fi
            ;;
        opensuse*|sles)
            if command -v npm &> /dev/null; then
                sudo npm install -g @astrojs/language-server
            else
                echo "npm is not installed. Install it first:"
                echo "  sudo zypper install npm"
                echo "Then run:"
                echo "  sudo npm install -g @astrojs/language-server"
            fi
            ;;
        *)
            if command -v npm &> /dev/null; then
                sudo npm install -g @astrojs/language-server
            else
                echo "Could not detect your distribution."
                echo "Install astro-ls manually via npm:"
                echo "  npm install -g @astrojs/language-server"
            fi
            ;;
    esac
}

echo "=== Astro for Kate - Installer ==="
echo ""
echo "What would you like to install?"
echo "  1) Syntax highlighting only"
echo "  2) Syntax highlighting + LSP config"
echo "  3) Syntax highlighting + LSP config + install astro-ls"
echo ""
read -rp "Choice [1/2/3]: " choice

case "$choice" in
    1)
        install_syntax
        ;;
    2)
        install_syntax
        install_lsp_config
        ;;
    3)
        install_syntax
        install_lsp_config
        install_astro_ls
        ;;
    *)
        echo "Invalid choice."
        exit 1
        ;;
esac

echo ""
echo "Done! Restart Kate for changes to take effect."
