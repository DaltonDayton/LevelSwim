local DEFAULT_PITCH_LIMIT = 88
local RELEASE_DELAY = 0
local SWIM_CHECK_INTERVAL = 0.25

local button = CreateFrame("Button", "LevelSwimButton", UIParent, "UIPanelButtonTemplate")
button:SetSize(80, 28)
button:SetText("Level")
button:SetPoint("CENTER", 0, -200)
button:SetMovable(true)
button:SetClampedToScreen(true)
button:RegisterForDrag("LeftButton")
button:SetScript("OnDragStart", button.StartMoving)
button:SetScript("OnDragStop", button.StopMovingOrSizing)
button:Hide()

button:SetScript("OnClick", function()
    ConsoleExec("pitchlimit 0")
    local startedMouselook = not IsMouselooking()
    if startedMouselook then MouselookStart() end
    C_Timer.After(RELEASE_DELAY, function()
        if startedMouselook then MouselookStop() end
        ConsoleExec("pitchlimit " .. DEFAULT_PITCH_LIMIT)
    end)
end)

local function dismissed()
    return LevelSwimDB ~= nil and LevelSwimDB.dismissed == true
end

C_Timer.NewTicker(SWIM_CHECK_INTERVAL, function()
    button:SetShown(IsSwimming() and not dismissed())
end)

SLASH_LEVELSWIM1 = "/levelswim"
SlashCmdList.LEVELSWIM = function()
    LevelSwimDB = LevelSwimDB or {}
    LevelSwimDB.dismissed = not LevelSwimDB.dismissed
    print("Level Swim: button " .. (LevelSwimDB.dismissed and "hidden" or "shown while swimming") .. ". Type /levelswim to switch.")
end
