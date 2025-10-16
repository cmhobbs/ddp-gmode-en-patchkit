#!/bin/bash

# English Translation Patch Installer for DoDonPachi (Linux/Proton)
# This script applies the English patch using the game's Proton environment

APPID=1815030
GAME_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_FOLDER="DanmakuKenteiShiken_Dodonpachi_Data"
PATCH_EXE="ddt_ddp_doje.1.0.1.exe"
BACKUP_FOLDER="${DATA_FOLDER}[backup]"

echo "========================================"
echo "DoDonPachi English Translation Patcher"
echo "========================================"
echo ""
echo "Game directory: $GAME_DIR"
echo ""

# Check if patch files exist
if [ ! -f "$GAME_DIR/$PATCH_EXE" ]; then
    echo "ERROR: Patch file not found: $PATCH_EXE"
    exit 1
fi

if [ ! -d "$GAME_DIR/$DATA_FOLDER" ]; then
    echo "ERROR: Game data folder not found: $DATA_FOLDER"
    exit 1
fi

# Find Steam installation
if [ -d "$HOME/.steam/steam" ]; then
    STEAM_DIR="$HOME/.steam/steam"
elif [ -d "$HOME/.local/share/Steam" ]; then
    STEAM_DIR="$HOME/.local/share/Steam"
else
    echo "ERROR: Steam directory not found"
    exit 1
fi

echo "WARNING: This will OVERWRITE your game files."
echo "A backup will be created as: ${BACKUP_FOLDER}"
echo ""
read -p "Do you want to continue? (y/N): " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

# Create temporary work directory
WORK_DIR="${DATA_FOLDER}[patched]"
cd "$GAME_DIR"

echo ""
echo "Applying patch..."
echo "========================================"

# Remove old work directory if it exists
if [ -d "$WORK_DIR" ]; then
    rm -rf "$WORK_DIR"
fi

# Run the patcher using protontricks via flatpak with filesystem access
echo "Running patcher with Proton..."
flatpak run --filesystem=/media --filesystem=/run/media com.github.Matoking.protontricks --no-runtime -c "wine '$GAME_DIR/$PATCH_EXE' '$GAME_DIR/$DATA_FOLDER' -X '$GAME_DIR/$WORK_DIR'" $APPID

# Check if patching succeeded
if [ $? -ne 0 ]; then
    echo ""
    echo "ERROR: Patching failed!"
    exit 1
fi

# Check if work directory was created
if [ ! -d "$WORK_DIR" ]; then
    echo ""
    echo "ERROR: Patched data folder was not created!"
    exit 1
fi

# Remove old backup if it exists
if [ -d "$BACKUP_FOLDER" ]; then
    echo "Removing old backup..."
    rm -rf "$BACKUP_FOLDER"
fi

# Backup original data
echo "Backing up original data..."
mv "$DATA_FOLDER" "$BACKUP_FOLDER"

if [ $? -ne 0 ]; then
    echo ""
    echo "ERROR: Failed to backup original data!"
    exit 1
fi

# Move patched data to game directory
echo "Installing patched data..."
mv "$WORK_DIR" "$DATA_FOLDER"

if [ $? -ne 0 ]; then
    echo ""
    echo "ERROR: Failed to install patched data!"
    echo "Restoring backup..."
    mv "$BACKUP_FOLDER" "$DATA_FOLDER"
    exit 1
fi

# Clean up backup (optional - comment out if you want to keep it)
# rm -rf "$BACKUP_FOLDER"

echo ""
echo "========================================"
echo "Patch applied successfully!"
echo ""
echo "Backup saved at: $BACKUP_FOLDER"
echo "You can delete the backup folder if the game works correctly."
echo ""
echo "Thank you for using this patch!"
echo "========================================"
