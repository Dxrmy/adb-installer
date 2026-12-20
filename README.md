# ADB Installer

Automated installer for Android Debug Bridge (ADB) and Fastboot binaries directly from Google, configured on your system PATH.

## Installation

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/Dxrmy/adb-installer/main/install.ps1 | iex
```

### macOS & Linux
```bash
curl -sL https://raw.githubusercontent.com/Dxrmy/adb-installer/main/install.sh | bash
```

## Usage

Verify the connected devices:
```bash
adb devices
```

## Uninstalling

Run the installation command again and select the **Uninstall** option (`2`) from the menu.
