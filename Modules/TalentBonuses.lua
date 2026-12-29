-- Talents that change stats the item scanner can't see.
-- Only player talents are read.

-- Turtle WoW clones' rogue talent (Combat tree). Rank 1 = 2%, rank 2 = 5% melee attack speed.
-- It also shortens the time between Energy ticks by an amount equal to Agility.
local BLADE_RUSH_ICON = "Interface\\Icons\\Ability_Warrior_WeaponMastery";
local BLADE_RUSH_HASTE = { 2, 5 };

function StatCompare_ReadPlayerTalentRanks()
	local ranks = { icons = {}, names = {} };
	for tab = 1, GetNumTalentTabs() do
		for index = 1, GetNumTalents(tab) do
			local name, icon, _, _, rank = GetTalentInfo(tab, index);
			rank = rank or 0;
			if icon then
				local key = string.lower(icon);
				-- Keep the last learned rank if multiple talents share an icon.
				if rank > 0 or ranks.icons[key] == nil then
					ranks.icons[key] = rank;
				end
			end
			if name then
				ranks.names[name] = rank;
			end
		end
	end
	return ranks;
end

function StatCompare_GetTalentRank(talentRanks, texture, englishName)
	if not talentRanks then return 0; end
	local rank = talentRanks.icons[string.lower(texture)];
	if rank == nil then
		rank = talentRanks.names[englishName];
	end
	return rank or 0;
end

function StatCompare_TalentBonuses_Scan(bonuses, unit)
	if unit ~= "player" then
		return;
	end
	local _, class = UnitClass("player");
	if class ~= "ROGUE" then
		return;
	end

	local rank = StatCompare_GetTalentRank(StatCompare_ReadPlayerTalentRanks(), BLADE_RUSH_ICON, "Blade Rush");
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

function StatCompare_SpellStats_CheckTalents(talentId)
	local talent = SC_Talents[talentId];
	if not talent or not talent.rankratio or not talent.texture then return 0; end
	return talent.rankratio[StatCompare_GetTalentRank(StatCompare_ReadPlayerTalentRanks(), talent.texture, talent.englishName)] or 0;
end

function StatCompare_GetPlayerSpellDamageTalentBonus()
	local _, class = UnitClass("player");
	if class ~= "PRIEST" then return 0; end
	local talent = SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE];
	return StatCompare_GetSpiritualGuidanceBonus(StatCompare_GetTalentRank(StatCompare_ReadPlayerTalentRanks(), talent.texture, talent.englishName));
end

function StatCompare_GetIroncladHealingBonus(talentRanks)
	local ironcladIcon = "interface\\icons\\inv_shoulder_30";
	local toughnessIcon = "interface\\icons\\spell_holy_devotion";
	talentRanks = talentRanks or StatCompare_ReadPlayerTalentRanks();
	local ironclad = StatCompare_GetTalentRank(talentRanks, ironcladIcon, "Ironclad");
	if ironclad > 0 then
		local toughness = StatCompare_GetTalentRank(talentRanks, toughnessIcon, "Toughness");
		local armor = UnitArmor("player");
		local _, agility = UnitStat("player", 2);
		-- Match the BCS estimate of item armor before Toughness.
		local itemArmorWithToughness = math.max(0, armor - 2 * agility);
		return math.floor(itemArmorWithToughness * ironclad / (100 + 2 * toughness));
	end
	return 0;
end
