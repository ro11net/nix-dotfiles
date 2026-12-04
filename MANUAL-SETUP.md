# Manual setup (things nix / Homebrew can't do)

Audit of the MacBook Pro, used to set up the Mac Studio. Do this **after** the first
`darwin-rebuild switch`, since that installs everything declarative.

## 1. Declared in the flake but not installed on the MacBook

Nothing missing. Every cask, brew and `masApps` entry in the flake is installed on the MacBook.

## 2. Installed here but NOT in the flake (declarative candidates)

These all have Homebrew casks (verified with `brew info --cask`). Add the ones you want on the Studio to `homebrew.casks`:

| App | Cask |
|-----|------|
| Linear | `linear-linear` |
| Bambu Studio | `bambu-studio` |
| Raspberry Pi Imager | `raspberry-pi-imager` |
| Shapr3D | `shapr3d` |
| Roam | `roam-research` |
| iLok License Manager | `ilok-license-manager` |
| Native Access | `native-access` |
| iZotope Product Portal | `izotope-product-portal` |
| Auto-Tune Central | `auto-tune-central` |

No cask exists for: Grafana.app, SoundFlow, UA Connect, Avid Link / Pro Tools, Melodyne, WalkMix Player, Muse, LUNA, Naturl Audio, VoiceAssist. Also not in flake: Google Docs/Sheets/Slides (Chrome web apps), StuffIt/Unarchiver (these are in `masApps`).

Stale references: the Dock list includes Gather, Roam, Linear, Emby, UAD Console. Anything not installed on the Studio leaves a dead Dock icon.

`yabai` and `skhd` have LaunchAgents in `~/Library/LaunchAgents` but are not installed (leftovers). Delete the plists or ignore.

## 3. Music production: manual, in this order

Everything below is vendor-installed, license-gated and not reproducible with nix. Install the vendor tool first, then sign in, then download.

### Licensing / installer apps (install first)
1. **iLok License Manager** (cask `ilok-license-manager`): sign in, activate the machine, move or authorize licenses. Many plugins below (Avid, Antares, others) can use iLok. Deactivate on the old machine if a license is machine-locked.
2. **Native Access** (cask `native-access`): Kontakt 8, Reaktor 6, Guitar Rig 7, Solid Bus Comp / Dynamics / EQ FX, Controller Editor, factory libraries (Session Guitarist/Bassist, Studio Drummer, Scarbee, Soul Sessions, Disco and Funk, Electric Keys, The Gentleman, etc.). The libraries are large (see section 4).
3. **iZotope Product Portal** (cask): RX 12 (Audio Editor Advanced), Ozone 12 Elements, Neutron 5 Elements, Nectar 4 Elements.
4. **Avid Link**: Pro Tools, AAX plugins (Avid, AIR Music Technology: Boom, Mini Grand, Structure, Xpand!2, Eleven, Reel Tape, etc.), Avid Audio Server, NoiseWorks / DynAssist via AvidLink pkg.
5. **UA Connect**: UAD DSP plug-ins and drivers (kext loader, `UAD Console`, `UAD Meter & Control Panel`). **Needs a System Settings > Privacy & Security approval for the system extension and a reboot**, and the Apollo / UAD hardware attached for DSP plugins. ~224 UAD AU components are installed here.
6. **Antares Auto-Tune Central** (cask): Auto-Tune Pro, Harmony Engine 4x, etc.
7. **Celemony Melodyne 5**: download installer from celemony.com, authorize.

### Plugins by vendor (download from the vendor)
Full per-plugin list with installer apps is in [PLUGINS.md](PLUGINS.md).

