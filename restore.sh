#!/usr/bin/env bash
# Restore memory + chat arsip + wallpaper ke mesin baru (tanpa sudo).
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
log "Chat arsip lama: $ARCHIVE_DIR/CHAT.md"

if [[ -d "$REPO_DIR/chats" ]]; then
    mkdir -p "$ARCHIVE_DIR/chats"
    cp "$REPO_DIR"/chats/*.md "$ARCHIVE_DIR/chats/" 2>/dev/null || true
    log "Chat arsip (chats/): $ARCHIVE_DIR/chats/ ($(ls "$REPO_DIR"/chats/*.md 2>/dev/null | wc -l) file)"
fi

if [[ -d "$REPO_DIR/wallpaper" ]]; then
    mkdir -p "$HOME/wallpaper"
    cp "$REPO_DIR"/wallpaper/* "$HOME/wallpaper/" 2>/dev/null || true
    log "Wallpaper: $HOME/wallpaper/ ($(ls "$REPO_DIR"/wallpaper 2>/dev/null | wc -l) file)"
fi

log "Selesai. OpenCode membaca AGENTS.md global otomatis di session berikutnya."
log "Kalau perlu paksa: /reload di TUI."
