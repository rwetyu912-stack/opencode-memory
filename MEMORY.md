# Memory — Void Linux desktop & OpenCode

Global instructions untuk OpenCode. Disalin ke `~/.config/opencode/AGENTS.md` lewat `./restore.sh` (atau manual `cp`).
Baca ini dulu kalau lanjut ngurus desktop user ini di mesin baru.
Update terakhir: **16 Des 2026** (migrasi Arch → Void sudah terjadi; rewrite Gentoo selesai di level repo, belum migrasi).

## Identitas & preferensi

- User: `topi`, hostname `malas`, home `/home/topi`.
- GitHub: `rwetyu912-stack`.
- Respons: **casual bahasa Indonesia** ("bro", santai, ringkas, pakai emoji secukupnya).
- Style desktop: **flat, tanpa glow/shadow**, sudut kotak, separator `│` pendek di tengah.
- **Border jendela dimatikan** (`border_px=0` di MangoWM) — user nggak mau "ring" di sekitar program.
- Satu-satunya pengecualian "mewah" yang disetujui user: transparansi tipis Foot (`alpha=0.92`) + blur MangoWM. Jangan bikin opaque, jangan bikin lebih kaca dari itu.
- Kalau mengubah file di repo, **jalankan ulang `./install.sh`** supaya script di `~/.local/bin` ikut tersalin (pernah kejadian `shot` stale).
- Kalau mengubah config MangoWM, reload: `mmsg dispatch reload_config`.
- Hindari menyimpan password/token di file mana pun. Repo `opencode-memory` ini **public** — anggap semua yang masuk sini publik.
- Abbreviation Fish `oc` = `opencode` (di Void; dulu `opencode mini` di Arch).
- User nggak mau bind/script ganti layout MangoWM (`setlayout` dll) — fitur itu pernah dibuat, dites jalan, lalu **dihapus total atas permintaan user**. Jangan tambahin lagi tanpa diminta.
- Fitur `term-area` (terminal melayang seukuran area slurp) juga pernah dibuat lalu **dihapus total**. Jangan hidupkan lagi tanpa diminta.
- **Password sudo sudah diganti user** — jangan minta, jangan simpan, jangan echo. Semua perintah root dijalankan user sendiri di terminalnya; agent cuma kasih perintahnya.
- **Jangan kill/restart proses sesi** (audio, browser, compositor) tanpa izin eksplisit user.
- **GRUB dibiarkan default pabrik Void.** Tema GRUB "hujan" bikin error boot (16 Des); default langsung normal. **Jangan rerun `~/.local/bin/optimize-grub`** dan jangan pasang tema GRUB lagi tanpa diminta.

## Repo GitHub

- `https://github.com/rwetyu912-stack/mango-dotfiles-void` — **repo aktif/main sekarang**: MangoWM + Waybar + Mako + system theme untuk **Void Linux** (runit, `exec_once`). Mesin referensi sudah Void beneran sejak ~15-16 Des.
- `https://github.com/rwetyu912-stack/mango-dotfiles-gentoo` — **baru, 16 Des 2026**: rewrite Gentoo/OpenRC binary-first dari Void. Lokal di `~/mango-dotfiles-gentoo`, commit `86bf528` **sudah ter-push 16 Des** (repo GitHub dibuat via `gh repo create`, remote `origin` diarahkan ke repo ini). `setup.sh` **belum pernah dijalankan di Gentoo beneran**; `install.sh` lolos sandbox. Baca `README.md` + `docs/GENTOO.md` repo itu sebelum ngutak-atik.
- `https://github.com/rwetyu912-stack/mango-dotfiles` — versi **Arch** (sejarah/arsip, tidak lagi dipakai harian).
- `https://github.com/rwetyu912-stack/umbriel-dotfiles` — Umbriel v1 (Noctalia) + Waybar (arsip, sekarang tidak dipakai).
- `https://github.com/rwetyu912-stack/mango-iso` — source ISO installer MangoWM Arch (`archiso-mango/` di lokal) + GitHub Release.
- `https://github.com/rwetyu912-stack/opencode-memory` — MEMORY.md + CHAT.md + chats/ + wallpaper/ + restore.sh (repo ini, **public**).
- Repo dotfiles pakai struktur ID/EN (`README.md` / `README.en.md`, `docs/*.en.md`).
- Koleksi wallpaper user (12 file di `~/wallpaper/`) di-backup ke semua repo dotfiles + memory (`install.sh` menyalin **semua** file di `wallpaper/`, bukan cuma `orange.png`). Di repo Gentoo ikut ter-commit via salinan Void (`8094561` di lineage-nya).
- Repo `backup-arch-2026` (private) sempat dibuat saat persiapan backup pre-Void, upload dibatalkan user — isinya 0 KB kosong di GitHub dan gagal dihapus otomatis (token lama nggak punya scope `delete_repo`; hapus manual di web kalau mau bersih). Folder lokal `~/backup-important/` (~838M, `.git` tanpa remote) **tidak ter-upload ke mana pun**. Jangan push tanpa permintaan eksplisit baru.

