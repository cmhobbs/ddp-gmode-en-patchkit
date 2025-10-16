# English Translation Patch Instructions
## G-MODE Archives+ Deadly Danmaku Trial - DoDonPachi Dai-Ou-Jou Edition

This guide explains how to apply the English translation patch to the Steam version of DoDonPachi Dai-Ou-Jou Edition on Linux systems (specifically Bazzite/Fedora-based distros running games through Proton).

---

## Prerequisites

- Steam version of G-MODE Archives+ Deadly Danmaku Trial - DoDonPachi Dai-Ou-Jou Edition (App ID: 1815030)
- The game must be installed and run at least once through Steam
- Flatpak version of Protontricks installed
- English translation patch files downloaded from the official repository

---

## Step 1: Download the Patch Files

Download the latest patch from the official repository:

**Direct Link**: https://github.com/MKCAMK/G-MODE-Archives-translations/tree/main/patches/Deadly%20Danmaku%20Trial%20-%20DoDonPachi%20Dai-Ou-Jou%20Edition/English/Steam

You need to download the ZIP file which contains:
1. `ddt_ddp_doje.1.0.1-PATCH.bat` - The patch installer script (Windows)
2. `ddt_ddp_doje.1.0.1.exe` - The patch executable (self-extracting patcher)

Extract both files from the ZIP archive.

---

## Step 2: Locate Your Game Directory

Find your game installation directory. It should be:
```
<Steam Library>/steamapps/common/GmodeArchivesPlus_DanmakuKenteiShiken_Dodonpachi/
```

Common locations:
- `~/.steam/steam/steamapps/common/GmodeArchivesPlus_DanmakuKenteiShiken_Dodonpachi/`
- `/media/<user>/<drive>/games/steam/steamapps/common/GmodeArchivesPlus_DanmakuKenteiShiken_Dodonpachi/`

Your game directory should contain:
- `DanmakuKenteiShiken_Dodonpachi_Data/` (folder)
- `DanmakuKenteiShiken_Dodonpachi.exe` (game executable)
- `UnityPlayer.dll`
- `MonoBleedingEdge/` (folder)

---

## Step 3: Place Files

1. Copy the **two patch files** into your game directory:
   - `ddt_ddp_doje.1.0.1-PATCH.bat`
   - `ddt_ddp_doje.1.0.1.exe`

2. Copy the **apply_patch.sh** script from this directory into your game directory

3. Make the script executable:
   ```bash
   cd <game directory>
   chmod +x apply_patch.sh
   ```

---

## Step 4: Run the Patcher

From within your game directory, run:
```bash
./apply_patch.sh
```

The script will:
1. Display information about the game directory and patch
2. Ask for confirmation before proceeding
3. Show the patching progress
4. Create a backup of your original game data as `DanmakuKenteiShiken_Dodonpachi_Data[backup]`
5. Apply the English translation patch using Proton/Wine
6. Install the patched files

---

## Step 5: Verify the Patch

After patching completes successfully:
1. Launch the game through Steam
2. Check that the menus and text are now in English
3. If everything works correctly, you can delete the backup folder to save disk space

---

## Troubleshooting

### Error: "Patch file not found"
- Ensure `ddt_ddp_doje.1.0.1.exe` is in the game directory
- Check the filename exactly matches (case-sensitive on Linux)

### Error: "Game data folder not found"
- Verify you're running the script from the correct game directory
- The directory must contain `DanmakuKenteiShiken_Dodonpachi_Data/`

### Error: "Patching failed"
- Make sure Protontricks (Flatpak) is installed: `flatpak list | grep protontricks`
- The script automatically grants filesystem access to `/media` and `/run/media`
- Check that the game has been launched at least once through Steam

### Game Won't Launch After Patching

**Option 1: Restore from backup**
```bash
cd <game directory>
rm -rf DanmakuKenteiShiken_Dodonpachi_Data
mv DanmakuKenteiShiken_Dodonpachi_Data[backup] DanmakuKenteiShiken_Dodonpachi_Data
```

**Option 2: Verify through Steam**
1. Right-click the game in Steam
2. Go to Properties → Local Files
3. Click "Verify integrity of game files"
4. You can re-apply the patch afterward

### Text Still Shows in Japanese
- Ensure you launched the game AFTER patching completed
- Check that the `DanmakuKenteiShiken_Dodonpachi_Data` folder has a recent modification timestamp
- Try restarting Steam


## Important Notes

- Wine/Proton warnings (wineusb, hid errors) during patching are normal and harmless
- The patch is for the Steam version only (not compatible with GOG or other releases)
- Keep the backup folder until you've verified the game works correctly
- Installing over an already-patched game may cause errors, use fresh files if re-patching
- The original `.bat` file is designed for Windows and won't work properly on Linux (hence this script)
