# opencode-memory

Arsip **memory + chat** supaya nggak hilang pas install ulang / pindah device. 🧠

Repo ini menyimpan:

| File | Isi |
|---|---|
| `MEMORY.md` | Ringkasan semua keputusan, palet warna, layout, repo, keybind, dan kebiasaan kerja |
| `CHAT.md` | Transkrip sesi OpenCode lama (3–13 Des 2026, tool calls & reasoning dihilangkan) |
| `chats/` | Transkrip semua sesi top-level (snapshot export 15 Des 2026, format sama) |
| `wallpaper/` | Koleksi wallpaper user (12 file) |
| `restore.sh` | Pasang `MEMORY.md` ke `~/.config/opencode/AGENTS.md` + simpan chat & wallpaper ke folder arsip/`~/wallpaper/` |

Kenapa `AGENTS.md`? OpenCode membaca file global `~/.config/opencode/AGENTS.md` di semua workspace — jadi "memori" ini otomatis dipakai asisten di mesin baru. Ref: <https://opencode.ai/docs/instructions/>.

## Restore di mesin baru

```bash
git clone https://github.com/rwetyu912-stack/opencode-memory.git
cd opencode-memory
./restore.sh
```

Script akan:
- backup `AGENTS.md` lama (kalau ada) ke `AGENTS.md.bak-<timestamp>`
- menyalin `MEMORY.md` → `~/.config/opencode/AGENTS.md`
- menyalin `CHAT.md` → `~/.local/share/opencode/archive/CHAT.md`
- menyalin `chats/*.md` → `~/.local/share/opencode/archive/chats/`
- menyalin `wallpaper/*` → `~/wallpaper/`

Lalu jalankan `/reload` di TUI kalau mau langsung aktif di session yang sedang berjalan.

## Update arsip

```bash
cd opencode-memory
# edit MEMORY.md, lalu export chat sesi aktif (beri session ID-nya):
opencode session export <session-id> > /tmp/opencode/session.json
# convert JSON → markdown teks-bersih, taruh di chats/, lalu:
git add -A && git commit -m "update memory" && git push
```

Catatan export (OpenCode v2.5.1): perintahnya `opencode session export <id>` (bukan `opencode export <id>`). Jangan pakai `--sanitize` buat arsip baca — dia me-redact semua teks. JSON mentah jangan di-commit ke repo public ini (isinya tool output & file data); commit versi markdownnya saja. Snapshot dibuat saat export — pesan setelahnya tidak ikut.

## Catatan privasi

Repo ini **public**. Token/password sudah di-scan & tidak ditemukan di `CHAT.md`/`chats/` (hanya kata "password/token" sebagai pembahasan). Jangan taruh kredensial baru di sini, dan sebelum push arsip baru scan dulu pola `ghp_`, `github_pat_`, `sk-`, private key.

Repo terkait: [`mango-dotfiles`](https://github.com/rwetyu912-stack/mango-dotfiles) · [`mango-dotfiles-void`](https://github.com/rwetyu912-stack/mango-dotfiles-void) · [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles) · [`mango-iso`](https://github.com/rwetyu912-stack/mango-iso)