## Desktop sekarang (Void Linux, mesin referensi — BUKAN Arch lagi)

- **Void Linux**, kernel `7.3.9_1`, runit (bukan systemd). Hostname `malas`, user `topi`.
- Compositor: **MangoWC 0.19.15** (`mmsg get version` → `0.19.15(release)`), Wayland, `XDG_CURRENT_DESKTOP=mango`.
- Login: **greetd + tuigreet** di VT7 (`/etc/greetd/config.toml`: `vt=7`, command `tuigreet --time --remember --sessions /usr/share/wayland-sessions`, user `_greeter`). Jalur SDDM/Weston temporer sudah dibuang total. `seatd` + `dbus` + `elogind` service di `/var/service`; user di grup `seat,video,audio,input`.
- Wallpaper permanen: **`~/wallpaper/hujan.png`** via symlink stabil **`~/wallpaper/current.png`**. Autostart **bukan** systemd user service — swaybg/Waybar/Mako jalan dari **`exec_once`** di `config/mango/config.conf`. `set-wallpaper` mengganti symlink + restart proses langsung (`pkill`/`setsid`), `install.sh` membuat symlink itu di instalasi fresh (→ `hujan.png`). Ganti tema = `set-wallpaper <file.png>` (`bin/set-wallpaper` → `~/.local/bin/`).
- Waybar 0.16.0, layer top, height **24**, opacity 1, background `rgba(5, 20, 42, 1)`.
- Caps Lock **normal** (mapping `caps:escape` sudah dihapus).
- Emoji picker: `Super+.` → rofimoji → fuzzel → clipboard.
- Screenshot (3 bind, tanpa duplikat): `Super+S` full (`grim`), `Super+Alt+S` window (geometri fokus dari `mmsg get focusing-client`, fallback `slurp`), `Super+Ctrl+S` area (`slurp`, batal = keluar tanpa file). File: `~/Pictures/Screenshots/`, auto-copy `image/png` ke clipboard (`wl-copy`) → `Ctrl+V`.
- DMS/dux **dihapus total** — jangan perkenalkan lagi. Umbriel juga tidak dipakai lagi (arsip).
- **Flatpak sudah dihapus total 16 Des** atas permintaan eksplisit user (LibreWolf Flatpak `io.gitlab.librewolf-community` + runtime-nya ~2,6GB dibuang; binary `flatpak` hilang, sisa `/var/lib/flatpak` skeleton kosong 92K root-owned — boleh dibersihkan pakai sudo kapan-kapan, bukan blocker). Konsekuensinya LocalSend Flatpak juga ikut hilang. Jangan install Flatpak lagi tanpa diminta.
- AI CLI di Void: **cuma `opencode` v2.5.1** (`~/.opencode/bin/opencode`). `agy`/`codex`/`qwen` dll **tidak ada di Void** (itu setup Arch lama) — jangan install ulang tanpa diminta.
- **`gh` CLI di Void = paket `github-cli` (`xbps-install github-cli`, BUKAN `gh` — itu nama Arch), terpasang 16 Des versi 2.107.0_1.** Auth aktif sebagai `rwetyu912-stack` (`~/.config/gh/hosts.yml`, git protocol https, scopes `repo,gist,workflow,read:org`). Push dari sesi agent jalan normal. **Jangan pernah echo token** dari hosts.yml; kalau perlu status cukup `gh auth status`.

### MangoWM config aktif (`~/.config/mango/config.conf`, mirror di repo Void)

