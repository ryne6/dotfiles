# Initialize completion system
autoload -Uz compinit
compinit

export NVM_DIR=~/.nvm 
source $(brew --prefix nvm)/nvm.sh
___MY_VMOPTIONS_SHELL_FILE="${HOME}/.jetbrains.vmoptions.sh"; if [ -f "${___MY_VMOPTIONS_SHELL_FILE}" ]; then . "${___MY_VMOPTIONS_SHELL_FILE}"; fi

# pnpm
export PNPM_HOME="/Users/x/.pnpm-store/v3"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# pyenv setup
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"
export PATH="$HOME/.local/bin:$PATH"
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/tools:$ANDROID_HOME/tools/bin:$PATH"
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/tools:$ANDROID_HOME/tools/bin:$PATH"
export PATH="$HOME/.nvm/versions/node/v22.2.0/bin:$PATH"
alias react-native="rnc-cli"
export RBENV_ROOT="$HOME/.rbenv"
export PATH="$RBENV_ROOT/bin:$PATH"
eval "$(rbenv init - zsh)"

# Added by Antigravity
export PATH="/Users/x/.antigravity/antigravity/bin:$PATH"

# >>> sc managed >>>
# sc wrapper function - auto-apply env after switch
sc() {
  command sc "$@"
  local cmd="$1"
  if [[ -z "$cmd" || "$cmd" == "use" || "$cmd" == "add" || "$cmd" == "edit" || "$cmd" == "remove" ]]; then
    eval "$(command sc env)"
  fi
}
# completion
_sc() {
  local commands="use add remove edit list env"
  local cur=${words[CURRENT]}
  if [[ ${CURRENT} -eq 2 ]]; then
    _describe 'command' "(use add remove edit list env)"
  fi
}
compdef _sc sc
# <<< sc managed <<<

# >>> sc managed start >>>
# <<< sc managed end <<<
#test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh" || true


### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
# ===== zinit plugins =====
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk


# ============================================
# Innei-style 增强配置 (Added by Alma)
# ============================================

# 编辑器设置
export VISUAL=nvim
export EDITOR=nvim

# 语言环境
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# fzf 配置
export FZF_DEFAULT_OPTS='--bind ctrl-e:down,ctrl-u:up --preview "[[ $(file --mime {}) =~ binary ]] && echo {} is a binary file || (cat {} 2> /dev/null | head -500)"'
export FZF_DEFAULT_COMMAND='find . -type f -not -path "*/\.git/*" -not -path "*/node_modules/*"'
export FZF_COMPLETION_TRIGGER='\'
export FZF_TMUX_HEIGHT='80%'

# History 优化
setopt BANG_HIST
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

# Vim 风格快捷键
bindkey -s '\ee' 'nvim\n'
bindkey '\eh' backward-char
bindkey '\el' forward-char
bindkey '\ej' down-line-or-history
bindkey '\ek' up-line-or-history
bindkey '\eu' undo
bindkey -s '\eo' 'cd ..\n'
bindkey -s '\e;' 'll\n'

# ===== Git Alias =====
alias ga='git status'
alias gc='git clone'
alias gm='git commit -m'
alias gpo='git push -u origin $(git symbolic-ref --short HEAD)'
alias gp='git push'
alias gb='git branch'
alias gpl='git pull'
alias gf='git fetch --all --prune'
alias gs='git stash'
alias gr='git rebase'
alias gt='git log --graph --oneline --all'
alias gco='git checkout'
alias gclean='git branch --merged | grep -v "\*" | xargs -n 1 git branch -d'
alias main='git checkout main || git checkout master'
alias g='lazygit'

# ===== 常用 Alias =====
alias c='clear'
alias e='exit'
alias q='exit'
alias ll='ls -l'
alias mkdir='mkdir -p'
alias t='tldr'
alias nv='nvim'

# ===== fzf 增强 =====
alias vf='nvim $(fzf)'
alias cdt='cd $(find * -type d | fzf)'
alias gct='git checkout $(git branch -r | fzf)'

# ===== Tmux =====
alias tnew='tmux new -s'
alias ta='tmux attach-session'
alias tkall='tmux kill-session -a'

# ===== 网络工具 =====
alias ss='lsof -Pn -i4 | grep LISTEN'
alias proxy='export https_proxy=http://127.0.0.1:7890 http_proxy=http://127.0.0.1:7890 all_proxy=socks5://127.0.0.1:7890'

# ===== 工具初始化 =====
# Starship prompt
eval "$(starship init zsh)"

# Zoxide (智能 cd)
eval "$(zoxide init zsh)"

# fzf 快捷键绑定
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# VSCode
export PATH="/Applications/Visual Studio Code.app/Contents/Resources/app/bin:$PATH"

# OpenClaw Completion
source "/Users/x/.openclaw/completions/openclaw.zsh"
