# codexbd-imgvault

**Brand:** CODEX BD  
**Developer:** Khokon Talukdar  
**Platform:** Termux (Android Bash)

A compact, sci-fi styled Termux utility for hiding files or folders inside image files and extracting hidden archives cleanly using `zip`, `unzip`, and `cat`.

## Features
- Per-letter color-shifting **CODEX BD** ASCII banner
- Single unified 42-column mobile-friendly sci-fi frame
- In-tool futuristic custom shell prompt (active only inside the tool)
- Internal Storage and SD Card path guidance
- Exit animation with motivational note and ethical-use warning

## Installation on Termux
```bash
pkg update -y && pkg install git zip unzip -y
git clone [https://github.com/YOUR_USERNAME/codexbd-imgvault.git](https://github.com/YOUR_USERNAME/codexbd-imgvault.git)
cd codexbd-imgvault
chmod +x install.sh codexbd-imgvault
./install.sh
codexbd-imgvault
