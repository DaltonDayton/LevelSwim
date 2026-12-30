local AQUATIC_FORM_ID = 4
local AQUATIC_SPELL_ID = 1066
local DEFAULT_PITCH_LIMIT = 88
local RELEASE_DELAY = 0

local function inAquaticForm()
    if GetShapeshiftFormID() == AQUATIC_FORM_ID then return true end
    local index = GetShapeshiftForm()
    if index == 0 then return false end
    local _, _, _, spellID = GetShapeshiftFormInfo(index)
    return spellID == AQUATIC_SPELL_ID
end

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

button:RegisterEvent("PLAYER_ENTERING_WORLD")
button:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
button:SetScript("OnEvent", function(self)
    self:SetShown(inAquaticForm())
end)
