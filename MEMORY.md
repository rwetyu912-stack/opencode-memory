# Memory — Arch desktop & OpenCode

Global instructions untuk OpenCode. Disalin ke `~/.config/opencode/AGENTS.md` lewat `./restore.sh` (atau manual `cp`).
Baca ini dulu kalau lanjut ngurus desktop user ini di mesin baru.
Update terakhir: **15 Des 2026**.

## Identitas & preferensi

- User: `topi`, hostname `malas`, home `/home/topi`.
- GitHub: `rwetyu912-stack`.
- Respons: **casual bahasa Indonesia** ("bro", santai, ringkas, pakai emoji secukupnya).
- Style desktop: **flat, tanpa glow/shadow**, sudut kotak, separator `│` pendek di tengah.
- **Border jendela dimatikan** (`border_px=0` di MangoWC, `border_width=0` di Umbriel) — user nggak mau "ring" di sekitar program.
- Satu-satunya pengecualian "mewah" yang disetujui user: transparansi tipis Foot (`alpha=0.92`) + blur MangoWC. Jangan bikin opaque, jangan bikin lebih kaca dari itu.
- Kalau mengubah file di repo, **jalankan ulang `./install.sh`** supaya script di `~/.local/bin` ikut tersalin (pernah kejadian `shot` stale).
- Kalau mengubah config MangoWC, reload: `mmsg dispatch reload_config`.
- Hindari menyimpan password/token di file mana pun. Repo `opencode-memory` ini **public** — anggap semua yang masuk sini publik.
- Abbreviation Fish `oc` = `opencode mini` (UI minimal, dipakai karena user nggak suka gap/padding di TUI).
- User nggak mau bind/script ganti layout MangoWC (`setlayout` dll) — fitur itu pernah dibuat, dites jalan, lalu **dihapus total atas permintaan user**. Jangan tambahin lagi tanpa diminta.
- Fitur `term-area` (terminal melayang seukuran area slurp) juga pernah dibuat lalu **dihapus total**. Jangan hidupkan lagi tanpa diminta.

## Repo GitHub

- `https://github.com/rwetyu912-stack/mango-dotfiles` — MangoWC + Waybar + Mako + system theme (Arch, repo utama, aktif).
- `https://github.com/rwetyu912-stack/mango-dotfiles-void` — porting Void Linux dari repo di atas (runit/xbps, autostart `exec_once`). Dibuat 15 Des 2026, **belum dites di instalasi Void beneran** (mesin ini masih Arch).
- `https://github.com/rwetyu912-stack/umbriel-dotfiles` — Umbriel v1 (Noctalia) + Waybar.
- `https://github.com/rwetyu912-stack/mango-iso` — source ISO installer MangoWC Arch (`archiso-mango/` di lokal) + GitHub Release.
- `https://github.com/rwetyu912-stack/opencode-memory` — MEMORY.md + CHAT.md + chats/ + wallpaper/ + restore.sh (repo ini, **public**).
- Repo dotfiles pakai struktur ID/EN (`README.md` / `README.en.md`, `docs/*.en.md`).
- Koleksi wallpaper user (12 file, 8,8M di `~/wallpaper/`) di-backup ke **semua** repo di atas: `mango-dotfiles` (`a9f2eae`), `mango-dotfiles-void` (`8094561`), `umbriel-dotfiles` (`d0ea2d2`), `opencode-memory` (`4f75432`). `install.sh` tiap repo dotfiles sekarang menyalin **semua** file di `wallpaper/`, bukan cuma `orange.png`.
- Repo `backup-arch-2026` (private) sempat dibuat saat persiapan backup pre-Void, tapi **upload dibatalkan user** — isinya 0 KB kosong dan gagal dihapus otomatis (token `gh` nggak punya scope `delete_repo`; hapus manual di web kalau mau bersih). Folder lokalnya `~/backup-important/` (~838M, ada `.git` tanpa remote) masih ada di disk, **tidak ter-upload ke mana pun**. Jangan push itu tanpa permintaan eksplisit baru.

