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

function StatCompare_GetSpiritualGuidanceBonus(rank)
	local ratio = SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE].spiritratio[rank];
	if not ratio or ratio == 0 then return 0; end
	local _, spirit = UnitStat("player", 5);
	return math.floor(ratio * spirit);
end

local function StatCompare_FindPlayerTalentRank(texture)
	local expected = string.lower(texture);
	for tab = 1, GetNumTalentTabs() do
		for index = 1, GetNumTalents(tab) do
			local _, icon, _, _, rank = GetTalentInfo(tab, index);
			if icon and string.lower(icon) == expected then
				return rank or 0;
			end
		end
	end
	return 0;
end

function StatCompare_SpellStats_CheckTalents(talentId)
	local talent = SC_Talents[talentId];
	if not talent or not talent.rankratio or not talent.texture then return 0; end
	return talent.rankratio[StatCompare_FindPlayerTalentRank(talent.texture)] or 0;
end

function StatCompare_GetPlayerSpellDamageTalentBonus()
	local _, class = UnitClass("player");
	if class ~= "PRIEST" then return 0; end
	local talent = SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE];
	return StatCompare_GetSpiritualGuidanceBonus(StatCompare_FindPlayerTalentRank(talent.texture));
end

function StatCompare_GetIroncladHealingBonus(talentRanks)
	local ironcladIcon = "interface\\icons\\inv_shoulder_30";
	local toughnessIcon = "interface\\icons\\spell_holy_devotion";
	local ironclad = 0;
	local toughness = 0;
	if talentRanks then
		ironclad = talentRanks[ironcladIcon] or 0;
		toughness = talentRanks[toughnessIcon] or 0;
	else
		ironclad = StatCompare_FindPlayerTalentRank(ironcladIcon);
		if ironclad > 0 then
			toughness = StatCompare_FindPlayerTalentRank(toughnessIcon);
		end
	end
	if ironclad > 0 then
		local armor = UnitArmor("player");
		local _, agility = UnitStat("player", 2);
		-- Match the BCS estimate of item armor before Toughness.
		local itemArmorWithToughness = math.max(0, armor - 2 * agility);
		return math.floor(itemArmorWithToughness * ironclad / (100 + 2 * toughness));
	end
	return 0;
end
