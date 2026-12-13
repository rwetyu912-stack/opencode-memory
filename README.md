# opencode-memory

Arsip **memory + chat** supaya nggak hilang pas install ulang / pindah device. 🧠

Repo ini menyimpan:

| File | Isi |
|---|---|
| `MEMORY.md` | Ringkasan semua keputusan, palet warna, layout, repo, keybind, dan kebiasaan kerja |
| `CHAT.md` | Transkrip sesi OpenCode lengkap (tool calls & reasoning dihilangkan) |
| `restore.sh` | Pasang `MEMORY.md` ke `~/.config/opencode/AGENTS.md` + simpan chat ke `~/.local/share/opencode/archive/` |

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

Lalu jalankan `/reload` di TUI kalau mau langsung aktif di session yang sedang berjalan.

## Update arsip

```bash
cd opencode-memory
# edit MEMORY.md / regenerate CHAT.md, lalu:
git add -A && git commit -m "update memory" && git push
```

## Catatan privasi

Token/password sudah di-redaksi dari `CHAT.md`. Jangan taruh kredensial baru di sini.

Repo terkait: [`mango-dotfiles`](https://github.com/rwetyu912-stack/mango-dotfiles) · [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles)
