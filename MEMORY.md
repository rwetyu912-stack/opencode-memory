# Memory — Arch desktop & OpenCode

Global instructions untuk OpenCode. Disalin ke `~/.config/opencode/AGENTS.md` lewat `./restore.sh`.
Baca ini dulu kalau lanjut ngurus desktop user ini di mesin baru.

## Identitas & preferensi

- User: `topi`, hostname `malas`, home `/home/topi`.
- GitHub: `rwetyu912-stack`.
- Respons: **casual bahasa Indonesia** ("bro", santai, ringkas, pakai emoji secukupnya).
- Style desktop: **flat, tanpa glow/shadow**, sudut kotak, separator `│` pendek di tengah.
- **Border jendela dimatikan** (`border_px=0` di MangoWC, `border_width=0` di Umbriel) — user nggak mau "ring" di sekitar program.
- Kalau mengubah file di repo, **jalankan ulang `./install.sh`** supaya script di `~/.local/bin` ikut tersalin (pernah kejadian `shot` stale).
- Kalau mengubah config MangoWC, reload: `mmsg dispatch reload_config`.
- Hindari menyimpan password/token di file mana pun.
- Abbreviation Fish `oc` = `opencode mini` (UI minimal, dipakai karena user nggak suka gap/padding di TUI).

## Repo GitHub

- `https://github.com/rwetyu912-stack/mango-dotfiles` — MangoWC + Waybar + Mako + system theme.
- `https://github.com/rwetyu912-stack/umbriel-dotfiles` — Umbriel v1 (Noctalia) + Waybar.
- `https://github.com/rwetyu912-stack/opencode-memory` — MEMORY.md + CHAT.md + restore.sh (repo ini).
- Keduanya pakai struktur ID/EN (`README.md` / `README.en.md`, `docs/*.en.md`).

## Desktop sekarang

- Compositor aktif: **MangoWC 0.19.12**, Wayland, session `XDG_CURRENT_DESKTOP=mango`.
- Wallpaper permanen: `~/wallpaper/orange.png` via `swaybg.service` (`-m fill`).
- Waybar 0.16.0, layer top, height 24, opacity 1.
- Service enabled: `waybar.service`, `mako.service`, `swaybg.service`.
- Caps Lock **normal** (mapping `caps:escape` sudah dihapus).
- Emoji picker: `Super+.` → rofimoji → fuzzel → clipboard.
- Widget Waybar kiri antara workspace & window (dipisah `│`) sekarang `custom/host` yang nampilin `topi@malas ~` (tanpa `>`), dinamis dari `whoami` + `uname -n`. Modul `mango/layout` sudah tidak dipakai. User nggak mau bind/script ganti layout — jangan tambahin `setlayout`/`setlayout-all` lagi tanpa diminta.
- Screenshot (3 bind, tanpa duplikat):
  - `Super+S` → full (`grim`)
  - `Super+Alt+S` → window (`slurp -w`)
  - `Super+Ctrl+S` → area (`slurp`)
  - File: `~/Pictures/Screenshots/`, **auto-copy `image/png` ke clipboard** (`wl-copy`) → `Ctrl+V`.
- DMS/dux **sudah dihapus total** dari paket, config, dan repo. Jangan perkenalkan lagi.

## Palet `orange.png` (Waybar & system theme)

| Peran | Hex |
|---|---|
| Background bar / notif / terminal | `#2d120a` |
| Teks utama (orange di-lighten) | `#f8d9b6` |
| Aksen, user, workspace, kernel | `#e8810c` |
| Network / CPU | `#e37a0d` |
| Notif / RAM | `#d8670a` |
| Clock | `#cb5902` |
| Separator `│` (font 7px) | `#b64c03` |
| Workspace empty | `#b98567` |
| Urgent / disconnected | `#eea049` |
| Hover workspace | `#692202` |
| Border MangoWC | `0xb64c03ff` |
| Focus MangoWC | `0xe8810cff` |
| Urgent MangoWC | `0xeea049ff` |

