<div align="center">

# CheckPvPAssistant

</div>

<div align="center">

[![GitHub release (latest by date)](https://img.shields.io/github/v/release/Kirom/CheckPvPAssistant)](https://github.com/Kirom/CheckPvPAssistant/releases/latest)
[![GitHub Workflow Status](https://img.shields.io/github/actions/workflow/status/Kirom/CheckPvPAssistant/release.yml?&label=Build)](https://github.com/Kirom/CheckPvPAssistant/actions)
[![CurseForge](https://img.shields.io/curseforge/dt/1298008?label=CurseForge&color=orange&logo=curseforge)](https://www.curseforge.com/wow/addons/check-pvp-assistant)
[![Wago](https://img.shields.io/badge/Wago-Install-blue?)](https://addons.wago.io/addons/check-pvp-assistant)

[![World of Warcraft](https://img.shields.io/badge/World%20of%20Warcraft-Midnight%20%7C%20MoP%20Classic%20%7C%20Forever-0084ff?&logo=battle.net)](https://worldofwarcraft.blizzard.com/ru-ru/midnight)
[![Interface Version](https://img.shields.io/badge/Game%20Version-12.1.7%20|%205.5.4%20|%201.60.1-brightgreen)](https://github.com/Kirom/CheckPvPAssistant)
[![GitHub issues](https://img.shields.io/github/issues/Kirom/CheckPvPAssistant)](https://github.com/Kirom/CheckPvPAssistant/issues)

[![Discord](https://img.shields.io/badge/Discord-Join%20Community-7289DA?logo=discord)](http://discord.gg/8wWePHZYwT)

</div>

A World of Warcraft addon that adds convenient access to [Check-PvP.fr](https://check-pvp.fr) player profiles through right-click context menus. Supports LFG search results and applicants and generates full URLs for the player that is selected by default and can be copied to the clipboard immediately with Ctrl+C.

## Features

- **Right-click integration**: Access Check-PvP URLs directly from player context menus
- **Comprehensive coverage**: Works on LFG menu, targets, party members, raid members, guild members, friends, enemies, and yourself
- **LFG integration**: Generate URLs for players in LFG search results and applicants
- **Cross-realm support**: Properly handles players from different realms
- **WoW Forever support**: Links to [forever.check-pvp.fr](https://forever.check-pvp.fr) using the character's surname
- **Region detection**: Automatically detects your region (US, EU, KR, TW, CN)
- **In-Game Options Menu**: Configure all settings through Interface Options → AddOns → CheckPvP Assistant

## Installation

### Automated Distribution Platforms

The addon is automatically distributed to multiple platforms via GitHub Actions:

- **CurseForge**: [Check-PvP Assistant on CurseForge](https://www.curseforge.com/wow/addons/check-pvp-assistant)
- **Wago**: [Check-PvP Assistant on Wago](https://addons.wago.io/addons/check-pvp-assistant)
- **WowUp**: Direct installation via GitHub releases

### Direct Installation from Addon Managers (Recommended)

**CurseForge App:**
1. Open CurseForge app
2. Go to "Mods" → "World of Warcraft" → "Browse All"
3. Search for **"Check-PvP Assistant"**
4. Click "Install"

**WowUp:**
1. Open WowUp
2. Go to "Get Addons" tab
3. Search for **"Check-PvP Assistant"**
4. Click "Install"

**Wago:**
1. Open Wago
2. Go to "Addons" tab
3. Search for **"Check-PvP Assistant"**
4. Click "Install"

## Usage

1. **Right-click on any player** (target, party member, raid member, guild member, friend, enemy, or yourself)
2. Look for **"Check PvP"** in the context menu
3. **Click the option** to open a dialog with either the name-realm or Check-PvP.fr URL (depending on your copy mode)
4. **Press Ctrl+C** to copy the text to your clipboard (dialog auto-closes by default)
5. **Press Enter or Escape** to close the dialog manually (if auto-close is disabled)
6. If copying URLs: Open the URL in your browser to view the player's PvP statistics
7. If copying name-realm: Use the format for Discord, chat, or other applications

### Copy Modes

The addon supports two copy modes that can be switched using slash commands or in-game options menu:

- **Name-Realm** (default): Copies "PlayerName-RealmName" for easy sharing in chat
- **URL**: Copies full Check-PvP.fr URLs for direct browser access

Use `/checkpvp usename` or `/checkpvp useurl` to switch between modes or in-game options menu.

> **Note**: If the website shows "character not found", don't worry! See the detailed step-by-step guide with screenshots in the [Character Not Found section](#character-not-found---step-by-step-fix) below to manually search for the character (this will fetch the latest data from Blizzard's servers).

## Screenshots & Examples

### Basic Usage Example

**Step 1: Right-click on your character**

![Self Example](./assets/images/self-example.png)

*Right-click on your character to see the "Check PvP" option in the context menu*

**Step 2: Check PvP Dialog appears**

The dialog that appears depends on your current copy mode:

**Name-Realm Mode (default):**

![Name-Realm Dialog](./assets/images/copy-name-realm-dialog.png)

*Dialog showing name-realm ready to copy (Press Ctrl+C to copy)*

**URL Mode:**

![URL Dialog](./assets/images/copy-url-dialog.png)

*Dialog showing Check-PvP.fr URL ready to copy (Press Ctrl+C to copy)*

**Step 3: Using the copied content**

- **If in Name-Realm**: Use the "PlayerName-RealmName" to paste into website search bar and open character profile
- **If in URL**: Open the URL in your browser to view character profile

![Successful Website Result](./assets/images/website-success-example.png)
*Example of Check-PvP.fr showing player's PvP statistics and profile*

### Character Not Found - Step by Step Fix
If the website shows "character not found", you can manually search for them (this will fetch the latest data on the website and make the profile appear):

**Step 1: Character Not Found Error**
![Website Error](./assets/images/website-fail-example.png)
*The error message when a character is not initially found*

**Step 2: Copy Character Information**
![Copy Character Info](./assets/images/website-fail-example-step-1.png)
*Copy the character name and realm from the error message*

**Step 3: Manual Search**
![Manual Search](./assets/images/website-fail-example-step-2.png)
*Paste the information into the search bar and search manually*

**Step 4: Character Found**
![Character Found](./assets/images/website-fail-example-step-3.png)
*The character profile after manual search (fetches latest data from Blizzard's servers)*

### Additional Player Sources
The addon works with players from various sources:

| Context | Screenshot |
|---------|------------|
| **LFG Creator** | ![LFG Creator Example](./assets/images/lfg-creator-example.png) |
| **LFG Seeker** | ![LFG Seeker Example](./assets/images/lfg-seeker-example.png) |
| **Guild Member** | ![Guild Example](./assets/images/guild-example.png) |
| **Community Member** | ![Community Example](./assets/images/community-example.png) |


### Known Issues

- Only EU, US, TW regions was tested, other regions need to be tested.

### Supported Contexts

The addon works in multiple contexts as demonstrated in the screenshots above:

- **Guild members** - Right-click in guild roster
- **Community members** - Right-click in community member list  
- **LFG creators** - Right-click on group leaders in LFG browser
- **LFG seekers** - Right-click on players looking for groups
- **Your own character** - Right-click on yourself
- **Target players** - Right-click on any targeted player
- **Party members** - Right-click in party frames
- **Raid members** - Right-click in raid frames
- **Friends list** - Right-click on friends
- **Battle.net friends** - Right-click on Battle.net friends
- **Enemy players** - Right-click on opposing faction players
- **In-chat players** - Right-click on any player in chat

## Requirements

- **World of Warcraft**: Midnight (12.0+) or later
- **Menu System**: Uses the new Menu API introduced in TWW

## Configuration

### Settings Panel

You can access the settings panel through Interface Options:
- **In-game**: Open Interface Options (Esc → Interface) and find "Check-PvP Assistant" in the AddOns section

The settings panel provides a simple interface to configure:
- **Copy Mode**: Dropdown to choose between full URLs or name-realm
- **Auto-close Dialog**: Automatically close the copy dialog after Ctrl+C

![Addon Options Example](./assets/images/addon-options-example.png)

*The CheckPvP Assistant options panel in the game's Interface Options menu*

### Slash Commands

For quick access, you can also use these commands:

- `/checkpvp` or `/cpvp` - Show available commands
- `/checkpvp debug` - Toggle debug output
- `/checkpvp useurl` - Copy full Check-PvP URLs
- `/checkpvp usename` - Copy name-realm (e.g., "PlayerName-RealmName") (default)
- `/checkpvp mode` - Show current copy mode
- `/checkpvp autoclose` - Toggle auto-close dialog after copy
- `/checkpvp options` - Open options panel

All settings are automatically saved and will persist between game sessions.

## Technical Details

### Region Detection
The addon uses the same region detection method as RaiderIO, analyzing your character's GUID to determine the correct region for URL generation.

### Realm Name Translation
Realm names are automatically translated from WoW's internal format to Check-PvP.fr's expected format:
- Spaces are added where appropriate (`AeriePeak` → `Aerie Peak`)
- Special characters are handled (`Blade'sEdge` → `Blades Edge`)
- Capitalization is preserved

## Development

### Automated CI/CD

The project uses GitHub Actions for:
- **Automated testing** on every push/PR
- **Multi-platform releases** to CurseForge, Wago, and WowUp
- **Changelogs** published from the release notes

### Project Structure
```
CheckPvPAssistant/
├── CheckPvPAssistant.toc           # Retail addon metadata and load order
├── CheckPvPAssistant_Classic.toc   # MoP Classic addon metadata and load order
├── CheckPvPAssistant_Camelot.toc   # WoW Forever addon metadata and load order
├── .github/                        # GitHub Actions configuration
├── assets/                         # Images and screenshots
│   ├── images/                     # Image files
│   └── README.md                   # Image documentation
├── ReleaseNotes/                   # Release notes for each version
├── scripts/                        # Release script
├── src/
│   ├── config.lua                  # Configuration management and version detection
│   ├── db/
│   │   ├── db_realms.lua           # Retail realm name translations
│   │   ├── db_classic_realms.lua   # MoP Classic realm additions
│   │   ├── db_regions.lua          # Retail region ID mappings
│   │   └── db_classic_regions.lua  # MoP Classic region additions
│   ├── utils.lua                   # Debug utilities and helpers
│   ├── region.lua                  # Region detection logic
│   ├── url.lua                     # URL generation logic
│   ├── ui.lua                      # UI components and dialogs
│   ├── menu.lua                    # Menu system integration
│   ├── options.lua                 # In-game options menu
│   ├── events.lua                  # Event handling coordination
│   ├── commands.lua                # Slash command handling
│   └── core.lua                    # Main initialization and coordination
├── README.md                       # This file
├── LICENSE                         # License file
└── TODO.md                         # Future development plans

```

### Debug Mode
Enable debug output by using the slash command:
```
/checkpvp debug
```

This will show detailed information about:
- Region detection
- Realm translation
- Menu context data
- URL generation

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Adding Screenshots

To help improve the documentation:

1. **Take screenshots** following the guidelines in [`assets/README.md`](./assets/README.md)
2. **Save images** to `assets/images/` directory
3. **Use descriptive filenames** (e.g., `context-menu-example.png`)
4. **Optimize file sizes** (keep under 500KB each)
5. **Update README** if adding new examples

See [`assets/README.md`](./assets/README.md) for detailed image requirements and guidelines.

## Changelog

See [ReleaseNotes](./ReleaseNotes) for the changes in each version.

## Troubleshooting

### "A file in the addon folder (e.g. LICENSE) can't be deleted / Explorer says 'item not found'"

Older release packages could ship a file with a hidden trailing space in its name (e.g. `LICENSE ` instead of `LICENSE`). Windows shows this file normally in Explorer, but its Win32 APIs silently strip trailing spaces/dots from any path you type or click, so opening, renaming, or deleting it by name always resolves to a file that "doesn't exist" — hence errors like *"item not found"* / *"no longer located in this folder"*, and a folder that won't fully delete. This is a Windows filename quirk, not malware or a running process — it reproduces identically even in Safe Mode with nothing else running.

**Fix — 3 steps:**

**1. Save the script.** Open Notepad, paste the code block below, then **File → Save As** — set "Save as type" to **All Files**, name it `fix-checkpvp.ps1`, and save it to your Desktop.

```powershell
# --- CheckPvPAssistant: Fix "can't delete LICENSE" ghost-file bug ---
# A past packaging bug shipped a file with a trailing space in its name
# (e.g. "LICENSE "). Windows shows it in Explorer but can never resolve
# it by name to open/delete - hence "item not found" and a folder that
# won't fully delete. This finds and removes it, wherever WoW is installed.
# Prints progress as it goes, so it never looks stuck.

$skipNames  = @('Windows', 'WindowsApps', '$Recycle.Bin', 'System Volume Information', 'AppData', 'node_modules', '.git', 'Package Cache')
$maxDepth   = 8
$fixedCount = 0

function Fix-AddonFolder {
    param($folder)
    Write-Host "Found addon folder: $folder" -ForegroundColor Cyan
    $ghosts = Get-ChildItem -LiteralPath $folder -Force -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match ' $' -or $_.Name -match '\.$' }
    if (-not $ghosts) {
        Write-Host "  Nothing stuck here."
        return
    }
    foreach ($file in $ghosts) {
        Write-Host "  Removing stuck file: '$($file.Name)' ..." -NoNewline
        try {
            Remove-Item -LiteralPath "\\?\$($file.FullName)" -Force -ErrorAction Stop
            Write-Host " Removed." -ForegroundColor Green
            $script:fixedCount++
        } catch {
            Write-Host " Failed: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

function Search-Folder {
    param($path, $depth)
    if ($depth -gt $maxDepth) { return }

    $leaf = [System.IO.Path]::GetFileName($path.TrimEnd('\'))
    if ($leaf -eq 'CheckPvPAssistant') {
        if ($path.TrimEnd('\') -match '\\Interface\\AddOns\\CheckPvPAssistant$') {
            Fix-AddonFolder $path
        }
        return
    }

    try {
        $subdirs = [System.IO.Directory]::GetDirectories($path)
    } catch {
        return
    }

    foreach ($sub in $subdirs) {
        $name = [System.IO.Path]::GetFileName($sub.TrimEnd('\'))
        if ($skipNames -contains $name) { continue }
        Search-Folder -path $sub -depth ($depth + 1)
    }
}

Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue | ForEach-Object {
    Write-Host "Scanning drive $($_.Root) ..."
    try {
        Search-Folder -path $_.Root -depth 0
    } catch {
        Write-Host "  (skipped drive due to error: $($_.Exception.Message))" -ForegroundColor DarkYellow
    }
}

if ($fixedCount -gt 0) {
    Write-Host "`nDone - fixed $fixedCount stuck file(s). The addon folder should now delete normally." -ForegroundColor Green
} else {
    Write-Host "`nDone - no stuck files found automatically." -ForegroundColor Yellow
    Write-Host 'Manual fallback: replace <PATH> with your AddOns\CheckPvPAssistant folder and run:'
    Write-Host '  Get-ChildItem -LiteralPath "<PATH>" -Force | Where-Object { $_.Name -match " $|\.$" } | ForEach-Object { Remove-Item -LiteralPath "\\?\$($_.FullName)" -Force }'
}

Read-Host "`nPress Enter to close this window"
```

**2. Copy the script's exact path.** In File Explorer, find `fix-checkpvp.ps1` on your Desktop, right-click it — if you don't see **Copy as path**, hold **Shift** while right-clicking — and click **Copy as path**. (This avoids any path-typing mistakes.)

**3. Run it.** Press **Win + R**, type `powershell -ExecutionPolicy Bypass -NoExit -File ` (note the trailing space), then paste the copied path right after it (**Ctrl+V**), and press Enter. It should look like:
```
powershell -ExecutionPolicy Bypass -NoExit -File "$HOME\Desktop\fix-checkpvp.ps1"
```

A PowerShell window opens and prints its progress as it scans each drive (this can take a minute or two — it skips huge irrelevant folders like `Windows` and `AppData` to stay fast, but still has to walk the rest). Thanks to `-ExecutionPolicy Bypass` and `-NoExit`, it won't be blocked by script-security settings and won't close before you can read the result. When it's done, it reports what it found/fixed and waits for you to press Enter before closing.

This only touches files inside a folder path ending in `\Interface\AddOns\CheckPvPAssistant` whose name has a trailing space or dot (the ghost-file signature) — nothing else on your system is scanned or modified. Once it runs, the addon folder will delete normally through Explorer or your addon manager.

## 💝 Acknowledgments

Special thanks to the Check-PvP.fr team for providing the excellent PvP statistics platform that makes this addon valuable to the WoW PvP community.

## 📞 Support & Feedback

For bug reports, feature requests, or general feedback:
- **Discord Community** - [Join our Discord server](http://discord.gg/8wWePHZYwT) for real-time support and discussions
- **GitHub Issues** - [CheckPvPAssistant Issues](https://github.com/Kirom/CheckPvPAssistant/issues)
- **Documentation** - See README.md for detailed usage instructions and screenshots

### Discord Community

Join our Discord server to:
- Get real-time help with the addon
- Report bugs and suggest features
- Share screenshots and experiences
- Connect with other PvP players

[![Discord](https://img.shields.io/badge/Discord-Join%20Community-7289DA?logo=discord)](http://discord.gg/8wWePHZYwT)

---

**Happy PvP hunting!** 🗡️⚔️