## Desktop sekarang (Arch, mesin referensi)

- Compositor aktif: **MangoWC 0.19.15** (`mmsg get version` → `0.19.15(release)`), Wayland, session `XDG_CURRENT_DESKTOP=mango`.
- Wallpaper permanen: **`~/wallpaper/hujan.png`** via `swaybg.service` (`-m fill`). Unit-nya selalu nunjuk symlink stabil **`~/wallpaper/current.png`** (bukan file langsung) supaya `install.sh` yang nyalin unit dari repo nggak bikin wallpaper balik ke `orange.png` pas reboot/reinstall — `set-wallpaper` tinggal ganti symlink-nya, `install.sh` membuat symlink itu di instalasi fresh (→ `hujan.png`). Ganti tema = `set-wallpaper <file.png>` (script di `bin/set-wallpaper`, terinstall ke `~/.local/bin/`).
- Waybar 0.16.0, layer top, height 24, opacity 1, background `rgba(5, 20, 42, 1)`.
- Service enabled: `waybar.service`, `mako.service`, `swaybg.service`.
- Caps Lock **normal** (mapping `caps:escape` sudah dihapus).
- Emoji picker: `Super+.` → rofimoji → fuzzel → clipboard.
- Screenshot (3 bind, tanpa duplikat):
  - `Super+S` → full (`grim`)
  - `Super+Alt+S` → window (`slurp -w`)
  - `Super+Ctrl+S` → area (`slurp`)
  - File: `~/Pictures/Screenshots/`, **auto-copy `image/png` ke clipboard** (`wl-copy`) → `Ctrl+V`.
- DMS/dux **sudah dihapus total** dari paket, config, dan repo. Jangan perkenalkan lagi.
- AI CLI yang tersisa cuma **`agy` 1.5.30 + `opencode` v2.5.1**. `codex`, `qwen`, `freebuff`, `@deepseek-ai/dsh` (npm-global, ~1,5 GB) sudah dihapus 15 Des atas pilihan user — jangan install ulang tanpa diminta. Folder sisa `~/.codex`, `~/.qwen` masih ada, penghapusan ditawarkan belum dijawab.

### MangoWC config aktif (`~/.config/mango/config.conf`, mirror di repo)

- `border_px=0`, gaps simetris `gap_inner/outer_horizontal/vertical = 4` (asimetri visual dari atas cuma karena Waybar 24px + gap = 28px).
- Animasi **semua mati**: `animations=0`, `layer_animations=0`, `animation_fade_in/out=0`. Eyecandy cuma blur (`blur=1`).
- Floating snap **nyala**: `enable_floating_snap=1`, `snap_distance=30`.
- Layout default permanen lewat `tag_rule=id:*,layout_name:tile` (bukan runtime `setlayout`).
- Focus window: `SUPER+H/L` (+ `J/K`/panah). Pindah workspace: `SUPER+Left/Right` = `viewtoleft,0` / `viewtoright,0`. Pindah posisi window: `SUPER+SHIFT+J/K/H/L`. Floating toggle: `SUPER+SHIFT+Space` / `SUPER+SHIFT+T`.
- 14 layout tersedia dari `mmsg get layouts`: tile(T), scroller(S), grid(G), monocle(M), deck(K), center_tile(CT), right_tile(RT), vertical_scroller(VS), vertical_tile(VT), vertical_grid(VG), vertical_deck(VK), dwindle(DW), fair(F), vertical_fair(VF). Runtime bind ganti layout sudah dihapus atas permintaan user (lihat catatan preferensi).

## Palet aktif `hujan.png` (sinkron via `set-wallpaper`)

Sumber kebenaran: `~/.config/mango-theme/palette.conf` (digenerate `set-wallpaper`, terakhir 2026-12-15 07:00).