Beberapa warna sengaja di-lighten dari orange asli supaya kontras tetap ≥ 4:1.

## Layout Waybar

- Kiri: `mango/workspaces │ custom/host │ mango/window` (widget `topi`-nya sudah dihapus, separator kiri workspace juga dihapus). `mango/workspaces` pakai `hide-empty: true` — workspace kosong hilang kecuali aktif (angka muncul abu-abu saat dipindah ke workspace baru).
- Kanan: `network │ notif │ kernel │ CPU │ RAM │ clock`
- Separator pakai glyph `│`, `font-size: 7px`, `font-weight: 400`, padding `0 5px`.
- Tidak ada modul `custom/logo` (placeholder logo sudah dihapus).
- CPU pakai ikon ``, RAM `󰍛` (jangan sama).
- Umbriel: module `umbriel/workspaces` + `umbriel/window`, `Mod+S/Alt+S/Ctrl+S`.

## System theme (ikut palet yang sama)

- Fuzzel `~/.config/fuzzel/fuzzel.ini` — dipakai juga oleh rofimoji.
- Foot `~/.config/foot/foot.ini` + `orange-colors.ini` (alpha 0.88).
- GTK3/GTK4: `settings.ini` (Papirus-Dark), `gtk.css`, `orange-colors.css`.
- Mako `~/.config/mako/config`: bg `#2d120a`, teks `#f8d9b6`, border `#e8810c`.
- Folder Thunar: Papirus disalin ke `~/.local/share/icons/` (user-local) + `papirus-orange` → warna `orange`, **tanpa sudo**.
- Entri launcher disembunyikan via `NoDisplay=true` di `~/.local/share/applications/`:
  `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `foot`, `footclient`, `foot-server`.
  **Jangan hapus paketnya** — `v4l-utils` dibutuhkan ffmpeg, `gpsd` dibutuhkan waybar, `hwloc` dibutuhkan onetbb.
- LocalSend: Flatpak user `org.localsend.localsend_app` 1.19.0 (flathub), tanpa sudo.

## Environment mesin referensi

- Arch Linux, kernel `7.3.7-arch1-1`, Xeon E3-1230 v2 (8 thread), AMD Oland XT (`amdgpu`), DP-1 1366x768.
- PipeWire 1.6.12 + WirePlumber 0.5.19, SDDM 0.21.0, Fish 4.9.3.
- Paket desktop hampir semuanya dari repo official `extra` (termasuk `umbriel`, `noctalia`, `librewolf`).
- AUR/manual: `paru-bin`, `localsend-bin` (sekarang pakai Flatpak), `papirus-folders`, `pcsx2-latest-bin`, `python-rembg`/pipx.
- `gh` CLI ada di `~/.local/bin/gh`, git pakai `gh auth git-credential`.

## Umbriel v1 (opsional, repo terpisah)

- Rilis 8 Des 2026, config TOML di `~/.config/umbriel/config.toml`.
- `Mod+.` = emoji picker; `window-consume-right` di-shift ke `Mod+Shift+.`.
- Layout default `dwindle` (bisa `scrolling`), 9 workspace di `[output.DP-1]`.
- Waybar module: `umbriel/workspaces`, `umbriel/window`.
- Validasi: `umbriel config validate`, reload: `umbriel msg config-reload`.

## Riwayat penting

- Awalnya pakai Niri + DMS. DMS dihapus total; semua fungsinya diganti script sendiri (`shot`, `clip-show`, `vol-osd`, `powermenu`, `rec-toggle`).
- Theme awal dari `mantap.png`, lalu pindah permanen ke `orange.png`.
- Dua repo GitHub dibuat ulang author-nya ke `rwetyu912-stack` (contributor lama dibersihkan).
- Umbriel tadinya folder di `mango-dotfiles`, lalu dipindah ke repo `umbriel-dotfiles` sendiri.
- Chat lengkap ada di `CHAT.md` di repo ini.
