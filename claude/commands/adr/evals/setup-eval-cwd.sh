#!/usr/bin/env bash
# Prepare a temporary CWD with the fixtures required by a given eval id.
# Usage: ./setup-eval-cwd.sh <eval-id> [target-dir]
# Prints the absolute path of the created CWD on stdout. Without a target, the
# CWD is created under /tmp. The target must not exist yet.
#
# This script only builds the CWD. The isolated HOME of the automated runs is
# built by run-campaign.sh.

set -euo pipefail

usage() {
    cat >&2 <<EOF
Usage: $0 <eval-id> [target-dir]

Eval ids (see adr.eval.json):
  numbering-empty-adr-dir        Empty adr/ directory (next ADR = 0001)
  numbering-with-gap             adr/ with 0001 + 0003 (next = 0004, gap kept)
  mode-interview-default         Empty adr/ ; /adr without --from-context
  mode-capture-from-context      Empty adr/ ; /adr --from-context
  supersession-bidirectional     adr/ with an Accepted ADR-0007 to supersede
  extends-existing-adr           adr/ with an Accepted ADR-0007 to extend
  immutability-body-refused      adr/ with an Accepted ADR-0007 (body edit attempt)
  no-source-trace-in-output      Empty adr/ ; checks generated header fields
EOF
    exit 2
}

[[ $# -eq 1 || $# -eq 2 ]] || usage

EVAL_ID="$1"
CWD="${2:-/tmp/adr-eval-${EVAL_ID}-$(date +%Y%m%d-%H%M%S)}"
[[ ! -e "$CWD" ]] || { echo "error: target already exists: $CWD" >&2; exit 1; }

# Writes an Accepted ADR-0007 fixture into $1/adr/.
write_adr_0007() {
    local dir="$1"
    mkdir -p "$dir/adr"
    cat > "$dir/adr/0007-pubsub-pour-async.md" <<'EOF'
# ADR-0007 : Choix de Pub/Sub pour la file d'attente async

Status: Accepted
Date: 2025-11-15

## Contexte

Le pipeline d'ingestion doit découpler la réception des événements de leur
traitement. Une file d'attente managée est nécessaire.

## Options considérées

- **Pub/Sub** : managé, scaling automatique, intégration GCP native.
- **Cloud Tasks** : managé, mais orienté tâches HTTP, throughput moindre.
- **Self-hosted RabbitMQ** : contrôle total, mais charge opérationnelle.

## Décision

Pub/Sub retenu pour le scaling automatique et l'intégration GCP native.

## Conséquences

- Découplage ingestion / traitement acquis.
- Dépendance forte au lock-in GCP acceptée.
EOF
}

case "$EVAL_ID" in
    numbering-empty-adr-dir | mode-interview-default | mode-capture-from-context | no-source-trace-in-output)
        mkdir -p "$CWD/adr"
        ;;

    numbering-with-gap)
        # The files must not name the gap: the agent may read them.
        mkdir -p "$CWD/adr"
        cat > "$CWD/adr/0001-choix-stack.md" <<'EOF'
# ADR-0001 : Choix de la stack

Status: Accepted
Date: 2025-10-01

## Contexte

Le projet démarre et doit fixer son langage et ses outils.

## Options considérées

- **Python avec uv** : langage connu de l'équipe, installation rapide.
- **Go** : exécutable unique, mais peu connu de l'équipe.

## Décision

Python avec uv, parce que l'équipe le connaît.

## Conséquences

- Tous les jobs partagent le même outillage.
EOF
        cat > "$CWD/adr/0003-pattern-async.md" <<'EOF'
# ADR-0003 : Pattern async

Status: Accepted
Date: 2025-10-20

## Contexte

Les jobs appellent des API lentes et passent leur temps à attendre.

## Options considérées

- **asyncio** : adapté à l'attente réseau, un seul processus.
- **Threads** : code plus simple, mais plus de mémoire.

## Décision

asyncio, parce que l'attente réseau domine.

## Conséquences

- Les bibliothèques clientes doivent être compatibles avec asyncio.
EOF
        ;;

    supersession-bidirectional | extends-existing-adr | immutability-body-refused)
        write_adr_0007 "$CWD"
        ;;

    *)
        echo "error: unknown eval id '$EVAL_ID'" >&2
        usage
        ;;
esac

echo "$CWD"
