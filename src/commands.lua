local _, ns = ...

-- Commands module for slash command handling
ns.commands = {}

-- Help text
local function ShowHelp()
    print("|cff00ff00Check-PvP Assistant|r - Available commands:")
    print("  |cffffcc00/checkpvp|r or |cffffcc00/cpvp|r - Show this help")
    print("  |cffffcc00/checkpvp useurl|r - Copy full URLs")
    print("  |cffffcc00/checkpvp usename|r - Copy name-realm (default)")
    print("  |cffffcc00/checkpvp mode|r - Show current copy mode")
    print("  |cffffcc00/checkpvp autoclose|r - Toggle auto-close dialog")
    print("  |cffffcc00/checkpvp debug|r - Toggle debug output")
    print("  |cffffcc00/checkpvp options|r - Open options panel")
end

-- Handle slash commands
local function HandleSlashCommand(msg)
    local command = string.lower(string.match(msg, "^(%S*)") or "")

    if command == "" or command == "help" then
        ShowHelp()
    elseif command == "useurl" then
        ns.SetConfig("COPY_MODE", "url")
        print("|cff00ff00Check-PvP Assistant:|r Now copying full URLs")
    elseif command == "usename" then
        ns.SetConfig("COPY_MODE", "name")
        print("|cff00ff00Check-PvP Assistant:|r Now copying name-realm")
    elseif command == "mode" then
        local modeText = ns.config.COPY_MODE == "name" and "name-realm" or "full URL"
        print("|cff00ff00Check-PvP Assistant:|r Current copy mode:", modeText)
    elseif command == "autoclose" then
        local newValue = not ns.config.AUTO_CLOSE_DIALOG
        ns.SetConfig("AUTO_CLOSE_DIALOG", newValue)
        local statusText = newValue and "enabled" or "disabled"
        print("|cff00ff00Check-PvP Assistant:|r Auto-close dialog", statusText)
    elseif command == "debug" then
        local newValue = not ns.config.DEBUG
        ns.SetConfig("DEBUG", newValue)
        local statusText = newValue and "enabled" or "disabled"
        print("|cff00ff00Check-PvP Assistant:|r Debug output", statusText)
    elseif command == "options" then
        ns.options.Open()
    else
        print("|cffff0000Check-PvP Assistant:|r Unknown command:", command)
        ShowHelp()
    end
end

-- Register slash commands
function ns.commands.RegisterSlashCommands()
    SLASH_CHECKPVPCONFIG1 = "/checkpvp"
    SLASH_CHECKPVPCONFIG2 = "/cpvp"
    SlashCmdList["CHECKPVPCONFIG"] = HandleSlashCommand

    ns.utils.DebugPrint("Slash commands registered")
end
