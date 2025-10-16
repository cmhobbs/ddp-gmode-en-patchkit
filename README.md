# G-MODE Archives+ DoDonPachi English Patch Kit for Linux
## Proton Compatible

This is a portable patch kit for applying English translation patches to G-MODE Archives+ DoDonPachi games on Linux systems running Steam with Proton.

**THANK YOU [MKCAMK](https://github.com/MKCAMK/G-MODE-Archives-translations) FOR THE EXCELLENT TRANSLATION WORK!!!**

---

## Overview

This kit contains Linux-compatible installation scripts for applying community-created English translation patches to the following games:

1. **Deadly Danmaku Trial - DoDonPachi Dai-Ou-Jou Edition** (Steam App ID: 1815030)
2. **DoDonPachi Dai-Ou-Jou DX** (Steam App ID: 1751100)

The scripts were made/run on Bazzite but probably work on Fedora or other Linux distributions.  **I have not run this on a Steam Deck as I do not own one, so I have no idea if it works there.**

---

## Installation

### Details
```
ddp-gmode-en-patches/
├── README.md (this file)
├── ddp-daioujo-edition/
│   ├── apply_patch.sh
│   └── README.md
└── ddp-daioujo-dx/
    ├── apply_patch.sh
    └── README.md
```

Each game directory contains:
- **apply_patch.sh**: Linux-compatible patch installer script
- **README.md**: Detailed instructions for that specific game

### Prerequisites

1. **Steam** with the game(s) installed and launched at least once
2. **Protontricks (Flatpak version)** installed:
   ```bash
   flatpak install flathub com.github.Matoking.protontricks
   ```

### Installation Process

For each game you want to patch:

1. **Download the patch files** from the official repository:
   - https://github.com/MKCAMK/G-MODE-Archives-translations

2. **Navigate to the game-specific directory** in this patch kit

3. **Follow the instructions** in that directory's README.md

4. **Copy files** to your game directory:
   - The patch files (`.bat` and `.exe`)
   - The `apply_patch.sh` script from this kit

5. **Run the installer**:
   ```bash
   cd <game directory>
   chmod +x apply_patch.sh
   ./apply_patch.sh
   ```

---

## Game-Specific Information

### Deadly Danmaku Trial - DoDonPachi Dai-Ou-Jou Edition

- **Directory**: `ddp-daioujo-edition/`
- **Steam App ID**: 1815030
- **Patch Version**: 1.0.1
- **Patch Download**: [MKCAMK's GitHub Link](https://github.com/MKCAMK/G-MODE-Archives-translations/tree/main/patches/Deadly%20Danmaku%20Trial%20-%20DoDonPachi%20Dai-Ou-Jou%20Edition/English/Steam)
- **Required Files**:
  - `ddt_ddp_doje.1.0.1-PATCH.bat`
  - `ddt_ddp_doje.1.0.1.exe`

### DoDonPachi Dai-Ou-Jou DX

- **Directory**: `ddp-daioujo-dx/`
- **Steam App ID**: 1751100
- **Patch Version**: 1.3.1
- **Patch Download**: [MKCAMK's GitHub Link](https://github.com/MKCAMK/G-MODE-Archives-translations/tree/main/patches/DoDonPachi%20Dai-Ou-Jou%20DX/English/Steam)
- **Required Files**:
  - `ddp_doj_dx.1.3.1-PATCH.bat`
  - `ddp_doj_dx.1.3.1.exe`

---

## Reverting Patches

Each patched game will have a backup folder (e.g., `DodonpachiDX_Data[backup]`). To restore:

```bash
cd <game directory>
rm -rf DodonpachiDX_Data
mv DodonpachiDX_Data[backup] DodonpachiDX_Data
```

Alternatively, use Steam's "Verify integrity of game files" feature.
