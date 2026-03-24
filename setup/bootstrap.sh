#!/bin/bash
# bootstrap.sh — AI Memory Kit installer
# Auto-detects OS and runs the appropriate installer

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_DIR="$(dirname "$SCRIPT_DIR")/vault"

# Load shared functions
# shellcheck source=lib.sh
source "$(dirname "$SCRIPT_DIR")/setup/lib.sh"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

banner() {
    echo ""
    echo -e "${GREEN}╔═══════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║         AI Memory Kit — Installer             ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════╝${NC}"
    echo ""
}

usage() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  --help              Show this help message"
    echo "  --vault PATH        Specify vault installation path"
    echo "  --skip-git          Skip git initialization"
    echo "  --skip-opencode     Skip OpenCode configuration"
    echo "  --force             Overwrite existing files"
    echo ""
    echo "Examples:"
    echo "  $0                      # Interactive installation"
    echo "  $0 --vault ~/my-memory  # Custom vault path"
    echo "  $0 --skip-git           # Skip git setup"
}

main() {
    banner

    local vault_path=""
    local skip_git=false
    local skip_opencode=false
    local force=false

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help)
                usage
                exit 0
                ;;
            --vault)
                vault_path="$2"
                shift 2
                ;;
            --skip-git)
                skip_git=true
                shift
                ;;
            --skip-opencode)
                skip_opencode=true
                shift
                ;;
            --force)
                force=true
                shift
                ;;
            *)
                echo -e "${RED}Unknown option: $1${NC}"
                usage
                exit 1
                ;;
        esac
    done

    local os
    os=$(get_os)

    echo -e "${YELLOW}Detected OS: $os${NC}"
    echo ""

    case "$os" in
        linux|macos)
            # shellcheck source=install-unix.sh
            source "$(dirname "$SCRIPT_DIR")/setup/install-unix.sh"
            install_unix "$vault_path" "$skip_git" "$skip_opencode" "$force"
            ;;
        windows)
            # shellcheck source=install-windows.ps1
            powershell -ExecutionPolicy Bypass -File "$(dirname "$SCRIPT_DIR")/setup/install-windows.ps1" -VaultPath "$vault_path" -SkipGit:$skip_git -SkipOpenCode:$skip_opencode -Force:$force
            ;;
        *)
            print_error "Unsupported OS: $os"
            exit 1
            ;;
    esac

    echo ""
    echo -e "${GREEN}╔═══════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║         Installation Complete!                ║${NC}"
    echo -e "${GREEN}╚═══════════════════════════════════════════════╝${NC}"
    echo ""
    echo "Next steps:"
    echo "  1. Edit ~/ai-memory/MEMORY.md with your info"
    echo "  2. Edit ~/ai-memory/memory/user-profile.md"
    echo "  3. Start using OpenCode/Claude Code from your vault"
    echo ""
}

main "$@"