- `border_px=0`, gaps simetris `gap_inner/outer_horizontal/vertical = 4` (asimetri visual dari atas cuma karena Waybar 24px + gap = 28px).
- Animasi **semua mati**: `animations=0`, `layer_animations=0`, `animation_fade_in/out=0`. Eyecandy cuma blur (`blur=1`).
- Floating snap **nyala**: `enable_floating_snap=1`, `snap_distance=30`.
- `XDG_DATA_DIRS=/usr/local/share:/usr/share` (export Flatpak sudah dicabut 16 Des).
- Layout default permanen lewat `tag_rule=id:*,layout_name:tile` (bukan runtime `setlayout`).
- Focus window: `SUPER+H/L` (+ `J/K`/panah). Pindah workspace: `SUPER+Left/Right` = `viewtoleft,0` / `viewtoright,0`. Pindah posisi window: `SUPER+SHIFT+J/K/H/L`. Floating toggle: `SUPER+SHIFT+Space` / `SUPER+SHIFT+T`.
- 14 layout tersedia dari `mmsg get layouts`: tile(T), scroller(S), grid(G), monocle(M), deck(K), center_tile(CT), right_tile(RT), vertical_scroller(VS), vertical_tile(VT), vertical_grid(VG), vertical_deck(VK), dwindle(DW), fair(F), vertical_fair(VF). Runtime bind ganti layout sudah dihapus atas permintaan user.

## Palet aktif `hujan.png` (sinkron via `set-wallpaper`)

Sumber kebenaran: `~/.config/mango-theme/palette.conf` (digenerate `set-wallpaper`).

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

`set-wallpaper` mengekstrak warna dominan pakai histogram ImageMagick, memverifikasi kontras ≥ 4:1, lalu menyinkronkan: symlink `current.png` + baris `exec_once` swaybg, Waybar (hex **dan** `rgba()`), Fuzzel, MangoWM (format `0xRRGGBBAA`), Foot (per key), Mako, GTK3/GTK4, Fish, swaylock, Papirus. Idempotent pakai placeholder token. Fuzzel `prompt`/`placeholder` di `[main]` harus tetap `>` / `Cari aplikasi...` (yang warna cuma di section style).

Palet `orange.png` lama adalah riwayat — file-nya tetap disimpan, tapi **bukan tema aktif**. Folder Papirus warnanya **`bluegrey`** (script-nya masih bernama `papirus-orange` demi kompatibilitas).

## Layout Waybar

- Kiri: `mango/workspaces │ custom/host │ custom/sep6 │ mango/window`. `custom/host` = `topi@malas ~` dinamis dari `whoami` + `uname -n` (interval 3600). **`custom/sep6` sekarang statis** (format `│`, tanpa exec/interval — versi kondisional lama sudah diganti 16 Des; separator tidak pernah hilang).
- Kanan: `network │ notif │ kernel │ CPU │ RAM │ clock`
- `mango/workspaces` aktif **tanpa** key `hide-empty` (default modul). Modul `mango/layout` tidak dipakai dan **jangan ditambahkan lagi tanpa diminta**.
- Separator pakai glyph `│`, `font-size: 7px`, `font-weight: 400`, padding `0 5px` (di `style.css`).
- Tidak ada modul `custom/logo`. Action NetworkManager `nmcli` yang rusak sudah dibuang (jaringan Void = dhcpcd + wpa_supplicant).
- CPU pakai ikon + script `waybar-cpu`, RAM `󰍛 {used:.2f}G` (2 desimal, suffix G tetap, tanpa banding kapasitas).

## System theme (ikut palet aktif)