| Peran | Hex |
|---|---|
| bg (`#05142A` = `rgba(5, 20, 42, 1)`) | `#05142A` |
| text | `#E7DAAC` |
| accent / focus MangoWC `0x648D94ff` | `#648D94` |
| network | `#4F7A85` |
| RAM | `#51666C` |
| clock | `#2A5367` |
| separator `│` / border MangoWC `0x142F4Aff` | `#142F4A` |
| workspace empty | `#A2AC97` |
| urgent `0xE7DAACff` | `#E7DAAC` |
| hover | `#1D3244` |

`set-wallpaper` mengekstrak warna dominan pakai histogram ImageMagick (`magick ... -resize 5% -colors 8 histogram:info:-`), memverifikasi kontras ≥ 4:1, lalu menyinkronkan: swaybg.service path, Waybar (hex **dan** `rgba()` — bug lama: bg rgba sempat kelewat), Fuzzel, MangoWC (per baris kunci `border_color`/`focus_color`/`urgent_color`, format `0xRRGGBBAA`), Foot (per key), Mako, GTK3/GTK4, Fish, Swaylock, Papirus. Idempotent pakai placeholder token. Fuzzel `prompt`/`placeholder` di `[main]` harus tetap `>` / `Cari aplikasi...` (pernah ke-clobber replace warna: `prompt=#...ff` di `[main]` itu salah — yang warna cuma di section style).

Palet `orange.png` lama (bg `#2d120a`, aksen `#e8810c`, teks `#f8d9b6`, dst.) adalah riwayat — masih terdokumentasi di `CHAT.md`/`chats/` dan folder `wallpaper/orange.png` tetap disimpan sebagai file, tapi **bukan tema aktif**. Folder Papirus sekarang warna **`bluegrey`** (script-nya masih bernama `papirus-orange` demi kompatibilitas, isinya set `bluegrey`).

## Layout Waybar

- Kiri: `mango/workspaces │ custom/host │(sep6 kondisional) mango/window`. `custom/host` = `topi@malas ~` dinamis dari `whoami` + `uname -n` (interval 3600). `custom/sep6` kondisional: script cek `mmsg get focusing-client` (`is_visible:true` + appid non-kosong) — separator hilang saat workspace kosong. Interval 1.
- Kanan: `network │ notif │ kernel │ CPU │ RAM │ clock`
- `mango/workspaces` aktif **tanpa** key `hide-empty` (default modul). Modul `mango/layout` sudah tidak dipakai dan **jangan ditambahkan lagi tanpa diminta**.
- Separator pakai glyph `│`, `font-size: 7px`, `font-weight: 400`, padding `0 5px` (di `style.css`).
- Tidak ada modul `custom/logo`.
- CPU pakai ikon `` + script `waybar-cpu`, RAM `󰍛 {used:.2f}G` (2 desimal, suffix G tetap, tanpa banding kapasitas).
- Umbriel: module `umbriel/workspaces` + `umbriel/window`, `Mod+S/Alt+S/Ctrl+S`.

## System theme (ikut palet aktif)

