#!/bin/bash
# lib.sh — Shared functions for ai-memory-kit installer

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_step() { echo -e "${BLUE}[STEP]${NC} $1"; }
print_ok() { echo -e "${GREEN}[OK]${NC} $1"; }
print_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }

get_username() {
    whoami 2>/dev/null || echo "$USER"
}

get_home() {
    echo "$HOME"
}

get_os() {
    case "$(uname -s)" in
        Linux*)     echo "linux" ;;
        Darwin*)    echo "macos" ;;
        MINGW*|MSYS*|CYGWIN*) echo "windows" ;;
        *)          echo "unknown" ;;
    esac
}

get_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        echo "$ID"
    else
        uname -s | tr '[:upper:]' '[:lower:]'
    fi
}

backup_file() {
    local file="$1"
    if [ -f "$file" ]; then
        local backup="${file}.backup.$(date +%Y%m%d%H%M%S)"
        cp "$file" "$backup"
        print_warn "Backed up existing file to: $backup"
    fi
}

ensure_dir() {
    local dir="$1"
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        print_ok "Created directory: $dir"
    fi
}

create_symlink() {
    local source="$1"
    local target="$2"
    local force="${3:-false}"

    if [ -L "$target" ]; then
        if [ "$force" = "true" ]; then
            rm "$target"
        else
            print_warn "Symlink already exists: $target"
            return 1
        fi
    elif [ -e "$target" ]; then
        print_warn "File already exists: $target"
        return 1
    fi

    ln -s "$source" "$target"
    print_ok "Created symlink: $target -> $source"
}

ask_yesno() {
    local prompt="$1"
    local default="${2:-n}"
    local yn

    if [ "$default" = "y" ]; then
        prompt="$prompt [Y/n]: "
    else
        prompt="$prompt [y/N]: "
    fi

    read -p "$prompt" yn
    yn="${yn:-$default}"
    echo "$yn" | grep -qi "^y"
}

ask_value() {
    local prompt="$1"
    local default="${2:-}"
    local value

    if [ -n "$default" ]; then
        read -p "$prompt [$default]: " value
        echo "${value:-$default}"
    else
        read -p "$prompt: " value
        echo "$value"
    fi
}

init_git_repo() {
    local repo_path="$1"

    if [ ! -d "$repo_path/.git" ]; then
        print_step "Initializing git repository..."
        (cd "$repo_path" && git init)
        print_ok "Git repository initialized"
    else
        print_warn "Git repository already exists"
    fi
}

check_command() {
    command -v "$1" >/dev/null 2>&1
}

get_opencode_config_path() {
    local config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
    echo "$config_dir/config.json"
}

write_opencode_config() {
    local memory_path="$1"
    local config_path
    config_path=$(get_opencode_config_path)

    ensure_dir "$(dirname "$config_path")"

    print_step "Writing OpenCode config to: $config_path"

    cat > "$config_path" << EOF
{
  "\$schema": "https://opencode.ai/config.json",
  "instructions": "$memory_path"
}
EOF

    print_ok "OpenCode configured successfully"
}
