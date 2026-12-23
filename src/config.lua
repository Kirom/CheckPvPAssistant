-- Check-PvP Assistant Configuration
-- This file contains user-configurable settings for the addon

local _, ns = ...

-- Create config namespace
ns.config = {}

-- Default configuration values
local defaults = {
    DEBUG = false,                                -- Set to true to enable debug output
    COPY_MODE = "name",                           -- Copy mode: "url" for full URL, "name" for name-realm
    AUTO_CLOSE_DIALOG = true,                     -- Auto-close copy dialog after Ctrl+C
}

-- Fixed settings (not user-configurable)
ns.config.MENU_TEXT = "Check PvP"                 -- Text shown in context menus
ns.config.DIALOG_TITLE = "Check PvP"              -- Title of the URL dialog
ns.config.FRAME_STRATA = "DIALOG"                 -- Frame strata for URL dialog
ns.config.FRAME_LEVEL = 100                       -- Frame level for URL dialog

-- Function to detect game version and set appropriate base URL
local function GetBaseURL()
    -- Use WOW_PROJECT_ID for reliable version detection
    -- Reference: https://warcraft.wiki.gg/wiki/WOW_PROJECT_ID
    local projectID = WOW_PROJECT_ID

    if projectID == 19 then -- WOW_PROJECT_MISTS_CLASSIC
        -- Mists of Pandaria Classic
        return "https://check-pvp-classic.fr"
    elseif projectID == 18 then -- WOW_PROJECT_CAMELOT
        -- WoW Forever
        return "https://forever.check-pvp.fr"
    elseif projectID == 1 then -- WOW_PROJECT_MAINLINE
        -- Retail (TWW and future expansions)
        return "https://check-pvp.fr"
    else
        -- Fallback for unsupported project IDs - assume retail
        return "https://check-pvp.fr"
    end
end

ns.config.BASE_URL = GetBaseURL()                  -- Base URL for Check-PvP website (version-dependent)

-- Initialize config with defaults
for key, value in pairs(defaults) do
    ns.config[key] = value
end

-- Function to load user settings from saved variables
local function LoadUserConfig()
    if CheckPvPAssistantDB then
        for key, value in pairs(CheckPvPAssistantDB) do
            if defaults[key] ~= nil then          -- Only load known config keys
                ns.config[key] = value
            end
        end
    end
end

-- Function to save user settings to saved variables
function ns.SetConfig(key, value)
    if defaults[key] ~= nil then
        ns.config[key] = value
        CheckPvPAssistantDB = CheckPvPAssistantDB or {}
        CheckPvPAssistantDB[key] = value

        -- Refresh options panel
        if ns.options and ns.options.RefreshOptionsPanel then
            ns.options.RefreshOptionsPanel()
        end
    else
        print("|cffff0000Check-PvP Assistant:|r Unknown config key:", key)
    end
end

-- Initialize saved variables and load user config
local configFrame = CreateFrame("Frame")
configFrame:RegisterEvent("ADDON_LOADED")
configFrame:SetScript("OnEvent", function(_, _, addonName)
    if addonName == "CheckPvPAssistant" then
        -- Initialize saved variables if they don't exist
        CheckPvPAssistantDB = CheckPvPAssistantDB or {}

        -- Load user configuration
        LoadUserConfig()

        -- Refresh options panel (delay to ensure it's created)
        if ns.options and ns.options.RefreshOptionsPanel then
            C_Timer.After(0.1, ns.options.RefreshOptionsPanel)
        end

        configFrame:UnregisterEvent("ADDON_LOADED")
    end
end)