- Fuzzel `~/.config/fuzzel/fuzzel.ini` — dipakai juga oleh rofimoji. `prompt=>`, `placeholder=Cari aplikasi...` di `[main]`.
- Foot `~/.config/foot/foot.ini` + `orange-colors.ini` (**`alpha=0.92`** + blur MangoWC). Slot ANSI terang (`regular2` `#A2AC97`, `regular5` `#8A9284`, `regular4` `#75928F`) sengaja di-lighten ≥4,5:1 demi keterbacaan. Foot/fish yang lagi kebuka nggak berubah warna sampai dibuka ulang — normal.
- GTK3/GTK4: `settings.ini` (Papirus-Dark), `gtk.css`, `orange-colors.css` (nama file legacy, isinya palet aktif).
- Mako `~/.config/mako/config`: padding 12, bg/teks/border ikut palet aktif.
- Folder Thunar: Papirus disalin ke `~/.local/share/icons/` (user-local) + `papirus-orange` → warna `bluegrey`, **tanpa sudo**.
- Entri launcher disembunyikan via `NoDisplay=true` di `~/.local/share/applications/`:
  `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `foot`, `footclient`, `foot-server`, `assistant`, `designer`, `linguist`, `qdbusviewer`.
  **Jangan hapus paketnya** — `v4l-utils` dibutuhkan ffmpeg, `gpsd` dibutuhkan waybar, `hwloc` dibutuhkan onetbb.
- LocalSend: Flatpak user `org.localsend.localsend_app` 1.19.0 (flathub), tanpa sudo.
- **LibreWolf sudah balik stock/default pabrik** (preset `user.js` + `chrome.css` flat pernah dibuat lalu dihapus total dari profil & repo; `prefs.js` dibersihkan 15 baris preset, backup `prefs.js.pre-stock.bak` di folder profil). Jangan pasang preset lagi tanpa diminta. Bookmark/password/extension tidak disentuh.

## Fastfetch

- Sistem backup: config aktif disalin ke `config/fastfetch/config.jsonc` di repo; script **`apply-fastfetch`** menerapkannya (auto-backup config aktif dulu, deteksi no-change). Terdaftar di `install.sh`.
- Config sudah di-ultra-short-kan: modul title & separator **dihapus**, label maks 3 karakter: `OS`, `Krn`, `WM`, `Trm`, `CPU`, `GPU`, `RAM`.

## Environment mesin referensi

- Arch Linux, kernel `7.3.8-arch1-1`, Xeon E3-1230 v2 (8 thread), AMD Oland XT (`amdgpu`), DP-1 1366x768. (Laptop Ryzen 5 2500U/Vega 8 dipakai buat tes ISO.)
- PipeWire 1.6.12 + WirePlumber 0.5.19, SDDM 0.21.0, Fish 4.9.3.
- OpenCode v2.5.1 (`~/.opencode/bin/opencode`), DB di `~/.local/share/opencode/opencode.db` (skema v2: tabel `session_v2` + `event`, bukan `session`/`message` lama).
- Paket desktop hampir semuanya dari repo official `extra` (termasuk `umbriel`, `noctalia`, `librewolf`).
- AUR/manual: `paru-bin`, `papirus-folders`, `pcsx2-latest-bin`, `python-rembg`/pipx.
- `gh` CLI ada di `~/.local/bin/gh` (auth `rwetyu912-stack`, **tanpa scope `delete_repo`**), git pakai `gh auth git-credential`.
- `sudo` di sesi agent butuh password; pola yang dipakai: `SUDO_ASKPASS=/tmp/opencode/askpass-fuzzel.sh sudo -A` (popup fuzzel). Script askpass itu ephemeral di `/tmp`.

## ISO MangoWC (`mango-iso`)

- Source lokal: `~/archiso-mango/`, repo GitHub `rwetyu912-stack/mango-iso`.
- Release terakhir: **`v2026.12.14`** (~1,71 GiB, SHA-512 di file `.sha512`), di bawah limit aset GitHub 2 GiB. Trim dari target awal: buang `base-devel`, `librewolf`, `mpv`, `flatpak`, font JetBrainsMono Nerd → Hack Nerd; tambah `linux-firmware-intel` + `sof-firmware` biar jalan di laptop Ryzen.
- Installer `mango-install` = TUI (disk/partition/install). Build output ke `~/out` user home walau dijalankan pakai `sudo` (sudah diperbaiki di `build.sh`).
- Boot terverifikasi bare-metal Xeon+Oland XT dan laptop Ryzen 5 2500U/Vega 8. Flash pakai `dd`.

## Void Linux (porting, belum migrasi)

- 15 Des 2026 user memutuskan target porting = **Void Linux** (rolling terkurasi, rasa stable), setelah sempat mempertimbangkan Alpine edge, openSUSE Slowroll, dan Artix. Arch di PC ini **masih aktif** — migrasi belum terjadi.
- Repo `mango-dotfiles-void` (`~/mango-dotfiles-void`) adalah salinan `mango-dotfiles` yang dirombak:
  - Autostart systemd user service → **`exec_once`** (swaybg, waybar, mako) di `config/mango/config.conf`. `set-wallpaper` versi Void memperbarui baris `exec_once` swaybg + restart proses langsung (`pkill`/`setsid`), tanpa systemd.
  - `powermenu`: `loginctl` (elogind) didahulukan, fallback `sudo zzzy`/`reboot`/`poweroff`.
  - `install.sh`: cek paket xbps (bukan `systemctl`), blok enable-service diganti petunjuk runit (`seatd`, `dbus`, `sddm` ke `/var/service/`, group `seat,video,audio`), `install -Dm755` diganti `mkdir -p` + `cp` + `chmod` (portabel BusyBox-style).
  - Dibuang: `config/systemd/` + extras khusus systemd (`journal-cap`, `switch-network`, `peras-disk`, `zram-max`). `setup-qylock` teks restart → `sv restart sddm`.
  - Nama paket Void terverifikasi dari index repo resmi (`xbps` repodata), **bukan tebakan**: MangoWC = **`mangowc` 0.19.15_1** (masih nama lama — jangan klaim "tidak ada di Void"), `Waybar` & `Thunar` kapital, `fish-shell` (bukan `fish`), plus ada `rofimoji`, `cliphist`, `papirus-folders`, `qt6ct`, `swaylock`, `fastfetch` 2.72.0 — stack desktop lengkap. Kernel seri **`linux7.3` 7.3.8_1** ada di repo (7.3.9 upstream nyusul), firmware dipecah per vendor (`linux-firmware-amd`, `linux-firmware-intel`, versi 20260810).
  - Yang tidak ada padanan Void: LibreWolf (pakai `firefox-esr` atau tarball manual), `doas` (ada `opendoas`), `zzz` paket (ada `zzzy` binary).
- Sudah dites: `bash -n` semua script + simulasi `install.sh` ke HOME sandbox kosong (lolos, `exec_once` terpasang, nol folder systemd). Belum dites di Void beneran — risiko tersisa di alur seatd/SDDM/group `seat`.

## Umbriel v1 (opsional, repo terpisah)

- Rilis 8 Des 2026, config TOML di `~/.config/umbriel/config.toml`.
- `Mod+.` = emoji picker; `window-consume-right` di-shift ke `Mod+Shift+.`.
- Layout default `dwindle` (bisa `scrolling`), 9 workspace di `[output.DP-1]`.
- Waybar module: `umbriel/workspaces`, `umbriel/window`.
- Validasi: `umbriel config validate`, reload: `umbriel msg config-reload`.

## Backup chat OpenCode (repo ini)

- Arsip lama `CHAT.md` = sesi `ses_dc40f085effeHLc83Bsd9R3lZL` ("Konfigurasi Niri, Nano, dan Fish", 3–13 Des). Tetap disimpan apa adanya.
- 15 Des 2026 semua sesi top-level di-export ke folder **`chats/`** (8 file `.md`, total ~460K): termasuk sesi aktif `ses_d8fdabe07ffeEStevKdVBpsv9f` ("Upload ISO ke GitHub release", dibuat 13 Des 23:03 WIB, export snapshot 15 Des ~14:02 WIB — pesan **setelah** export tidak ikut, termasuk tugas backup ini sendiri selesai).
- Cara export yang benar di OpenCode **v2.5.1**: `opencode session export <session-id>` (subcommand di bawah `session`). **Bukan** `opencode export <id>` — itu error "Unexpected positional argument" (top-level nggak punya subcommand export).
- Format: markdown teks-bersih seperti `CHAT.md` lama — cuma pesan user + teks assistant yang kelihatan; tool calls, reasoning, dan pesan system/synthetic/idle dibuang. JSON mentah (`session export` tanpa flag) ukurannya 6,5 MB buat sesi aktif dan isinya tool output + file data → **sengaja tidak di-commit ke repo public ini**. Flag `--sanitize` juga tidak dipakai: di v2.5.1 dia me-redact **semua** teks jadi `[redacted:text:...]`, tidak berguna sebagai arsip.
- Struktur JSON v2: `messages[]` per pesan, user di field `text`, assistant di `content[]` parts (`type: text|reasoning|tool`). Konversi ambil `type=="text"` saja.
- Sebelum push sudah di-scan pola kredensial (`ghp_`, `github_pat_`, `sk-`, `AKIA`, private key, `token=...`) — bersih (hanya kata "password/token" sebagai pembahasan).
- `restore.sh` versi baru juga menyalin `chats/` → `~/.local/share/opencode/archive/chats/` dan `wallpaper/` → `~/wallpaper/` (versi lama cuma `CHAT.md`).

## Riwayat penting

- Awalnya pakai Niri + DMS. DMS dihapus total; semua fungsinya diganti script sendiri (`shot`, `clip-show`, `vol-osd`, `powermenu`, `rec-toggle`).
- Tema awal dari `mantap.png`, lalu `orange.png`, lalu permanen (sejak 15 Des) **`hujan.png`** via `set-wallpaper`.
- Dua repo GitHub dibuat ulang author-nya ke `rwetyu912-stack` (contributor lama dibersihkan).
- Umbriel tadinya folder di `mango-dotfiles`, lalu dipindah ke repo `umbriel-dotfiles` sendiri.
- 14 Des 2026: ISO MangoWC dirilis `v2026.12.14` ke `mango-iso` (commit source `c8a5230`), eksperimen `mangobar` direvert, Waybar tetap bar utama.
- 15 Des 2026 rangkaian polish: `set-wallpaper` + tema hujan sinkron semua aplikasi; bind `SUPER+Left/Right` jadi pindah workspace; LibreWolf balik stock; fastfetch backup system + label ultra-short; floating snap nyala; semua animasi MangoWC dimatikan (blur tetap); fuzzel prompt/placeholder diperbaiki; AI CLI berlebih dibersihkan (tersisa `agy` + `opencode`); Waybar `sep6` kondisional + mako padding 12; fitur `term-area` dan layout-bind/widget dibuat-dites-lalu-dihapus total atas permintaan user.
- 15 Des 2026: Distro target porting diputuskan **Void Linux** (setelah Alpine/Slowroll/Artix dipertimbangkan dan MangoWC terverifikasi ada di Void sebagai `mangowc` 0.19.15 — klaim awal "Void tidak punya" itu salah karena nama paketnya masih nama lama). Repo `mango-dotfiles-void` dibuat & dipush (`7f9917c`, lanjut wallpaper `8094561`).
- 15 Des 2026: Backup selektif pre-Void (`~/backup-important`, 435M: dokumen, foto, wallpaper, rekaman, profil LibreWolf tersaring, config, save PCSX2/PPSSPP, BIOS, info paket) sempat dibuat dan repo private `backup-arch-2026` sempat terbuat (0 KB), lalu **dibatalkan user di tengah upload** — tidak ada yang ter-upload, remote lokal dicabut, repo kosong di GitHub masih ada (lihat catatan repo). Backup wallpaper 12 file ke 4 repo dotfiles/memory tetap jalan sesuai permintaan setelahnya.
- 15 Des 2026: `MEMORY.md` ini ditulis ulang (versi sebelumnya 13 Des) + semua sesi OpenCode di-export ke `chats/` di repo ini.
- 15 Des 2026 (audit stabilitas dotfiles): ketemu unit `swaybg.service` di repo masih template `orange.png` (proses jalan pakai `hujan.png` dari hasil `set-wallpaper`, tapi unit balik orange pas reboot/install ulang) → diperbaiki pakai symlink stabil `~/wallpaper/current.png` di `set-wallpaper` + `install.sh` + unit repo (`mango-dotfiles` `7d6e14a`). Audit juga membersihkan sisa failed-state `mangobar.service` (eksperimen revert, unit sudah tidak ada). Hasil audit: semua config repo == live, semua script `bash -n` OK dan terinstall identik, semua bind punya binary/script ada, validasi fuzzel/Waybar-JSON/fish/fastfetch lolos, sandbox install fresh lolos.
- Chat lengkap: `CHAT.md` (sesi lama) + `chats/` (semua sesi, snapshot 15 Des 2026) di repo ini.
