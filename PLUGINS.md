# Plugin inventory (MacBook Pro, for Mac Studio setup)

Generated from `/Library/Audio/Plug-Ins` (AU, VST, VST3, CLAP), the Avid AAX folder, installer receipts (`pkgutil`), and each plugin's bundle metadata. None of this is installable with nix or Homebrew: every item below comes from a vendor installer and most are license-gated.

**What this can and can't tell you.** Installed plugins are known for certain. Which ones are *licensed* is not stored on this Mac in a readable form (licenses live in your vendor accounts, on the iLok, or on the Apollo). For UAD I included a usage check against your Logic projects, described in the UAD section. The Pro Tools `.ptx` and LUNA sessions could not be read, so usage in those is not counted.

## 1. Install order

1. **iLok License Manager**, then sign in. (cask: `ilok-license-manager`)
2. **Native Access** (cask: `native-access`)
3. **iZotope Product Portal** (cask: `izotope-product-portal`)
4. **Auto-Tune Central** (cask: `auto-tune-central`)
5. **Avid Link** (no cask: avid.com download)
6. **UA Connect** (no cask: uaudio.com download), reboot after approving system extensions
7. Individual vendor installers for everything marked "vendor site" below
8. Open Logic Pro and let it scan Audio Units; open Pro Tools and let it validate AAX

## 2. Non-UAD plugins by vendor

| Vendor | Plugins | Formats | Get it from |
|--------|---------|---------|-------------|
| FabFilter | Micro, One, Pro-C 3, Pro-DS, Pro-G, Pro-L 2, Pro-MB, Pro-Q 4, Pro-R 2, Saturn 2, Simplon, Timeless 3, Twin 3, Volcano 3 | AU, VST, VST3, CLAP, AAX | fabfilter.com (log in, download each, enter license key). Pro-Q 4 and Pro-R 2 are seen in your Logic projects. |
| Native Instruments | Kontakt 8, Reaktor 6, Guitar Rig 7, Solid Bus Comp, Solid Dynamics, Solid EQ | AU, VST3, AAX | Native Access. Kontakt and Solid are seen in your projects. Also installs the factory libraries (Section 4). |
| iZotope | RX 12 (Audio Editor Advanced, ~25 RX 12 module plugins), Ozone 12 Elements, Neutron 5 Elements, Nectar 4 Elements | AU, VST3, AAX | iZotope Product Portal (Elements are the free tier; RX 12 needs its serial or an account license) |
| Antares | Auto-Tune Pro, Auto-Tune (Core), Harmony Engine 4x, Metamorph, Auto-Tune Hybrid (AAX) | AU, VST3, AAX | Auto-Tune Central (also `Antares Central.app`). Auto-Tune is seen in your projects. |
| Celemony | Melodyne 5 (plugin + standalone, ARA) | AU, VST3, AAX | celemony.com installer, authorize on the new machine. Seen in your projects. |
| oeksound | soothe3, spiff, bloom | AU, VST3, AAX | oeksound.com installer, then sign in/license. soothe3 is seen in 19 projects. |
| Acon Digital | Verberate 2 | AAX (Application Support also present) | acondigital.com installer |
| Nembrini Audio | NA Clon Minotaur | AU, VST, VST3, AAX | nembriniaudio.com installer (also puts data in `/Applications/Nembrini Audio`) |
| TBProAudio | mvMeter2 | AU, VST, VST3, AAX | tbproaudio.de installer. Seen in your projects. |
| NoiseWorks | DynAssist, VoiceAssist (plugin + `VoiceAssist.app`) | VST3, AAX | NoiseWorks site; the AAX comes as an Avid Link package. Both seen in your projects. |
| Safari Pedals | TimeMachine | VST3, AAX | safaripedals.com |
| Audio Futures | WalkMix Creator / WalkMix Player | VST3, AAX | Audio Futures installer (`com.AudioFutures.WalkMixCreator`). `WalkMix Player.app` is a separate app. |
| Muse | MusePlugin, MuseRecordingPlugin (plus `Muse.app`) | VST3, AAX | Vendor not confirmed (bundle id `com.Muse`); check `Muse.app` About |
| BLEASS | Arpeggiator for Pro Tools | AAX | bleassapps.com |
| Naturl Audio | AC-1, AE-1 / AE-1a / AE-1p, AH-1, AL-1, AS-1 (Alpha and Preview builds) | AU, VST3, AAX | **Looks like your own in-development plugins** (`audio.naturl.*` bundle ids, `Naturl Audio` volume, `proxmox_naturl` SSH key). Not downloadable anywhere. Install from your own builds or CI artifacts. |
| Universal Audio (non-UAD) | Console Recall (AU), 19 native VST3 plugins named `uaudio_*` (610 A/B, Century Channel Strip, Galaxy Tape Echo, Manley VoxBox, Neve 1073, Oxide Tape, PolyMAX, Pultec EQP-1A/HLF-3C/MEQ-5, Pure Plate, Showtime Amp, LA-2A variants, UA 1176, Verve Essentials) | AU, VST3, LUNA | UA Connect (these are the native, no-DSP versions that come with LUNA/UA Connect). |

