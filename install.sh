#!/bin/bash

DOTFILES_DIR="$HOME/.dotfiles"

echo "🔗 创建软链接..."

# zsh
ln -sf "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"

# starship
mkdir -p "$HOME/.config"
ln -sf "$DOTFILES_DIR/starship/starship.toml" "$HOME/.config/starship.toml"

# nvim
ln -sf "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# git
ln -sf "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"

# ghostty
mkdir -p "$HOME/.config/ghostty"
ln -sf "$DOTFILES_DIR/ghostty/config" "$HOME/.config/ghostty/config"

# iterm2
cp "$DOTFILES_DIR/iterm2/com.googlecode.iterm2.plist" "$HOME/Library/Preferences/com.googlecode.iterm2.plist"
echo "⚠️  iTerm2 配置已复制，重启 iTerm2 生效"

echo "✅ Done!"
