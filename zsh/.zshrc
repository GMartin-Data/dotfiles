# ============================================================
# OH MY ZSH - Configuration de base
# ============================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# Plugins: git, autosuggestions, syntax-highlighting sont custom (installés dans $ZSH_CUSTOM)
# Les autres (z, sudo, fzf, history, docker, vi-mode) sont built-in Oh My Zsh
plugins=(git zsh-autosuggestions zsh-syntax-highlighting z sudo fzf history docker vi-mode alias-tips)

source $ZSH/oh-my-zsh.sh

# ============================================================
# SSH AGENT - Retient la passphrase en mémoire pour la session
# ============================================================
# Chromebook seulement : sous Ubuntu, le bureau fournit déjà un agent (SSH_AUTH_SOCK).
if [ -z "$SSH_AUTH_SOCK" ] && [ -f "$HOME/.ssh/id_github_chromebook" ]; then
  eval "$(ssh-agent -s)" > /dev/null
  ssh-add "$HOME/.ssh/id_github_chromebook"
fi

# ============================================================
# NVM - Node Version Manager
# ============================================================
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ============================================================
# UV - Gestionnaire de paquets Python (Astral)
# ============================================================
. "$HOME/.local/bin/env"

# ============================================================
# GOOGLE CLOUD SDK - CLI et autocomplétion
# ============================================================
if [ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/google-cloud-sdk/path.zsh.inc"; fi
if [ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/google-cloud-sdk/completion.zsh.inc"; fi

# ============================================================
# SBX - Docker Sandboxes (agents dans une microVM)
# ============================================================
export PATH="$HOME/.docker/sbx/bin:$PATH"

# ============================================================
# ALIASES PERSONNELS
# ============================================================
alias maintain='bash ~/scripts/maintenance.sh'
alias protect-main='bash ~/scripts/protect-main.sh'   # à lancer après la création d'un dépôt GitHub public
alias git='LC_ALL=C.UTF-8 git'   # git output in English (reading Claude Code transcripts)

# ============================================================
# GPG - Permet la saisie de passphrase dans le terminal
# ============================================================
export GPG_TTY=$(tty)

# Déverrouille la clé de signature pour une durée complète (gnupg/gpg-agent.conf) :
# à lancer avant de laisser une session Claude Code committer seule.
gpg-unlock() {
  gpgconf --reload gpg-agent   # vide le cache : la durée repart de zéro
  if echo test | gpg --local-user "$(git config user.signingkey)" --clearsign > /dev/null; then
    echo "Clé de signature déverrouillée jusqu'à $(date -d '+10 hours' '+%H:%M')."
  else
    echo "Clé de signature toujours verrouillée : les commits signés échoueront." >&2
    return 1
  fi
}

# ============================================================
# LOCAL - Secrets et réglages propres à la machine, hors dotfiles
# (ex. TECH_WATCH_MCP_TOKEN pour l'agent tech-watch) — fichier en 600
# ============================================================
[ -f "$HOME/.zshrc.local" ] && . "$HOME/.zshrc.local"
export LC_MESSAGES=en_US.UTF-8
