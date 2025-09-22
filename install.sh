#!/bin/bash

echo "Installing dotfiles..."

# 기존 파일 백업 (있다면)
backup_dir="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

backup_and_link() {
    local source="$PWD/$1"
    local target="$HOME/$2"
    
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "Backing up existing $target"
        mkdir -p "$backup_dir"
        mv "$target" "$backup_dir/"
    fi
    
    echo "Linking $1 -> $2"
    ln -sf "$source" "$target"
}

# Git 설정
backup_and_link "gitconfig" ".gitconfig"

# Bash 설정  
backup_and_link "bashrc" ".bashrc"

# Cargo 설정
mkdir -p "$HOME/.cargo"
backup_and_link "cargo/config.toml" ".cargo/config.toml"

# VS Code 설정 (WSL)
mkdir -p "$HOME/.vscode-server/data/User"
backup_and_link "vscode/settings.json" ".vscode-server/data/User/settings.json"

echo "Dotfiles installation complete!"
echo "Restart your terminal to apply bash changes."
