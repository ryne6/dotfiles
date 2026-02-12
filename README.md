# dotfiles

我的终端配置文件，包含 zsh、nvim、starship、ghostty、iTerm2 等。

## 包含内容

- `zsh/.zshrc` — Zsh 配置（zinit 插件、alias、快捷键）
- `nvim/init.lua` — Neovim 基础配置
- `starship/starship.toml` — Starship prompt 配置
- `ghostty/config` — Ghostty 终端配置
- `iterm2/` — iTerm2 配置
- `git/.gitconfig` — Git 配置

## 安装

```bash
git clone git@github.com:ryne6/dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh
```

## 依赖

- [Starship](https://starship.rs/) — `brew install starship`
- [zinit](https://github.com/zdharma-continuum/zinit) — Zsh 插件管理
- [zoxide](https://github.com/ajeetdsouza/zoxide) — `brew install zoxide`
- [fzf](https://github.com/junegunn/fzf) — `brew install fzf`