### Avid / AIR bundled plugins (AAX)

About 215 AAX plugins sit in `/Library/Application Support/Avid/Audio/Plug-Ins`. Besides the third-party ones above, the rest come from Pro Tools and Avid's bundles, installed by **Avid Link** (you can see Avid pkg receipts such as `AIREffectsBundle`, `ElevenEffectsBundleAppMan`, `ProMultibandDynamicsPlugInAAX`):

- **Avid Pro series and core:** Pro Compressor, Pro Expander, Pro Limiter, Pro Multiband Dynamics, Pro Subharmonic, EQ III, Dynamics III, Channel Strip, D-Verb, Time Shift, Pitch II, Reverb One, Dither, Trim, Signal Generator, and similar.
- **AIR Music Technology:** Boom, Impact, Structure, Xpand!2, Mini Grand, GrooveCell, PlayCell, SynthCell, Vacuum, Velocity Control, Pitch Control, Sound Replacer, and the AIR effects (Chorus, Distortion, Dynamic Delay, Enhancer, Ensemble, Filter Gate, Flanger, Frequency Shifter, Fuzz-Wah, Kill EQ, Lo-Fi, Multi-Chorus, Multi-Delay, Non-Linear Reverb, Phaser, Reverb, Spring Reverb, Stereo Width, Talkbox, Vintage Filter).
- **Eleven Lite / Eleven MKII**, **Reel Tape** (Delay, Flanger, Saturation), **Moogerfooger** (AD, LP, Ph, RM), **Focusrite d2 / d3**, **Smack**, and other Pro Tools-bundle effects.
- **Pro Tools dev/spatial:** MPEG-H Renderer, Audiovivid Panner/Renderer, AB Decoder HOA Express.
- **Splice** (AAX). Not confirmed which installer provided it; reinstall from Splice if you use it.

You do not need to track these individually: sign into Avid Link on the Studio and install the bundles that match your license (Pro Tools subscription or perpetual plus your included bundles).

### Logic Pro
Built-in Apple plugins and instruments come with Logic Pro (App Store, in `masApps`). Sound Library, Apple Loops and Drummer content download after first launch (Logic > Sound Library > Download All Available Sounds). Your `~/Music/Logic Pro Library.bundle` is ~50 GB.

## 3. Native Instruments libraries (installed under `/Users/Shared`)

Session Bassist - Upright Bass, Session Guitarist - Picked Acoustic, Strummed Acoustic (1 and 2), Studio Drummer, Scarbee Rickenbacker Bass, Soul Sessions, Disco and Funk, Electric Keys (Phoenix), The Gentleman. Reinstall with Native Access rather than copying. Also in `/Users/Shared`: Sonnox, Wave Alchemy, Acon Digital, Antares, Celemony, Logic, LUNA Sessions, Avid and Pro Tools data.

