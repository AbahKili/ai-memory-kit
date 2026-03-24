#!/bin/bash
# install-unix.sh — Installer for Linux and macOS

install_unix() {
    local vault_path="${1:-}"
    local skip_git="${2:-false}"
    local skip_opencode="${3:-false}"
    local force="${4:-false}"

    print_step "Starting installation..."

    # Determine vault path
    if [ -z "$vault_path" ]; then
        local default_path="$HOME/ai-memory"
        echo "Where should we install your vault?"
        vault_path=$(ask_value "Vault path" "$default_path")
    fi

    # Expand tilde
    vault_path="${vault_path/#\~/$HOME}"

    echo ""
    print_step "Installing to: $vault_path"
    echo ""

    # Create vault directory
    ensure_dir "$vault_path"

    # Copy vault files
    print_step "Copying vault files..."
    cp -r "$VAULT_DIR"/* "$vault_path/" 2>/dev/null || true

    # Ensure memory directories exist
    ensure_dir "$vault_path/memory"
    ensure_dir "$vault_path/projects"
    ensure_dir "$vault_path/docs/prompts"

    print_ok "Vault files copied"

    # Initialize git if requested
    if [ "$skip_git" = "false" ]; then
        echo ""
        if ask_yesno "Initialize git repository?" "n"; then
            init_git_repo "$vault_path"
        fi
    fi

    # Configure OpenCode if requested
    if [ "$skip_opencode" = "false" ]; then
        echo ""
        if check_command "opencode"; then
            print_step "OpenCode detected — configuring..."

            if [ -f "$(get_opencode_config_path)" ] && [ "$force" = "false" ]; then
                print_warn "OpenCode config already exists at: $(get_opencode_config_path)"
                if ask_yesno "Backup and overwrite?" "n"; then
                    backup_file "$(get_opencode_config_path)"
                    write_opencode_config "$vault_path/MEMORY.md"
                fi
            else
                write_opencode_config "$vault_path/MEMORY.md"
            fi
        else
            print_warn "OpenCode not found. Run bootstrap.sh after installing OpenCode to configure."
        fi
    fi

    echo ""
    echo "Done! Your memory vault is at: $vault_path"
    echo ""
    echo "Next steps:"
    echo "  1. cd $vault_path"
    echo "  2. Edit MEMORY.md with your info"
    echo "  3. Start your AI tool from the vault directory"
    echo ""
}