- Fuzzel `~/.config/fuzzel/fuzzel.ini` — dipakai juga oleh rofimoji. `prompt=>`, `placeholder=Cari aplikasi...` di `[main]`.
- Foot `~/.config/foot/foot.ini` + `orange-colors.ini` (**`alpha=0.92`** + blur MangoWM). Slot ANSI terang sengaja di-lighten ≥4,5:1 demi keterbacaan. Foot/fish yang lagi kebuka nggak berubah warna sampai dibuka ulang — normal.
- GTK3/GTK4: `settings.ini` (Papirus-Dark), `gtk.css`, `orange-colors.css` (nama file legacy, isinya palet aktif).
- Mako `~/.config/mako/config`: padding 12, bg/teks/border ikut palet aktif.
- Folder Thunar: Papirus disalin ke `~/.local/share/icons/` (user-local) + `papirus-orange` → `bluegrey`, **tanpa sudo**.
- Entri launcher disembunyikan via `NoDisplay=true` di `~/.local/share/applications/`: `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `foot`, `footclient`, `foot-server`, `assistant`, `designer`, `linguist`, `qdbusviewer`. **Jangan hapus paketnya**.

## Browser & diagnosa lag Firefox (hasil bedah 16 Des — JANGAN ulang dari nol)

- Browser harian sekarang: **Firefox native Void `firefox-162.0_1`** (`/usr/sbin/firefox`, "Mozilla Firefox 162.0"), bukan ESR, bukan LibreWolf. Profil XDG: `~/.config/mozilla/firefox/qy7w9178.default-default` (132MB; storage 86MB). Extension aktif: uBlock Origin 1.77.4, enhanced-h264ify 2.2.1, Auto Tab Discard 0.7.7, Adaptive Tab Bar Colour 4.4.1 — semua ringan. `prefs.js` **tidak** punya override `gfx.webrender`/`layers.acceleration`/VAAPI.
- Bukti dari `saved-telemetry-pings` di profil (firmware Firefox sendiri): adapter `AMD Radeon R5 340 (radeonsi, oland, ACO)`, `GPUActive:true`, `features.webrender=available`, `hwCompositing=available` → **render GPU beneran hidup, bukan llvmpipe**. Tapi `wrCompositor: blocklisted:FEATURE_FAILURE_WEBRENDER_COMPOSITOR_DISABLED` → jalur present khusus WebRender dimatiin blocklist, present lewat jalur GL biasa (copy lebih banyak per frame) — ini biang stutter hover/scroll "sewaktu-waktu". Mesa shader cache masih kurus (3,1MB/235 file) = hitch kompilasi shader on-the-fly sampai penuh.
- **Ranking biang lag (terbukti):** (1) **Cold I/O HDD** — `libxul.so` 182MB + `omni.ja` 102MB + profil 132MB di-page-in dari HDD 7200rpm tiap cache dingin; video cold-launch LibreWolf: window blank ~10s, gap frame 1,84s, I/O pressure sempat `some avg300=11.76`. Bukan fragmentasi (libxul 1 extent), bukan error disk (dmesg bersih). (2) **`wf-recorder` software libx264** yang encode + nulis ke HDD yang sama saat ngukur — penguat di semua video pengukuran (CPU 36-38% cuma buat hover New Tab). FPS kontainer bukan ukuran mulus desktop yang akurat (damage mode). (3) Present-path blocklist di atas + shader cache tipis. Faktor kecil: Auto Tab Discard (tab dibangunkan ulang), swappiness 180, decode NTP sponsored/thumbnail.
- Tes lanjutan yang disepakati urutannya: A/B launch dingin-vs-hangat **tanpa recorder**; SSD kalau mau (1) hilang total; baru pertimbangkan `user.js` anti-sponsored-NTP / paksa WebRender — **hanya dengan bukti `about:support` Graphics** (Compositing/WebRender/GL vendor-renderer/HW decoding), jangan paksa preference buta. Next evidence yang masih kurang: screenshot `about:support` dari user.
- Video bukti tersimpan: `~/Videos/Recordings/rec-2026-12-16_11-46-19.mp4` (cold launch), `rec-2026-12-16_11-55-36.mp4` (hover + recorder).

## Performa sistem (sudah diterapkan user 16 Des — jangan diulang/dibalik tanpa diminta)

- **HDD squeeze SUDAH TERPASANG dan terverifikasi live:** scheduler `[bfq]`, `read_ahead_kb=2048`, mount root `rw,noatime` (fstab `defaults,noatime` + backup `/etc/fstab.bak-hdd-*`), sysctl `vm.dirty_background_ratio=5`, `vm.dirty_ratio=10`, `vm.dirty_expire_centisecs=1500`, `vm.vfs_cache_pressure=50` (`/etc/sysctl.d/98-hdd-writeback.conf` + udev rule `60-hdd-squeeze.rules`). Script sumber: `~/hdd-squeeze.sh`, mirror di `extras/hdd-squeeze.sh` repo Void & Gentoo. I/O pressure idle turun ke ~1,5%. `hdparm`/`smartctl` tidak terinstall (APM/SMART belum terverifikasi — opsional).
- **zram NYALA lagi** (service `zramen`: `/dev/zram0` 5.8GiB zstd, prio 32767, pemakaian kecil puluhan MB) dengan **`vm.swappiness=180`** di `/etc/sysctl.d/99-zram.conf` — dinilai terlalu agresif; rekomendasi yang sudah disampaikan: turunkan ke 60 (belum dikonfirmasi dijalankan user). zram satu-satunya swap (fstab tidak ada swap disk).
- GRUB sekarang **default Void tanpa tema** (di-restore user pakai `~/.local/bin/reset-grub-default`, sumber backup tertua `/etc/default/grub.bak-20261216-103230`); boot normal lagi. Governor `schedutil` intel_cpufreq normal, suhu GPU ~43°C, RAM pressure 0 — bukan biang lag.

## Fastfetch

- Sistem backup: config aktif disalin ke `config/fastfetch/config.jsonc` di repo; script **`apply-fastfetch`** menerapkannya (auto-backup config aktif dulu, deteksi no-change). Di repo Gentoo `REPO` sudah diarahkan ke `~/mango-dotfiles-gentoo`. Terdaftar di `install.sh`.
- Config sudah di-ultra-short-kan: modul title & separator **dihapus**, label maks 3 karakter: `OS`, `Krn`, `WM`, `Trm`, `CPU`, `GPU`, `RAM`.

## Environment mesin referensi (Void)

- Void Linux, kernel `7.3.9_1`, Xeon E3-1230 v2 (8 thread, Ivy Bridge — **tidak ada AVX2**), AMD Oland XT / Radeon R5 340 (`amdgpu`, `radeonsi`), DP-1 1366x768. HDD `WDC WD5000AZLX-08K2TA0` 465,8GB, root XFS `/dev/sda2` (~26GB kepakai dari 465GB). RAM 8GB.
- PipeWire + WirePlumber per-sesi D-Bus, Fish 4.9.3, MangoWC 0.19.15, Waybar 0.16.0.
- OpenCode v2.5.1 (`~/.opencode/bin/opencode`), DB di `~/.local/share/opencode/opencode.db` (skema v2: `session_v2` + `event`).
- Jaringan: `dhcpcd` + `wpa_supplicant` (sengaja **bukan** NetworkManager).
- `sudo` di sesi agent butuh password user — pola lama askpass fuzzel itu era Arch; sekarang user menjalankan perintah root sendiri. Repo lokal `mango-dotfiles-void` working tree-nya membawa perbaikan live yang belum tentu ter-commit/push semua (mis. `shot` geometri `mmsg`, `rec-toggle` guard, `set-wallpaper` symlink) — cek `git status` sebelum mengasumsikan repo == live.

## Void Linux (sudah migrasi — bukan porting lagi)

- Migrasi Arch → Void **sudah terjadi** (~15-16 Des 2026); repo `mango-dotfiles-void` adalah mirror live-nya.
  - Autostart systemd user service → **`exec_once`** (swaybg, waybar, mako) di `config/mango/config.conf`; `set-wallpaper` pakai symlink stabil `current.png` + restart proses langsung, tanpa systemd.
  - `powermenu`: `loginctl` (elogind) didahulukan, fallback `sudo zzzy`/`reboot`/`poweroff`. Menu punya Logout (bersihin child process lalu quit sesi).
  - `install.sh`: cek paket xbps, petunjuk enable service runit, `mkdir -p` + `cp` + `chmod` (portabel).
  - Paket terverifikasi dari repodata resmi: MangoWC = **`mangowc` 0.19.15_1**, `Waybar`/`Thunar` kapital, `fish-shell`, `rofimoji`, `cliphist`, `papirus-folders`, `swaylock`, `fastfetch` 2.72.0, kernel seri `linux7.3`. Yang tak ada padanan persis: LibreWolf (→ Firefox native), `doas` (ada `opendoas`), paket `zzz` (ada binary `zzzy`).
- Login manager final: **greetd + tuigreet** (SDDM/Weston temporer dibuang). Risiko lama (seatd/SDDM) sudah lewat — login terbukti naik ke desktop MangoWM.

## Gentoo (rewrite selesai di repo, MIGRASI BELUM — 16 Des 2026)

- Keputusan user 16 Des: target berikutnya **Gentoo**, **binary-first — dilarang bikin user compile gede** ("gile pake compile 🗿"). Pintu masuknya: repo `mango-dotfiles-gentoo` (`~/mango-dotfiles-gentoo`, commit `86bf528`, push pending — lihat Repo GitHub).
- **MangoWM di Gentoo ADA tapi di overlay GURU** (`gui-wm/mangowm` + `gui-libs/scenefx`, `~amd64`) — bukan `::gentoo`, **tidak ada binpkg resmi**. Strategi `setup.sh`: compile sekali kecil itu saja dengan `--buildpkg` (binpkg lokal di PKGDIR), instalasi berikutnya `emerge -k`. Ebuild live `=…-9999` di-mask (`package.mask/mangowm-live`) supaya update tidak nyangkut versi live.
- Binhost resmi: `https://distfiles.gentoo.org/releases/amd64/binpackages/23.0/x86-64/` — **baseline x86-64, BUKAN x86-64-v3** (Ivy Bridge user tidak punya AVX2; binpkg v3 = SIGILL). Profile wajib 23.0. Paket inti di-emerge `--getbinpkgonly` (gagal terang, tidak diam-diam compile); yang pra-biner resmi: `www-client/firefox-bin`, `sys-kernel/gentoo-kernel-bin`.
- Struktur repo Gentoo: **`setup.sh` (root)** = binhost + GURU + paket binary + mangowm + config greetd + grup `seat,video,audio,input` + service OpenRC (`dbus elogind seatd greetd dhcpcd wpa_supplicant`); **`install.sh` (user)** = dotfiles/script/wallpaper sama seperti Void (+ `config/greetd/config.toml`). `sddm-sync`/`setup-qylock`/`optimize-grub` **dibuang**; `powermenu` fallback suspend = D-Bus login1 (tidak ada `zzz` di Gentoo); abbr Fish `i/r/u/s/o` = emerge verbs; `extras/hdd-squeeze.sh` ikut. Urutan pasang + troubleshooting: `README.md` §3-4 dan `docs/GENTOO.md` repo itu — **baca itu sebelum bantu migrasi Gentoo**, jangan ngarang dari memory.
- Status tes: `bash -n` semua script OK, `fish --no-execute` OK, sandbox `install.sh` ke HOME kosong lolos (symlink `current.png → hujan.png`, 6 `exec_once`, semua script terinstall). **Belum** dites di Gentoo beneran — risiko tersisa: ketersediaan binpkg per atom di snapshot binhost (`--getbinpkgonly` akan berhenti jelas; fallback per paket `emerge --getbinpkg <atom>`), alur seatd/elogind/PAM greetd, nama sesi di `/usr/share/wayland-sessions/`.
- Prinsip yang dibawa dari Void: GRUB **default tanpa tema**, Waybar 24px + sep6 statis, `exec_once` autostart (tanpa systemd user service), zram sadar (swappiness 60, bukan 180), jaringan dhcpcd+wpa_supplicant.

