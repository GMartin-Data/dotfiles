#!/usr/bin/env bash
# remind-docker-engine.sh — Daily reminder for tasks/docker-engine-2027-01.md.
# Reads the machine's state, so it cannot be ticked off by mistake: it comes back
# until the work is really done, then disables its own timer. It changes nothing else.
# Temporary: delete it with its two systemd units once the plan is finished.
set -euo pipefail

# The trigger is the end of nova_shop, seen here as the removal of its worktree.
# The date is only a safety net, in case the worktree is left behind.
NOVA_WORKTREE="$HOME/dotfiles-post-nova"
START=2027-01-07 # planned hand-in: 2027-01-06
PLAN="$HOME/dotfiles/tasks/docker-engine-2027-01.md"
DESKTOP_DISK="$HOME/.docker/desktop"
CONFIG_COPY="$HOME/.docker/config.json.avant-engine" # made by step 1 of the plan
today=${TODAY:-$(date +%F)}

# A failure (desktop not ready yet) makes systemd try again a minute later.
remind() { notify-send -u critical -a "Docker" "$1" "$2"; }

[[ -d "$NOVA_WORKTREE" && $today < $START ]] && exit 0

if [ "$(dpkg-query -W -f='${db:Status-Status}' docker-desktop 2> /dev/null)" = installed ]; then
  remind "Docker : passer à Engine" "Si nova_shop est rendu, ouvre Claude dans ~/dotfiles et tape :
« Déroule $PLAN »"
elif [ -d "$DESKTOP_DISK" ]; then
  if [ -e "$CONFIG_COPY" ]; then
    erase_from=$(date -d "$(stat -c %z "$CONFIG_COPY") +7 days" +%F)
    [[ $today < $erase_from ]] && exit 0
  fi
  remind "Docker : dernière étape" "Si tout va bien depuis une semaine, étape 6 (19 Go à libérer) :
« Déroule l'étape 6 de $PLAN »"
else
  notify-send -a "Docker" "Docker : migration terminée" "Ce rappel se désactive."
  systemctl --user disable --now remind-docker-engine.timer
fi
