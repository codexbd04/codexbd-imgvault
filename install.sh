#!/data/data/com.termux/files/usr/bin/bash

echo "Updating Termux packages and installing zip/unzip..."
pkg update -y && pkg install zip unzip -y

TARGET_BIN="/data/data/com.termux/files/usr/bin/codexbd-imgvault"
cp ./codexbd-imgvault "$TARGET_BIN"
chmod +x "$TARGET_BIN"

echo "Installed successfully! Run: codexbd-imgvault"