## ISO MangoWC (`mango-iso`, arsip Arch)

- Source lokal: `~/archiso-mango/`, repo GitHub `rwetyu912-stack/mango-iso`. Release terakhir: **`v2026.12.14`** (~1,71 GiB, SHA-512 di file `.sha512`). Installer `mango-install` = TUI. Boot terverifikasi Xeon+Oland XT dan Ryzen 5 2500U/Vega 8. Flash pakai `dd`. (ISO tidak schema untuk Void/Gentoo — arsip saja kecuali user minta update.)

## Umbriel v1 (arsip, repo terpisah)

- Rilis 8 Des 2026, config TOML di `~/.config/umbriel/config.toml`. Layout default `dwindle`, module Waybar `umbriel/workspaces` + `umbriel/window`. Tidak dipakai di Void sekarang; jangan hidupkan lagi tanpa diminta.

## Backup chat OpenCode (repo ini)

- Arsip lama `CHAT.md` = sesi `ses_dc40f085effeHLc83Bsd9R3lZL` ("Konfigurasi Niri, Nano, dan Fish", 3–13 Des). Tetap disimpan apa adanya.
- Order export benar di OpenCode **v2.5.1**: `opencode session export <session-id>` (subcommand di bawah `session`). **Bukan** `opencode export <id>` — error "Unexpected positional argument".
- Format `chats/`: markdown teks-bersih — cuma pesan user + teks assistant yang kelihatan; tool calls, reasoning, system/synthetic/idle dibuang. JSON mentah **sengaja tidak di-commit** (gede + isinya tool output/file data). Flag `--sanitize` tidak dipakai (me-redact semua teks). Struktur JSON v2: `messages[]`, user di field `text`, assistant di `content[]` parts (`type: text|reasoning|tool`) — ambil `type=="text"` saja.
- Sebelum push selalu scan pola kredensial (`ghp_`, `github_pat_`, `sk-`, `AKIA`, private key, `token=...`).
- `restore.sh` menyalin `chats/` → `~/.local/share/opencode/archive/chats/` dan `wallpaper/` → `~/wallpaper/`.
- Snapshot 15 Des 2026: 8 sesi lama era Arch. Di DB Void (mesin baru) ada 3 sesi lagi (mulai 15 Des): "Menambahkan memori ke OpenCode" + 2× "Greeting" (yang terakhir sesi panjang Void polish/GRUB/Flatpak purge/diagnosa Firefox/rewrite Gentoo) — di-export ulang 16 Des ke `chats/` (file berawalan `2026-12-15_ses_d86...`). Pesan setelah export snapshot selalu tidak ikut (termasuk tugasnya sendiri).