## UAD plugins (216 in the VST3 folders)

Marked **used** = the plugin name appears inside one of your Logic projects, so you have clearly run it. That is evidence of a working license, not proof (a demo works too). **Not seen** does not mean unlicensed: the scan only finds plugin names stored as plain text in the project file, and a plugin can be authorized and just not used.

### Seen in your sessions (22)

AKG BX 20, API Vision Channel Strip, Capitol Chambers, Cooper Time Cube, EMT 140, EP-34 Tape Echo, Fairchild 670, Harrison 32C, Manley VOXBOX, Neve 1073, Neve 1081, Neve 1081SE, Oxide Tape, Roland RE-201, Studer A800, Teletronix LA-2, Teletronix LA-2A Gray, UA 1176 Rev A, UA 1176LN Legacy, UA 1176SE Legacy, dbx 160, elysia mpressor

### Installed, not seen in any session, license unknown

**Channel Strip and Preamp** (18): AMS Neve DFC Channel Strip, API Preamp, API Vision Channel Strip Legacy, Avalon VT-737sp, Century Tube Channel Strip, Helios Type 69, LA-6176 Channel Strip, Manley Reference Mic Preamp, Neve 1084, Neve 88RS, Neve 88RS Legacy, Neve Preamp, Precision Channel Strip, SSL E Channel Strip, SSL E Channel Strip Legacy, UA 610-A, UA 610-B, V76 Preamp

**Compressors and Limiters** (27): API 2500, Empirical Labs Distressor, Empirical Labs FATSO Jr, Empirical Labs FATSO Sr, Fairchild 660, Fairchild 670 Legacy, Manley Variable Mu, Neve 2254 E, Neve 2254 E Dual, Neve 33609 C, Neve 33609SE, Precision Buss Compressor, SSL G Bus Compressor, SSL G Bus Compressor Legacy, Summit Audio TLA-100A, Teletronix LA-2A Legacy, Teletronix LA-2A Silver, Teletronix LA-3A, Tube-Tech CL 1B, Tube-Tech CL 1B mk II, UA 1176AE, UA 1176LN Rev E, UA 175-B, UA 176, Valley People Dyna-mite, Vertigo VSC-2, elysia alpha mix

**Delay and Modulation** (13): ADA Flanger, ADA STD-1 Stereo Tapped Delay, AMS DMX 15-80 S, Brigade Chorus, Dytronics Cyclosonic Panner, Dytronics Tri-Stereo Chorus, Eventide H910 Harmonizer, Galaxy Tape Echo, Korg SDD-3000, MXR Flanger-Doubler, Precision Delay Mod, Precision Delay Mod L, Studio D Chorus

**Equalizers** (32): API 550A, API 560, Cambridge, Dangerous BAX EQ Mix, Harrison 32C SE, Helios Type 69 Legacy, Hitsville EQ, Hitsville EQ Mastering, MDWEQ5-3B, MDWEQ5-5B, Maag EQ4, Maag EQ4 MS, Manley Massive Passive, Millennia NSEQ-2, Neve 1073 Legacy, Neve 1073SE Legacy, Neve 31102, Neve 31102SE, Oxford Dynamic EQ, Oxford EQ, Pultec EQP-1A, Pultec EQP-1A Legacy, Pultec HLF-3C, Pultec MEQ-5, Pultec-Pro Legacy, Tonelux Tilt, Tonelux Tilt Live, Trident A-Range, Tube-Tech ME 1B, Tube-Tech PE 1C, bx_digital V2 Mono, bx_digital V3 mix

