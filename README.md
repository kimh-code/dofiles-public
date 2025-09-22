# Dotfiles

My personal development environment configuration files.

## What's Included

- **Git**: User configuration and useful aliases
- **Bash**: Shell customizations and aliases  
- **Cargo**: Rust package manager settings (vcs = "none" for sandbox projects)
- **VS Code**: Editor settings with language-specific configurations

## Quick Setup

```bash
git clone https://github.com/kimh-code/dotfiles-public.git
cd dotfiles
./install.sh
```

## Manual Installation

If you prefer to install manually:

```bash
# Git configuration
ln -sf ~/dotfiles/gitconfig ~/.gitconfig

# Bash configuration  
ln -sf ~/dotfiles/bashrc ~/.bashrc

# Cargo configuration
mkdir -p ~/.cargo
ln -sf ~/dotfiles/cargo/config.toml ~/.cargo/config.toml

# VS Code configuration (WSL)
mkdir -p ~/.vscode-server/data/User
ln -sf ~/dotfiles/vscode/settings.json ~/.vscode-server/data/User/settings.json
```

## Git Aliases

Some useful Git aliases included:

- `git new-feature <name>` - Create and switch to a new feature branch
- `git finish-feature <name>` - Merge feature branch and clean up
- `git safe-commit` - Run quality checks before committing

## Requirements

- Git
- Bash/Zsh
- VS Code with WSL extension (for WSL users)
- Rust/Cargo (optional)

## Notes

- WSL Ubuntu environment optimized
- VS Code settings include language-specific formatting
- Cargo configured to skip Git initialization for practice projects

---

Feel free to fork and customize for your own setup! 🚀
