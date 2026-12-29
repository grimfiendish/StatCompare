-- Talents that change stats the item scanner can't see.
-- Only player talents are read.

-- Turtle WoW clones' rogue talent (Combat tree). Rank 1 = 2%, rank 2 = 5% melee attack speed.
-- It also shortens the time between Energy ticks by an amount equal to Agility.
local BLADE_RUSH_ICON = "Interface\\Icons\\Ability_Warrior_WeaponMastery";
local BLADE_RUSH_HASTE = { 2, 5 };
local BLADE_RUSH_ENERGY_AURA = { 6, 12 };
local BASE_ENERGY_TICK_MS = 2000;

function StatCompare_ReadPlayerTalentRanks(sharedTalents)
	local ranks = { icons = {}, names = {} };
	local function add(name, icon, rank)
		rank = rank or 0;
		if icon then
			local key = string.lower(icon);
			if ranks.icons[key] then
				ranks.icons[key].ambiguous = true;
			else
				ranks.icons[key] = { rank = rank };
			end
		end
		if name then ranks.names[name] = rank; end
	end
	if sharedTalents then
		for _, talent in ipairs(sharedTalents) do add(talent.name, talent.icon, talent.rank); end
	else
		for tab = 1, GetNumTalentTabs() do
			for index = 1, GetNumTalents(tab) do
				local name, icon, _, _, rank = GetTalentInfo(tab, index);
				add(name, icon, rank);
			end
		end
	end
	return ranks;
end

function StatCompare_GetTalentRank(talentRanks, texture, englishName)
	if not talentRanks then return 0; end
	local icon = texture and talentRanks.icons[string.lower(texture)];
	if icon and not icon.ambiguous then return icon.rank; end
	return talentRanks.names[englishName] or 0;
end

-- These ranks use Octo tooltip values. Shared textures require the English
-- name unless the texture is known to be unique for the class.
local statTalents = {
	HUNTER = { { "Swift Reflexes", "MELEEHASTE", { 1, 2 } }, { "Surefooted", "TOHIT", { 1, 2, 3 } } },
	MAGE = { { "Arcane Subtlety", "DETARRES", { 5, 10 } } },
	PRIEST = { { "Mental Strength", "SPELLHASTE", { 1, 2, 3 } } },
	WARRIOR = { { "Dual Wield Specialization", "OFFHANDHIT", { 2, 4, 6, 8, 10 } } },
	PALADIN = { { "Precision", "TOHIT", { 1, 2, 3 } }, { "Precision", "SPELLTOHIT", { 1, 2, 3 } } },
	ROGUE = { { "Malice", "RANGEDCRIT", { 1, 2, 3, 4, 5 } },
		{ "Precision", "TOHIT", { 1, 2, 3, 4, 5 } }, { "Serrated Blades", "ARMORPEN", { 300, 300, 300 } } },
}

function StatCompare_TalentBonuses_Scan(bonuses, unit, talentRanks)
	if unit ~= "player" then return; end
	local _, class = UnitClass("player");
	talentRanks = talentRanks or StatCompare_ReadPlayerTalentRanks();
	local rangedLink = GetInventoryItemLink("player", 18);
	if rangedLink and not (UnitHasRelicSlot and UnitHasRelicSlot("player")) then
		local rangedHit = (bonuses.RANGEDHIT or 0) + (bonuses.TOHIT or 0);
		if class == "HUNTER" then
			rangedHit = rangedHit + StatCompare_GetTalentRank(talentRanks, nil, "Surefooted");
		elseif class == "MAGE" or class == "PRIEST" then
			local _, _, itemId = string.find(rangedLink, "item:(%d+)");
			if itemId then
				local _, _, _, _, _, weaponType = GetItemInfo(tonumber(itemId));
				if weaponType == "Wands" or weaponType == "Baguettes"
					or (class == "PRIEST" and (weaponType == "Bows" or weaponType == "Arcs")) then
					rangedHit = rangedHit + 5 * StatCompare_GetTalentRank(talentRanks, nil, "Wand Specialization");
				end
			end
		end
		if rangedHit ~= 0 then bonuses.RANGEDHIT = rangedHit; end
	end
	for _, talent in ipairs(statTalents[class] or {}) do
		local value = talent[3][StatCompare_GetTalentRank(talentRanks, nil, talent[1])];
		if value then bonuses[talent[2]] = (bonuses[talent[2]] or 0) + value; end
	end
	if class == "ROGUE" then
		local rank = StatCompare_GetTalentRank(talentRanks, BLADE_RUSH_ICON, "Blade Rush");
		local haste = BLADE_RUSH_HASTE[rank];
		if haste then
			bonuses.MELEEHASTE = (bonuses.MELEEHASTE or 0) + haste;
			local _, agility = UnitStat("player", 2);
			if agility and agility > 0 then
				-- Tortoise Player::RegenerateAll truncates the modifier and leaves at least 1 ms.
				local reduction = math.min(BASE_ENERGY_TICK_MS - 1, math.floor(BLADE_RUSH_ENERGY_AURA[rank] * agility / 10));
				bonuses.ENERGYTICK = (bonuses.ENERGYTICK or 0) + reduction;
			end
		end
	end
end

function StatCompare_GetSpiritualGuidanceBonus(rank)
	local ratio = SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE].spiritratio[rank];
	if not ratio or ratio == 0 then return 0; end
	local _, spirit = UnitStat("player", 5);
	return math.floor(ratio * spirit);
end

function StatCompare_SpellStats_CheckTalents(talentId, talentRanks)
	local talent = SC_Talents[talentId];
	if not talent or not talent.rankratio or not talent.texture then return 0; end
	return talent.rankratio[StatCompare_GetTalentRank(talentRanks or StatCompare_ReadPlayerTalentRanks(), talent.texture, talent.englishName)] or 0;
end

function StatCompare_GetPlayerSpellDamageTalentBonus(talentRanks)
	local _, class = UnitClass("player");
	if class ~= "PRIEST" then return 0; end
	local talent = SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE];
	return StatCompare_GetSpiritualGuidanceBonus(StatCompare_GetTalentRank(talentRanks or StatCompare_ReadPlayerTalentRanks(), talent.texture, talent.englishName));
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