## Riwayat penting

- Awalnya Niri + DMS. DMS dihapus total; fungsinya diganti script sendiri (`shot`, `clip-show`, `vol-osd`, `powermenu`, `rec-toggle`).
- Tema: `mantap.png` → `orange.png` → permanen sejak 15 Des **`hujan.png`** via `set-wallpaper`. Fix stabilitas 15 Des (`mango-dotfiles` `7d6e14a`): symlink `~/wallpaper/current.png` supaya install ulang/reboot tidak balik ke `orange.png`.
- 14 Des 2026: ISO MangoWC `v2026.12.14` dirilis ke `mango-iso`; Waybar tetap bar utama (eksperimen mangobar direvert).
- 15 Des 2026: rangkaian polish Arch (palet hujan sinkron semua aplikasi, bind workspace, animasi mati, floating snap, fastfetch label ultra-short, AI CLI dibersihkan) + audit stabilitas dotfiles (semua config repo == live, sandbox lolos, `bash -n` OK).
- 15 Des 2026: target porting diputuskan **Void Linux**; repo `mango-dotfiles-void` dibuat (`7f9917c` → `8094561`). Backup selektif pre-Void (`~/backup-important`) dibuat tapi upload **dibatalkan user** di tengah jalan — tidak ada yang ter-upload.
- 15-16 Des 2026: **migrasi ke Void beneran terjadi** (runit, greetd+tuigreet final menggantikan SDDM temporer), semua dotfiles live di Void.
- 16 Des 2026: **tema GRUB bikin boot error → GRUB default pabrik langsung normal** (`reset-grub-default`; `optimize-grub` dilarang dipakai ulang). **HDD squeeze diterapkan** (bfq/noatime/2MB readahead/writeback halus). **LibreWolf + Flatpak dihapus total**; browser harian = Firefox native 162. **Diagnosa lag Firefox selesai** (ranking di atas: cold HDD > wf-recorder > present-path blocklist). Waybar `sep6` dibuat statis; action `nmcli` rusak dibuang.
- 16 Des 2026: **rewrite Gentoo** (`mango-dotfiles-gentoo` commit `86bf528`): `setup.sh` binary-first + GURU mangowm, `install.sh` user, docs terstruktur ID/EN (`README`, `docs/GENTOO|PACKAGES|SYSTEM|THEME|WAYBAR`). Repo GitHub dibuat via `gh` (Void package `github-cli`) dan langsung ter-push; memory `11363c6` ikut ter-push hari yang sama.
- Chat lengkap: `CHAT.md` (sesi lama) + `chats/` (snapshot sesi-sesi, terbaru 16 Des 2026) di repo ini.
