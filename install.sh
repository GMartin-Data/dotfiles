#!/bin/bash
# =============================================================================
# install.sh — Création des symlinks vers les dotfiles
# =============================================================================

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
    local src="$1"
    local dst="$2"
    mkdir -p "$(dirname "$dst")"
    ln -sfn "$src" "$dst"
    echo "Linked: $dst → $src"
}

echo "=== Installation des dotfiles depuis $DOTFILES_DIR ==="

# --- Zsh ---
link "$DOTFILES_DIR/zsh/.zshrc"             "$HOME/.zshrc"

# --- Git ---
link "$DOTFILES_DIR/git/.gitconfig"         "$HOME/.gitconfig"

# --- GnuPG ---
# gpg avertit si son dossier est lisible par d'autres : droits posés ici.
link "$DOTFILES_DIR/gnupg/gpg-agent.conf"   "$HOME/.gnupg/gpg-agent.conf"
chmod 700 "$HOME/.gnupg"

# --- Scripts ---
link "$DOTFILES_DIR/scripts/maintenance.sh" "$HOME/scripts/maintenance.sh"
link "$DOTFILES_DIR/scripts/protect-main.sh" "$HOME/scripts/protect-main.sh"

# --- Sauvegarde ---
# Unités liées, pas activées : il faut d'abord configurer l'accès (README, « Sauvegardes »).
link "$DOTFILES_DIR/backup/backup-home.service" "$HOME/.config/systemd/user/backup-home.service"
link "$DOTFILES_DIR/backup/backup-home.timer"   "$HOME/.config/systemd/user/backup-home.timer"

# --- VS Code ---
link "$DOTFILES_DIR/vscode/settings.json"   "$HOME/.config/Code/User/settings.json"

# --- Claude Code ---
link "$DOTFILES_DIR/claude/CLAUDE.md"           "$HOME/.claude/CLAUDE.md"
link "$DOTFILES_DIR/claude/settings.json"        "$HOME/.claude/settings.json"

# Commands (fichiers individuels — le dossier peut contenir des fichiers gérés par Claude Code)
link "$DOTFILES_DIR/claude/commands/immunize.md"    "$HOME/.claude/commands/immunize.md"
link "$DOTFILES_DIR/claude/commands/catchup.md"    "$HOME/.claude/commands/catchup.md"
link "$DOTFILES_DIR/claude/commands/progress.md"    "$HOME/.claude/commands/progress.md"
link "$DOTFILES_DIR/claude/commands/prd.md"         "$HOME/.claude/commands/prd.md"
link "$DOTFILES_DIR/claude/commands/planning.md"    "$HOME/.claude/commands/planning.md"
link "$DOTFILES_DIR/claude/commands/adr.md"         "$HOME/.claude/commands/adr.md"
link "$DOTFILES_DIR/claude/commands/grill.md"       "$HOME/.claude/commands/grill.md"

# Hooks (fichiers individuels — même raison)
link "$DOTFILES_DIR/claude/hooks/block-force-push.sh"        "$HOME/.claude/hooks/block-force-push.sh"
link "$DOTFILES_DIR/claude/hooks/block-rm-rf.sh"             "$HOME/.claude/hooks/block-rm-rf.sh"
link "$DOTFILES_DIR/claude/hooks/block-dbt.sh"               "$HOME/.claude/hooks/block-dbt.sh"
link "$DOTFILES_DIR/claude/hooks/protect_env.py"             "$HOME/.claude/hooks/protect_env.py"
link "$DOTFILES_DIR/claude/hooks/ruff-check.sh"              "$HOME/.claude/hooks/ruff-check.sh"

# Skills (dossiers entiers — chaque skill est un dossier isolé qu'on contrôle)
link "$DOTFILES_DIR/claude/skills/teach"        "$HOME/.claude/skills/teach"
link "$DOTFILES_DIR/claude/skills/code-mentor"  "$HOME/.claude/skills/code-mentor"
link "$DOTFILES_DIR/claude/skills/dp-coach"     "$HOME/.claude/skills/dp-coach"
link "$DOTFILES_DIR/claude/skills/coach-pedagogique" "$HOME/.claude/skills/coach-pedagogique"
link "$DOTFILES_DIR/claude/skills/code-review"  "$HOME/.claude/skills/code-review"
link "$DOTFILES_DIR/claude/skills/feynman-mentor" "$HOME/.claude/skills/feynman-mentor"
link "$DOTFILES_DIR/claude/skills/claude-md"      "$HOME/.claude/skills/claude-md"
link "$DOTFILES_DIR/claude/skills/tech-watch"     "$HOME/.claude/skills/tech-watch"

# Rules (fichiers individuels — glob-scoped, chargés à la demande par Claude Code)
link "$DOTFILES_DIR/claude/rules/python.md"     "$HOME/.claude/rules/python.md"
link "$DOTFILES_DIR/claude/rules/dbt-sql.md"    "$HOME/.claude/rules/dbt-sql.md"
link "$DOTFILES_DIR/claude/rules/terraform.md"  "$HOME/.claude/rules/terraform.md"

# Agents (fichiers individuels)
link "$DOTFILES_DIR/claude/agents/dbt.md"               "$HOME/.claude/agents/dbt.md"
link "$DOTFILES_DIR/claude/agents/tech-watch.md"        "$HOME/.claude/agents/tech-watch.md"

# Serveurs MCP (dossiers entiers — projets uv autonomes, .venv local hors git)
link "$DOTFILES_DIR/claude/mcp/dbt-enveloppe"           "$HOME/.claude/mcp/dbt-enveloppe"

# --- Purge des liens morts ---
# Un fichier retiré du repo (command, skill, hook, rule, agent) laisse son symlink
# pendant dans ~/.claude sur les autres machines. On ne retire que les liens CASSÉS
# dont la cible est dans ce dépôt : jamais un lien sain, jamais un lien fait à la
# main vers ailleurs.
for dir in commands skills hooks rules agents; do
    [ -d "$HOME/.claude/$dir" ] || continue
    find "$HOME/.claude/$dir" -mindepth 1 -maxdepth 1 -xtype l -lname "$DOTFILES_DIR/*" -print -delete \
        | sed 's/^/Removed (lien mort) : /'
done

# Environnement du serveur dbt-enveloppe : l'agent dbt le lance avec `uv run --no-sync`,
# qui ne crée rien — sans ce sync, le serveur ne démarre pas et l'agent n'a aucun outil.
if command -v uv >/dev/null 2>&1; then
    uv sync --frozen --project "$DOTFILES_DIR/claude/mcp/dbt-enveloppe"
    echo "Synced: $DOTFILES_DIR/claude/mcp/dbt-enveloppe/.venv"
else
    echo "ATTENTION : uv introuvable — le serveur MCP de l'agent dbt n'a pas d'environnement." >&2
    echo "            Installe uv puis lance : uv sync --frozen --project $DOTFILES_DIR/claude/mcp/dbt-enveloppe" >&2
fi

echo ""
echo "=== Symlinks créés. ==="
echo "Lance 'source ~/.zshrc' pour recharger le shell."