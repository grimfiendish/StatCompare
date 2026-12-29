-- Talents that change stats the item scanner can't see.
-- Only player talents are read.

-- Turtle WoW clones' rogue talent (Combat tree). Rank 1 = 2%, rank 2 = 5% melee attack speed.
-- It also shortens the time between Energy ticks by an amount equal to Agility.
local BLADE_RUSH_NAME = "Blade Rush";
local BLADE_RUSH_HASTE = { 2, 5 };

local function _GetTalentRank(talentName)
	local t, i;
	for t = 1, GetNumTalentTabs() do
		for i = 1, GetNumTalents(t) do
			local name, _, _, _, rank = GetTalentInfo(t, i);
			if name == talentName then
				return rank or 0;
			end
		end
	end
	return 0;
end

function StatCompare_TalentBonuses_Scan(bonuses, unit)
	if unit ~= "player" then
		return;
	end
	local _, class = UnitClass("player");
	if class ~= "ROGUE" then
		return;
	end

	local rank = _GetTalentRank(BLADE_RUSH_NAME);
	if rank > 0 and BLADE_RUSH_HASTE[rank] then
		bonuses["MELEEHASTE"] = (bonuses["MELEEHASTE"] or 0) + BLADE_RUSH_HASTE[rank];
		local _, agility = UnitStat("player", 2);
		if agility and agility > 0 then
			bonuses["ENERGYTICK"] = (bonuses["ENERGYTICK"] or 0) + agility;
		end
	end
end