**Guitar and Bass** (36): Ampeg B15N, Ampeg SVT3Pro, Ampeg SVTVR, Ampeg SVTVR Classic, Bermuda Triangle, C-Suite C-Axe, Chandler GAV19T, Diezel Herbert, Diezel VH4, ENGL E646 VS, ENGL E765 RT, ENGL Savage 120, Eden WT800, Fender 55 Tweed Deluxe, Friedman BE100, Friedman Buxom Betty, Friedman DS40, Fuchs Overdrive Supreme 50, Fuchs Train II, Gallien Krueger 800RB, Marshall Bluesbreaker 1962, Marshall JMP 2203, Marshall Plexi Classic, Marshall Plexi Super Lead 1959, Marshall Silver Jubilee 2555, Raw, Softube Amp Room Half-Stack, Softube Bass Amp Room, Softube Bass Amp Room 8x10, Softube Metal Amp Room, Softube Vintage Amp Room, Sound Machine Wood Works, Suhr PT100, Suhr SE100, TS Overdrive, bx_tuner

**Mastering** (22): C-Suite C-Max, Chandler Limited Curve Bender, Chandler Limited Zener Limiter, Dangerous BAX EQ Master, Manley Massive Passive MST, Oxford Inflator, Oxford Limiter, Precision Equalizer, Precision K-Stereo, Precision Limiter, Precision Maximizer, Precision Multiband, Shadow Hills Class A Mastering Comp, Shadow Hills Mastering Compressor, Vertigo VSM-3, bx_digital V2, bx_digital V3, bx_masterdesk, bx_masterdesk Classic, bx_refinement, elysia alpha compressor V2, elysia alpha master

**Microphone** (7): Hemisphere Mic Collection, Ocean Way Mic Collection, Ocean Way Mic Collection 180, Putnam Mic Collection, Putnam Mic Collection 180, Sphere Mic Collection, Sphere Mic Collection 180

**Pitch Correction** (4): Auto-Tune Realtime Access, Auto-Tune Realtime Advanced, Auto-Tune Realtime X, Topline Vocal Tune

**Reverb and Room** (11): AMS RMX16, AMS RMX16 Expanded, DreamVerb, EMT 250, Hitsville Reverb Chambers, Lexicon 224, Lexicon 480L, Ocean Way Studios, Precision Reflection Engine, Pure Plate, RealVerb-Pro

**Special Processing** (18): A-Type Multiband Enhancer, C-Suite C-Vox, Little Labs IBP, Little Labs VOG, Moog Multimode Filter, Moog Multimode Filter SE, Moog Multimode Filter XL, OTO Biscuit 8-bit Effects, Oxford Envolution, Oxford SuprEsser DS, Precision De-Esser, Precision Enhancer Hz, Precision Enhancer kHz, SPL Transient Designer, SPL Vitalizer MK2-T, SPL Vitalizer MK3-T, Softube Vocoder, bx_subsynth

**Tape and Saturation** (7): Ampex ATR-102, Black Box Analog Design HG-2, SPL TwinTube, Thermionic Culture Vulture, bx_saturator V2, elysia karacter master, elysia karacter mix

### Already in `UAD Unused` folder (7)

4K Buss Compressor, 4K Channel Strip, CS-1, Ibanez Tube Screamer TS808, Roland CE-1, Roland Dimension D, Roland RE-201

These are in `/Library/Audio/Plug-Ins/VST3/Universal Audio/UAD Unused` (UA appears to park plugins there; verify with UA Connect).

### How to find out what you really own (UAD)

The Mac can't tell you; UA tracks it per account/device. Check one of:
- **UA Connect** (the account app): the plugin library/store view separates owned from not owned.
- **UAD Meter & Control Panel** (`/Applications/Universal Audio`): the plugin list shows authorized vs demo.
- uaudio.com account > Plug-Ins / My Products.

Then install only what you own on the Studio. UA Connect's installer pulls every plugin regardless, and unlicensed ones just run as demos. In Logic, Plug-in Manager can untick the ones you never want in your menus; in Pro Tools use the plug-in "active/inactive" list.

Note: UA also bundles free plugins with Apollo hardware and a few with UA Connect, so some "not seen" plugins may be licensed for free.