- **FabFilter:** Micro, One, Pro-C 3, Pro-DS, Pro-G, Pro-L 2, Pro-MB, Pro-Q 4, Pro-R 2, Saturn 2, Simplon, Timeless 3, Twin 3, Volcano 3 (AU, VST, VST3, CLAP, AAX). Serial-based.
- **Acon Digital**, **oeksound** (soothe3, spiff, bloom): installers plus license/login.
- **Nembrini Audio**, **Naturl Audio** (incl. AC-1 / AE-1 / AH-1 / AL-1 / AS-1 previews), **mvMeter2**, **NA Clon Minotaur**, **Audio Futures**, **Wave Alchemy**, **BLEASS**, **Sonnox**: vendor sites or their own managers.
- **Muse, LUNA, SoundFlow, VoiceAssist**: installed in `/Applications` here, with no cask. Reinstall from each vendor.
- **WalkMix Creator / WalkMix Player**, **Audinate Dante** (Dante Controller / Virtual Soundcard, `com.audinate.dante.ConMon` daemon): vendor installers.
- **Novation Launchkey Mini MK4 Logic integration** (Focusrite pkg): vendor installer.

### DAWs
- **Logic Pro 13**: via `masApps` (App Store sign-in required). Content: Logic > Sound Library > Download All Available Sounds; Apple Loops; `~/Music/Logic Pro Library.bundle` is ~50 GB. See section 4.
- **Pro Tools**: Avid Link, plus Avid account and a Pro Tools subscription or license; activate through iLok.
- **LUNA**: UA Connect, then LUNA download.
- **OnSong 2024**: `masApps`.

### Hardware, drivers, and permissions (can't be scripted)
- System extension approvals (UAD kext loader, Native Instruments NTK daemon): Privacy & Security, then reboot.
- **Full Disk Access, Accessibility, Microphone, Input Monitoring** for Logic, Pro Tools, UAD Console, SoundFlow, Slack, Zoom, Zed, etc. Granted per machine in System Settings > Privacy & Security (TCC database; cannot be declared).
- MIDI controllers and audio interface: Audio MIDI Setup (`/Applications/Utilities`): aggregate devices, sample rate, MIDI Configurations.
- Thunderbolt: UAD Apollo firmware, Avid Audio Server config.
- Logic and Pro Tools preferences, key commands, plugin manager scan (Logic scans AUs on first launch; Pro Tools validates AAX).

## 4. Data to copy (not config)

| What | Size | Where |
|------|------|-------|
| Logic projects and library | ~55 GB and ~50 GB | `~/Music/Logic`, `~/Music/Logic Pro Library.bundle` |
| Shared libraries (NI, Apple, third party) | ~54 GB | `/Users/Shared` |
| Avid / Pro Tools content and plugin data | ~13 GB | `/Library/Application Support/Avid` |
| Native Instruments data | ~2 GB | `/Library/Application Support/Native Instruments` |
| Wave Alchemy, Audio Music Apps, LUNA sessions | ~2.8 GB / 5.6 GB / 170 MB | `~/Music/...` |

Re-downloading through the vendor managers is usually safer than copying (receipts, licenses). Project folders belong in iCloud / external drive / Migration Assistant.

## 5. Non-music manual items
- **Sign-ins:** App Store (needed before `masApps` run), iCloud, Bitwarden, Google Drive, Slack, Linear, Obsidian, Firefox/Chrome/Brave sync, Spotify, Docker Desktop, Zoom.
- **Secrets / SSH:** `~/.ssh` (id_ed25519, plus keys for proxmox, ollama_server, nfc_writer, agent, config) and `age` keys for sops are NOT in the repo. Generate new keys on the Studio (preferred) and register them, or transfer securely. Do not commit.
- **Appgate SDP** (found in Application Support): VPN client; reinstall if still used.
- **Parallels Desktop VMs**: copy the VM files or recreate them.
- **`~/workspace`** repos: clone; `~/workspace/.gitconfig-dev` is linked by home-manager.
- **macOS defaults not in the flake:** Touch ID for sudo, keyboard repeat, trackpad, displays, Night Shift, login items, default browser, Sound output.
- **Docker Desktop**: first launch for privileged helpers (`com.docker.vmnetd`).
- **Determinate Nix**: install it first (`nix.enable = false` in the flake expects it).
