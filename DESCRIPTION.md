# Check-PvP Assistant

A World of Warcraft addon that adds convenient access to [Check-PvP.fr](https://check-pvp.fr/) player profiles through right-click context menus. Supports LFG search results and applicants.

**NEW in v1.4.0: In-Game Options Menu!** Configure all addon settings directly through the game's Interface Options panel.

## 🎯 Key Features

*   **Right-click integration**: Access Check-PvP through "Check PvP" context menu option
*   **Comprehensive coverage**: Works on LFG menu, targets, party members, raid members, guild members, friends, enemies, and yourself
*   **LFG integration**: Generate URLs for players in LFG search results and applicants
*   **Cross-realm support**: Properly handles players from different realms
*   **Region detection**: Automatically detects your region (US, EU, KR, TW, CN)
*   **Realm translation**: Converts internal realm names to Check-PvP.fr format
*   **Dual Copy Modes**: Switch between name-realm mode (default) and full URL mode
*   **Persistent settings**: Your copy mode preference is saved between sessions
*   **Version-Specific URLs**: Automatically uses the correct Check-PvP URL for your game version (Retail, MoP Classic or WoW Forever)
*   **In-Game Options Menu**: Configure all settings through Interface Options → AddOns → CheckPvP Assistant

### **Available Slash Commands**

*   `/checkpvp` or `/cpvp` - Show available commands
*   `/checkpvp usename` - Switch to name-realm mode (default)
*   `/checkpvp useurl` - Switch to URL mode
*   `/checkpvp mode` - Show current copy mode
*   `/checkpvp autoclose` - Toggle auto-close dialog after copy
*   `/checkpvp options` - Open options panel

### **In-Game Options Menu**

Access the addon settings through the game's Interface Options:

1. **Open Interface Options**: Press `Esc` → `Interface`
2. **Navigate to AddOns**: Click on `AddOns` in the left sidebar
3. **Select CheckPvP Assistant**: Find and click on "CheckPvP Assistant" in the addon list
4. **Configure Settings**: Use the options panel to adjust:
   - **Copy Mode**: Choose between "Name-Realm" (default) or "Full URL" mode
   - **Auto-Close Dialog**: Enable/disable automatic dialog closing after copying
   - **Debug Mode**: Enable debug output for troubleshooting

The options panel provides a user-friendly interface for all addon configuration, with changes applied immediately and saved automatically.

![Addon Options Example](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/addon-options-example.png)

*The CheckPvP Assistant options panel in the game's Interface Options menu*

## Usage

1.  **Right-click on any player** (target, party member, raid member, guild member, friend, enemy, or yourself)
2.  Look for **"Check PvP"** in the context menu
3.  **Click the option** to open a dialog with either name-realm or Check-PvP.fr URL (depending on your copy mode)
4.  **Press Ctrl+C** to copy the text to your clipboard (dialog auto-closes by default)
5.  **Press Enter or Escape** to close the dialog manually (if auto-close is disabled)
6.  **Use the copied content**:
    *   **Name-Realm copy mode**: Paste into Check-PvP.fr search bar or use in Discord/chat for example
    *   **URL copy mode**: Open directly in your browser

## Screenshots & Examples

### Basic Usage Example

**Step 1: Right-click on your character**

![Self Example](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/self-example.png)

_Right-click on your character to see the "Check PvP" option in the context menu_

**Step 2: Check PvP Dialog appears**

The dialog that appears depends on your current copy mode:

**Name-Realm (default):**

![Name-Realm Dialog](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/copy-name-realm-dialog.png)

_Dialog showing name-realm ready to copy (Press Ctrl+C to copy)_

**Full URL:**

![URL Dialog](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/copy-url-dialog.png)

_Dialog showing Check-PvP.fr URL ready to copy (Press Ctrl+C to copy)_

**Step 3: Using the copied content**

*   **If in Name-Realm copy mode**: Use the "PlayerName-RealmName" to paste into website search bar and open character profile
*   **If in Full URL copy mode**: Open the URL in your browser to view character profile

![Successful Website Result](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/website-success-example.png) _Example of Check-PvP.fr showing player's PvP statistics and profile_

### Character Not Found - Step by Step Fix

If the website shows "character not found", you can manually search for them (this will fetch the latest data on the website and make the profile appear):

**Step 1: Character Not Found Error** ![Website Error](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/website-fail-example.png) _The error message when a character is not initially found_

**Step 2: Copy Character Information** ![Copy Character Info](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/website-fail-example-step-1.png) _Copy the character name and realm from the error message_

**Step 3: Manual Search** ![Manual Search](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/website-fail-example-step-2.png) _Paste the information into the search bar and search manually_

**Step 4: Character Found** ![Character Found](https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/website-fail-example-step-3.png) _The character profile after manual search (fetches latest data from Blizzard's servers)_

### Additional Player Sources

The addon works with players from various sources:

| Context          |Screenshot |
| ---------------- |---------- |
| <strong>LFG Creator</strong> |<img src="https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/lfg-creator-example.png" alt="LFG Creator Example"> |
| <strong>LFG Seeker</strong> |<img src="https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/lfg-seeker-example.png" alt="LFG Seeker Example"> |
| <strong>Guild Member</strong> |<img src="https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/guild-example.png" alt="Guild Example"> |
| <strong>Community Member</strong> |<img src="https://raw.githubusercontent.com/Kirom/CheckPvPAssistant/refs/heads/master/assets/images/community-example.png" alt="Community Example"> |

### Supported Contexts

The addon works in multiple contexts as demonstrated in the screenshots above:

*   **Guild members** - Right-click in guild roster
*   **Community members** - Right-click in community member list
*   **LFG creators** - Right-click on group leaders in LFG browser
*   **LFG seekers** - Right-click on players looking for groups
*   **Your own character** - Right-click on yourself
*   **Target players** - Right-click on any targeted player
*   **Party members** - Right-click in party frames
*   **Raid members** - Right-click in raid frames
*   **Friends list** - Right-click on friends
*   **Battle.Net friends** - Right-click on Battle.Net friends
*   **Enemy players** - Right-click on opposing faction players

## 📞 Support & Feedback

For bug reports, feature requests, or general feedback:

*   **Discord Community** - [Join our Discord server](http://discord.gg/8wWePHZYwT) for real-time support and discussions
*   **GitHub Issues** - [CheckPvPAssistant Issues](https://github.com/Kirom/CheckPvPAssistant/issues)
*   **Documentation** - See README.md for detailed usage instructions and screenshots

### Discord Community

Join our Discord server to:
* Get real-time help with the addon
* Report bugs and suggest features
* Share screenshots and experiences
* Connect with other PvP players

[![Discord](https://img.shields.io/badge/Discord-Join%20Community-7289DA?logo=discord)](http://discord.gg/8wWePHZYwT)

***

**Happy PvP hunting!** 🗡️⚔️