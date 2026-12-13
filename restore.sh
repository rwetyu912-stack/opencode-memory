#!/usr/bin/env bash
# Restore memory + chat arsip ke mesin baru (tanpa sudo).
# Usage: git clone <repo> && cd opencode-memory && ./restore.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS="$HOME/.config/opencode/AGENTS.md"
ARCHIVE_DIR="$HOME/.local/share/opencode/archive"
STAMP="$(date +%Y%m%d-%H%M%S)"

log() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }

mkdir -p "$(dirname "$AGENTS")" "$ARCHIVE_DIR"

if [[ -f "$AGENTS" ]]; then
    cp -a "$AGENTS" "$AGENTS.bak-$STAMP"
    log "Backup AGENTS.md lama: $AGENTS.bak-$STAMP"
fi

cp "$REPO_DIR/MEMORY.md" "$AGENTS"
log "Memory terpasang: $AGENTS"

cp "$REPO_DIR/CHAT.md" "$ARCHIVE_DIR/CHAT.md"
log "Chat arsip: $ARCHIVE_DIR/CHAT.md"

log "Selesai. OpenCode membaca AGENTS.md global otomatis di session berikutnya."
log "Kalau perlu paksa: /reload di TUI."
