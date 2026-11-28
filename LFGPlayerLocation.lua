-- LFG Player Location: shows a solo lister's current zone in the Group Finder
-- browse list, right-aligned on the same line as the playstyle (Relaxed, Competitive...).
-- Reads areaName from C_LFGList.GetSearchResultPlayerInfo.

local ZONE_COLOR = { r = 0.55, g = 0.85, b = 1.0 }
local DIM_COLOR  = { r = 0.5,  g = 0.5,  b = 0.5 }
local RIGHT_INSET = -10

local function IsSecret(v)
	return issecretvalue and issecretvalue(v)
end

local function GetZoneText(row)
	local fs = row.LPL_Zone
	if not fs then
		fs = row:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
		fs:SetJustifyH("RIGHT")
		fs:SetMaxLines(1)
		fs:SetWordWrap(false)
		fs:SetPoint("TOP", row.PlaystyleLabel, "TOP", 0, 0)
		fs:SetPoint("BOTTOM", row.PlaystyleLabel, "BOTTOM", 0, 0)
		fs:SetPoint("RIGHT", row, "RIGHT", RIGHT_INSET, 0)
		fs:SetPoint("LEFT", row.PlaystyleLabel, "RIGHT", 8, 0)
		row.LPL_Zone = fs
	end
	return fs
end

local function OnRowUpdate(row)
	if not row or not row.resultID or not row.PlaystyleLabel then return end
	local fs = GetZoneText(row)
	fs:Hide()

	local info = C_LFGList.GetSearchResultInfo(row.resultID)
	if not info then return end
	local numMembers, isDelisted = info.numMembers, info.isDelisted
	if IsSecret(numMembers) or IsSecret(isDelisted) then return end
	if numMembers ~= 1 then return end

	local player = C_LFGList.GetSearchResultPlayerInfo(row.resultID, 1)
	if not player or IsSecret(player) then return end
	local zone = player.areaName
	if zone == nil or IsSecret(zone) or zone == "" then return end

	local c = isDelisted and DIM_COLOR or ZONE_COLOR
	fs:SetText("in " .. zone)
	fs:SetTextColor(c.r, c.g, c.b)
	fs:Show()
end

local hooked = false
local function TryHook()
	if hooked or type(LFGBrowseSearchEntry_Update) ~= "function" then return end
	hooksecurefunc("LFGBrowseSearchEntry_Update", OnRowUpdate)
	hooked = true
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:SetScript("OnEvent", function(self, _, name)
	if name == "Blizzard_GroupFinder_VanillaStyle" or name == "LFGPlayerLocation" then
		TryHook()
		if hooked then self:UnregisterEvent("ADDON_LOADED") end
	end
end)
TryHook()
