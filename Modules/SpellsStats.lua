--[[
  Spell Stats helper by LastHime
    Spells 
]]

if StatCompare_TutorialIconExplanation then
	StatCompare_TutorialIconExplanation["Interface\\Icons\\INV_Misc_Book_08"] = STATCOMPARE_TUTORIAL_SPELLBOOK_ICON
end

-- From https://github.com/refaim/SortBags/blob/master/SortBags.lua#L6
local function IsPlayingOnTurtleWoW()
	-- https://github.com/refaim/Turtle-WoW-UI-Source/blob/d6137c2ebd291f10ce284e586a5733dd5141bef2/Interface/FrameXML/TargetFrame.xml#L183
	return TargetHPText ~= nil and TargetHPPercText ~= nil
end


-- Global var
StatCompare_SpellsVals = {};

--[[
 Cast ratio :
  Instant : 0.429
  1.5s : 0.429
  2.0s : 0.571
  2.5s : 0.714
  3.0s : 0.857
  >= 3.5s : 1.0
  
   ActualBenefit = AdvertisedBenefit * (CastingTime / 3.5)

 Level ratio :
  1 : 0.288
  2 : 0.3
  4 : 0.40
  6 : 0.475
  8 : 0.55
  10 : 0.625
  12 : 0.70
  14 : 0.775
  16 : 0.845
  18 : 0.925
  >= 20 : 1.0
  
   EffectiveBonus = (1-((20-LevelLearnt)*0.0375))*AdvertisedBonus
]]

--[[
  ************* TALENTS *************
]]
-- Druid
SC_TALENT_GIF_OF_NATURE = 1;
SC_TALENT_IMPROVED_MOONFIRE = 3;
SC_TALENT_VENGEANCE=4;
SC_TALENT_INTENSITY=5;
-- Priest
SC_TALENT_SPIRITUAL_HEALING = 11;
SC_TALENT_IMPROVED_RENEW = 12;
SC_TALENT_SPIRITUAL_GUIDANCE = 13;
SC_TALENT_FORCE_OF_WILL = 14;
local SC_TALENT_DARKNESS = 15;
local SC_EMPOWERED_RECOVERY_ICON = "interface\\icons\\spell_holy_resurrection";
local SC_DIVINITY_ICON = "interface\\icons\\spell_holy_sealofsalvation";
local SC_IMPROVED_PWS_ICON = "interface\\icons\\spell_holy_powerwordshield";
SC_TALENT_MEDITATION = 16;
-- Shaman
SC_TALENT_ELEMENTAL_FURY = 23;
-- Paladin
SC_TALENT_HEALING_LIGHT = 31;
-- Warlock
SC_TALENT_IMPROVED_DRAINS = 40;
SC_TALENT_IMPROVED_CURSE_OF_AGONY = 41;
SC_TALENT_SHADOW_MASTERY = 42;
SC_TALENT_IMPROVED_IMMOLATE = 43;
SC_TALENT_RUIN = 44;
SC_TALENT_EMBERSTOM = 45;

local SC_TALENT_MOONFURY = 6;

local SC_TALENT_CONCUSSION = 24;

local SC_TALENT_CALL_OF_FLAME = 25;

local SC_TALENT_ELEMENTAL_FURY_CRIT = 26;

local SC_TALENT_FIRE_POWER = 51;

local SC_TALENT_PIERCING_ICE = 52;

local SC_TALENT_ICE_SHARDS = 53;

local SC_TALENT_ARCANE_POTENCY = 54;

SC_Talents = {
  [SC_TALENT_ARCANE_POTENCY] = {englishName="Arcane Potency", type="c", rankratio = {[1]=1.5, [2]=2}; texture="Interface\\Icons\\INV_Enchant_EssenceMagicLarge" };
  [SC_TALENT_ICE_SHARDS] = {englishName="Ice Shards", type="c", rankratio = {[1]=1.2, [2]=1.4, [3]=1.6, [4]=1.8, [5]=2}; texture="Interface\\Icons\\Spell_Frost_IceShard" };
  [SC_TALENT_PIERCING_ICE] = {englishName="Piercing Ice", type="n", rankratio = {[1]=1.02, [2]=1.04, [3]=1.06}; texture="Interface\\Icons\\Spell_Frost_FrostBolt" };
  [SC_TALENT_FIRE_POWER] = {englishName="Fire Power", type="n", rankratio = {[1]=1.02, [2]=1.04, [3]=1.06, [4]=1.08, [5]=1.1}; texture="Interface\\Icons\\Spell_Fire_Immolation" };
  [SC_TALENT_ELEMENTAL_FURY_CRIT] = {englishName="Elemental Fury", type="c", rankratio = {[1]=1.5, [2]=2}; texture="Interface\\Icons\\Spell_Fire_Volcano" };
  [SC_TALENT_CALL_OF_FLAME] = {englishName="Call of Flame", type="n", rankratio = {[1]=1.05, [2]=1.1, [3]=1.15}; texture="Interface\\Icons\\Spell_Fire_Immolation" };
  [SC_TALENT_CONCUSSION] = {englishName="Concussion", type="n", rankratio = {[1]=1.01, [2]=1.02, [3]=1.03, [4]=1.04, [5]=1.05}; texture="Interface\\Icons\\Spell_Fire_Fireball" };
  [SC_TALENT_MOONFURY] = {englishName="Moonfury", type="n", rankratio = {[1]=1.04, [2]=1.08, [3]=1.12}; texture="Interface\\Icons\\Spell_Nature_MoonGlow" };
-- Druid
  [SC_TALENT_GIF_OF_NATURE] = {englishName="Gift of Nature", type="n", rankratio = {[0]=1.00; [1]=1.02; [2]=1.04; [3]=1.06; [4]=1.08; [5]=1.10}; texture="Interface\\Icons\\Spell_Nature_ProtectionformNature" };
  [SC_TALENT_IMPROVED_MOONFIRE] = {englishName="Improved Moonfire", type="n", rankratio = {[1]=1.05, [2]=1.1}; texture="Interface\\Icons\\Spell_Nature_Starfall" };
  [SC_TALENT_VENGEANCE] = {englishName="Vengeance", type="c", rankratio = {[1]=1.2, [2]=1.4, [3]=1.6, [4]=1.8, [5]=2}; texture="Interface\\Icons\\Spell_Nature_Purge" };
  [SC_TALENT_INTENSITY] = {englishName="Intensity", type="n", rankratio={[0]=0.0;[1]=0.05;[2]=0.10;[3]=0.15;}; texture="Interface\\Icons\\Spell_Frost_WindWalkOn"};
-- Priest
  [SC_TALENT_SPIRITUAL_HEALING] = {englishName="Spiritual Healing", type="n", rankratio = {[1]=1.06; [2]=1.12; [3]=1.18; [4]=1.24; [5]=1.30}; texture="Interface\\Icons\\Spell_Nature_MoonGlow" };
  [SC_TALENT_IMPROVED_RENEW] = {englishName="Improved Renew", type="n", rankratio = {[1]=1.05; [2]=1.10; [3]=1.15}; texture="Interface\\Icons\\Spell_Holy_Renew" };
  [SC_TALENT_SPIRITUAL_GUIDANCE] = {englishName="Spiritual Guidance", type="n", spiritratio = {[0]=0.00; [1]=0.05; [2]=0.10; [3]=0.15; [4]=0.20; [5]=0.25}; texture="Interface\\Icons\\Spell_Holy_SpiritualGuidence" };
  [SC_TALENT_FORCE_OF_WILL] = {englishName="Force of Will", type="n", rankratio = {[1]=1.01; [2]=1.02; [3]=1.03; [4]=1.04; [5]=1.05}; texture="Interface\\Icons\\Spell_Nature_SlowingTotem" };
  [SC_TALENT_DARKNESS] = {englishName="Darkness", type="n", rankratio = {[1]=1.02; [2]=1.04; [3]=1.06; [4]=1.08; [5]=1.10}; texture="Interface\\Icons\\Spell_Shadow_Twilight" };
  [SC_TALENT_MEDITATION] = {englishName="Meditation", type="n", rankratio={[0]=0.0;[1]=0.05;[2]=0.10;[3]=0.15;}; texture = "Interface\\Icons\\Spell_Nature_Sleep"};
-- Shaman
  [SC_TALENT_ELEMENTAL_FURY] = {englishName="Elemental Fury", type="n", rankratio = {[1]=1.05, [2]=1.1}; texture="Interface\\Icons\\Spell_Fire_Volcano" };
-- Paladin
  [SC_TALENT_HEALING_LIGHT] = {englishName="Healing Light", type="n", rankratio = {[0]=1.00; [1]=1.04; [2]=1.08; [3]=1.12}; texture="Interface\\Icons\\Spell_Holy_HolyBolt" };
-- Warlock
  [SC_TALENT_IMPROVED_DRAINS] = {englishName="Improved Drains", type="n", rankratio = {[1]=1.05, [2]=1.1}; texture="Interface\\Icons\\Spell_Shadow_LifeDrain02" };
  [SC_TALENT_IMPROVED_CURSE_OF_AGONY] = {englishName="Improved Curse of Agony", type="n", rankratio = {[1]=1.03, [2]=1.06, [3]=1.1}; texture="Interface\\Icons\\Spell_Shadow_CurseOfSargeras" };
  [SC_TALENT_SHADOW_MASTERY] = {englishName="Shadow Mastery", type="n", rankratio = {[1]=1.02, [2]=1.04, [3]=1.06, [4]=1.08, [5]=1.1}; texture="Interface\\Icons\\Spell_Shadow_ShadeTrueSight" };
  [SC_TALENT_IMPROVED_IMMOLATE] = {englishName="Improved Immolate", type="n", rankratio = {[1]=1.04, [2]=1.08, [3]=1.12, [4]=1.16, [5]=1.2}; texture="Interface\\Icons\\Spell_Fire_Immolation" };
  [SC_TALENT_RUIN] = {englishName="Ruin", type="c", rankratio = {[1]=2}; texture="Interface\\Icons\\Spell_Shadow_ShadowWordPain" };
  [SC_TALENT_EMBERSTOM] = {englishName="Emberstorm", type="n", rankratio = {[1]=1.02, [2]=1.04, [3]=1.06, [4]=1.08, [5]=1.1}; texture="Interface\\Icons\\Spell_Fire_SelfDestruct" };
};
--[[
  ************* SPELLS *************
]]

-- Druid
SC_SPELL_FIRST_DRUID = 1;
  -- Casted
SC_SPELL_HEALING_TOUCH = 1;
SC_SPELL_REGROWTH = 2;
SC_SPELL_WRATH = 3;
SC_SPELL_STARFIRE = 4;
  -- Instant
SC_SPELL_REJUVENATION = 6;
SC_SPELL_REGROWTH_HOT = 7;
SC_SPELL_MOONFIRE = 8;
SC_SPELL_MOONFIRE_HOT = 9;
SC_SPELL_INSECTSWARM = 10;

  -- Group
  -- Channel
SC_SPELL_TRANQUILITY = 11;
  -- Other
SC_SPELL_INNERVATE = 16;
SC_SPELL_REBIRTH = 17;
SC_SPELL_REMOVE_CURSE = 18;
SC_SPELL_ABOLISH_POISON = 19;
SC_SPELL_CURE_POISON = 20;
SC_SPELL_LAST_DRUID = 20;

-- Priest
SC_SPELL_FIRST_PRIEST = 31;
  -- Casted
SC_SPELL_LESSER_HEAL = 31;
SC_SPELL_HEAL = 32;
SC_SPELL_FLASH_HEAL = 33;
SC_SPELL_GREATER_HEAL = 34;
SC_SPELL_HOLYFIRE = 35;
SC_SPELL_MANABURN = 36;
SC_SPELL_MINDBLAST = 37;
SC_SPELL_SMITE = 38;
  -- Instant
SC_SPELL_RENEW = 39;
SC_SPELL_HOLYNOVA = 40;
SC_SPELL_PAIN = 41;
SC_SPELL_MINDFLAY = 42;
  -- Group
SC_SPELL_PRAYER_OF_HEALING = 43;
  -- Channel
  -- Other
SC_SPELL_RESURRECTION = 46;
SC_SPELL_PWS = 47;
SC_SPELL_LIGHTWELL = 48;
SC_SPELL_HOLY_NOVA = 49;
SC_SPELL_POWER_INFUSION = 50;
SC_SPELL_LAST_PRIEST = 50;

-- Shaman
SC_SPELL_FIRST_SHAMAN = 51;
  -- Casted
SC_SPELL_HEALING_WAVE = 51;
SC_SPELL_LESSER_HEALING_WAVE = 52;
SC_SEPLL_CHAIN_LIGHTNING = 53;
SC_SPELL_LIGHTNING_BOLT = 54;
  -- Instant
SC_SPELL_EARTH_SHOCK = 55;
SC_SPELL_FLAME_SHOCK = 56;
SC_SPELL_FLAMESHOCK_DOT = 57;
SC_SPELL_FROST_SHOCK = 58;
  -- Group
SC_SPELL_CHAIN_HEAL = 59;
  -- Channel
  -- Other
SC_SPELL_REINCARNATION = 61;
SC_SPELL_ANCESTRAL_SPIRIT = 62;
SC_SPELL_MANA_TIDE = 63;
SC_SPELL_LAST_SHAMAN = 63;

-- Paladin
SC_SPELL_FIRST_PALADIN = 71;
  -- Casted
SC_SPELL_HOLY_LIGHT = 71;
SC_SPELL_FLASH_OF_LIGHT = 72;
SC_SPELL_CONSECRATION = 73;
SC_SPELL_EXORCISM = 74;
SC_SPELL_HAMMER_OF_WRATH = 75;
  -- Instant
SC_SPELL_HOLY_SHOCK_DMG = 76;
SC_SPELL_HOLY_SHOCK_HEALS = 77;
SC_SPELL_HOLY_WRATH = 78;
SC_SPELL_HOLY_STRIKE_DMG = 79; -- Turtle WoW Only.
SC_SPELL_HOLY_STRIKE_HEALS = 80; -- Turtle WoW Only.
  -- Group
  -- Channel
  -- Other
SC_SPELL_DIVINE_INTERVENTION = 81;
SC_SPELL_DIVINE_SHIELD = 82;
SC_SPELL_REDEMPTION = 83;
SC_SPELL_PURIFY = 84;
SC_SPELL_CLEANSE = 85;
SC_SPELL_LAST_PALADIN = 85;

-- Hunter
SC_SPELL_FIRST_HUNTER = 90;
SC_SPELL_SRCANE_SHOT = 90;
SC_SPELL_EXPLOSIVE_TRAP = 91;
SC_SPELL_EXPLOSIVE_TRAP_DOT = 92
SC_SPELL_IMMOLATION_TRAP = 93;
SC_SPELL_SERPENT_STING = 94;
SC_SPELL_VOLLEY = 95;
SC_SPELL_WYVERN_STING = 96;
SC_SPELL_LAST_HUNTER = 97;

-- Mage
SC_SPELL_FIRST_MAGE = 100;
SC_SPELL_ARCANEEXPLOSION = 100;
SC_SPELL_ARCANEMISSILES = 101;
SC_SPELL_BLASTWAVE = 102;
SC_SPELL_BLIZZARD = 103;
SC_SPELL_CONECODE = 104;
SC_SPELL_FIREBALL = 105;
SC_SPELL_FIREBLAST = 106;
SC_SPELL_FROSTBOLT = 107;
SC_SPELL_PYROBLAST = 108;
SC_SPELL_SCORCH = 109;
SC_SPELL_LAST_MAGE = 109;

-- Warlock
SC_SPELL_FIRST_WARLOCK = 110;
SC_SPELL_CONFLAGRATE = 110;
SC_SPELL_CORRUPTION = 111;
SC_SPELL_CURSE_OF_AGONY = 112;
SC_SPELL_DRAIN_LIFE = 113;
SC_SPELL_DRAIN_SOUL = 114;
SC_SPELL_DEATH_COIL = 115;
SC_SPELL_HELLFIRE = 116;
SC_SPELL_IMMOLATE = 117;
SC_SPELL_IMMOLATE_DOT = 118;
SC_SPELL_RAIN_OF_FIRE = 119;
SC_SPELL_SEARING_PAIN = 120;
SC_SPELL_SIPHON_LIFE = 121;
SC_SPELL_SHADOW_BOLT = 122;
SC_SPELL_SHADOWBURN = 123;
SC_SPELL_SOUL_FIRE = 124;
SC_SPELL_LAST_WARLOCK = 124;

SC_SpellCollections = {
-- Druid
	[SC_SPELL_HEALING_TOUCH] = {
		name = STATCOMPARE_HEALIN_TOUCH,
		type = "h",
		effect = "HEAL",
		l_rank = 1,
		h_rank = 11,
	},
	[SC_SPELL_REGROWTH] = {
		name = STATCOMPARE_REGROWTH,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 9,
		d_h_ot = SC_SPELL_REGROWTH_HOT,
	},
	[SC_SPELL_REJUVENATION] = {
		name = STATCOMPARE_REJUVENATION,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 11,
	},
	[SC_SPELL_TRANQUILITY] = {
		name = STATCOMPARE_TRANQUILITY,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 4,
	},
	[SC_SPELL_WRATH] = {
		name = STATCOMPARE_WRATH,
		effect = { "DMG", "NATUREDMG" },
		type = "a",
		l_rank = 8,
		h_rank = 8,
	},
	[SC_SPELL_STARFIRE] = {
		name = STATCOMPARE_STARFIRE,
		effect = { "DMG", "ARCANEDMG" },
		type = "a",
		l_rank = 7,
		h_rank = 7,
	},
	[SC_SPELL_MOONFIRE] = {
		name = STATCOMPARE_MOONFIRE,
		effect = { "DMG", "ARCANEDMG" },
		type = "a",
		l_rank = 10,
		h_rank = 10,
		d_h_ot = SC_SPELL_MOONFIRE_HOT,
	},
	[SC_SPELL_INSECTSWARM] = {
		name = STATCOMPARE_INSECTSWARM,
		effect = { "DMG", "NATUREDMG" },
		type = "a",
		l_rank = 5,
		h_rank = 5,
	},
-- Priest
	[SC_SPELL_LESSER_HEAL] = {
		name = STATCOMPARE_LESSER_HEAL,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 3,
	},
	[SC_SPELL_HEAL] = {
		name = STATCOMPARE_HEAL,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 4,
	},
	[SC_SPELL_FLASH_HEAL] = {
		name = STATCOMPARE_FLASH_HEAL,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 7,
	},
	[SC_SPELL_GREATER_HEAL] = {
		name = STATCOMPARE_GREATER_HEAL,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 5,
	},
	[SC_SPELL_RENEW] = {
		name = STATCOMPARE_RENEW,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 10,
	},
	[SC_SPELL_PRAYER_OF_HEALING] = {
		name = STATCOMPARE_PRAYER_OF_HEALING,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 5,
	},
	[SC_SPELL_SMITE] = {
		name = STATCOMPARE_SPELL_SMITE,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 1,
		h_rank = 9,
	},
	[SC_SPELL_HOLYFIRE] = {
		name = STATCOMPARE_SPELL_HOLYFIRE,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 1,
		h_rank = 8,
	},
	[SC_SPELL_HOLYNOVA] = {
		name = STATCOMPARE_SPELL_HOLYNOVA,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 1,
		h_rank = 6,
	},
	[SC_SPELL_HOLY_NOVA] = {
		name = STATCOMPARE_SPELL_HOLYNOVA,
		label = STATCOMPARE_HOLY_NOVA_HEAL_PER_ALLY,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 6,
	},
	[SC_SPELL_MANABURN] = {
		name = STATCOMPARE_SPELL_MANABURN,
		effect = { "DMG", "SHADOWDMG"},
		type = "a",
		l_rank = 1,
		h_rank = 5,
	},
	[SC_SPELL_MINDBLAST] = {
		name = STATCOMPARE_SPELL_MINDBLAST,
		effect = { "DMG", "SHADOWDMG"},
		type = "a",
		l_rank = 1,
		h_rank = 9,
	},
	[SC_SPELL_PAIN] = {
		name = STATCOMPARE_SPELL_PAIN,
		effect = { "DMG", "SHADOWDMG"},
		type = "a",
		l_rank = 1,
		h_rank = 8,
	},
	[SC_SPELL_MINDFLAY] = {
		name = STATCOMPARE_SPELL_MINDFLAY,
		effect = { "DMG", "SHADOWDMG"},
		type = "a",
		l_rank = 1,
		h_rank = 6,
	},
-- Shaman
	[SC_SPELL_HEALING_WAVE] = {
		name = STATCOMPARE_HEALING_WAVE,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 10,
	},
	[SC_SPELL_LESSER_HEALING_WAVE] = {
		name = STATCOMPARE_LESSER_HEALING_WAVE,
		effect = { "HEAL","LESSERHEALWAVE" },
		type = "h",
		l_rank = 1,
		h_rank = 6,
	},
	[SC_SPELL_CHAIN_HEAL] = {
		name = STATCOMPARE_CHAIN_HEAL,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 3,
	},
	[SC_SEPLL_CHAIN_LIGHTNING] = {
		name = STATCOMPARE_CHAIN_LIGHTNING,
		effect = {"DMG", "NATUREDMG", "CHAINLIGHTNING"},
		type = "a",
		l_rank = 4,
		h_rank = 4,
	},
	[SC_SPELL_LIGHTNING_BOLT] = {
		name = STATCOMPARE_LIGHTNING_BOLT,
		effect = {"DMG", "NATUREDMG", "LIGHTNINGBOLT"},
		type = "a",
		l_rank = 10,
		h_rank = 10,
	},
	[SC_SPELL_EARTH_SHOCK] = {
		name = STATCOMPARE_EARTH_SHOCK,
		effect = {"DMG", "NATUREDMG", "EARTHSHOCK"},
		type = "a",
		l_rank = 7,
		h_rank = 7,
	},
	[SC_SPELL_FLAME_SHOCK] = {
		name = STATCOMPARE_FLAME_SHOCK,
		effect = {"DMG", "FIREDMG", "FLAMESHOCK"},
		type = "a",
		l_rank = 6,
		h_rank = 6,
		d_h_ot = SC_SPELL_FLAMESHOCK_DOT,
	},
	[SC_SPELL_FROST_SHOCK] = {
		name = STATCOMPARE_FROST_SHOCK,
		effect = {"DMG", "FROSTDMG", "FROSTSHOCK"},
		type = "a",
		l_rank = 4,
		h_rank = 4,
	},
-- Paladin
	[SC_SPELL_HOLY_LIGHT] = {
		name = STATCOMPARE_HOLY_LIGHT,
		effect = "HEAL",
		type = "h",
		l_rank = 1,
		h_rank = 9,
	},
	[SC_SPELL_FLASH_OF_LIGHT] = {
		name = STATCOMPARE_FLASH_OF_LIGHT,
		effect = { "HEAL", "FLASHHOLYLIGHTHEAL" },
		type = "h",
		l_rank = 1,
		h_rank = 6,
	},
	[SC_SPELL_CONSECRATION] = {
		name = STATCOMPARE_CONSECRATION,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 5,
		h_rank = 5,
	},
	[SC_SPELL_EXORCISM] = {
		name = STATCOMPARE_EXORCISM,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_HAMMER_OF_WRATH] = {
		name = STATCOMPARE_HAMMER_OF_WRATH,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 3,
		h_rank = 3,
	},
	[SC_SPELL_HOLY_SHOCK_DMG] = {
		name = STATCOMPARE_HOLY_SHOCK,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 3,
		h_rank = 3,
	},
	[SC_SPELL_HOLY_SHOCK_HEALS] = {
		name = STATCOMPARE_HOLY_SHOCK,
		effect = { "HEAL" },
		type = "h",
		l_rank = 3,
		h_rank = 3,
	},
	[SC_SPELL_HOLY_WRATH] = {
		name = STATCOMPARE_HOLY_WRATH,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 2,
		h_rank = 2,
	},
-- Hunter
	[SC_SPELL_SRCANE_SHOT] = {
		name = STATCOMPARE_SRCANE_SHOT,
		effect = { "DMG", "ARCANEDMG" },
		type = "a",
		l_rank = 8,
		h_rank = 8,
	},
	[SC_SPELL_EXPLOSIVE_TRAP] = {
		name = STATCOMPARE_EXPLOSIVE_TRAP,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 3,
		h_rank = 3,
		d_h_ot = SC_SPELL_EXPLOSIVE_TRAP_DOT,
	},
	[SC_SPELL_IMMOLATION_TRAP] = {
		name = STATCOMPARE_IMMOLATION_TRAP,
		effect = {"DMG", "FIREDMG" },
		type = "a",
		l_rank = 5,
		h_rank = 5,
	},
	[SC_SPELL_SERPENT_STING] = {
		name = STATCOMPARE_SERPENT_STING,
		effect = { "DMG", "NATUREDMG" },
		type = "a",
		l_rank = 9,
		h_rank = 9,
	},
--	[SC_SPELL_VOLLEY] = {
--		name = STATCOMPARE_VOLLEY,
--		effect = { "DMG", "ARCANEDMG" },
--		type = "a",
--		l_rank = 3,
--		h_rank = 3,
--	},
-- Mage
	[SC_SPELL_ARCANEEXPLOSION] = {
		name = STATCOMPARE_ARCANEEXPLOSION,
		effect = { "DMG", "ARCANEDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_ARCANEMISSILES] = {
		name = STATCOMPARE_ARCANEMISSILES,
		effect = { "DMG", "ARCANEDMG" },
		type = "a",
		l_rank = 8,
		h_rank = 8,
	},
	[SC_SPELL_BLASTWAVE] = {
		name = STATCOMPARE_BLASTWAVE,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 5,
		h_rank = 5,
	},
	[SC_SPELL_BLIZZARD] = {
		name = STATCOMPARE_BLIZZARD,
		effect = { "DMG", "FROSTDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_CONECODE] = {
		name = STATCOMPARE_CONECOLD,
		effect = { "DMG", "FROSTDMG" },
		type = "a",
		l_rank = 5,
		h_rank = 5,
	},
	[SC_SPELL_FIREBALL] = {
		name = STATCOMPARE_FIREBALL,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 12,
		h_rank = 12,
	},
	[SC_SPELL_FIREBLAST] = {
		name = STATCOMPARE_FIREBLAST,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 7,
		h_rank = 7,
	},
	[SC_SPELL_FROSTBOLT] = {
		name = STATCOMPARE_FROSTBOLT,
		effect = { "DMG", "FROSTDMG" },
		type = "a",
		l_rank = 11,
		h_rank = 11,
	},
	[SC_SPELL_PYROBLAST] = {
		name = STATCOMPARE_PYROBLAST,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 8,
		h_rank = 8,
	},
	[SC_SPELL_SCORCH] = {
		name = STATCOMPARE_SCORCH,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 7,
		h_rank = 7,
	},
-- Warlock
	[SC_SPELL_CONFLAGRATE] = {
		name = STATCOMPARE_CONFLAGRATE,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 4,
		h_rank = 4,
	},
	[SC_SPELL_CORRUPTION] = {
		name = STATCOMPARE_CORRUPTION,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 7,
		h_rank = 7,
	},
	[SC_SPELL_CURSE_OF_AGONY] = {
		name = STATCOMPARE_CURSE_OF_AGONY,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_DRAIN_LIFE] = {
		name = STATCOMPARE_DRAIN_LIFE,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_DRAIN_SOUL] = {
		name = STATCOMPARE_DRAIN_SOUL,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 4,
		h_rank = 4,
	},
	[SC_SPELL_DEATH_COIL] = {
		name = STATCOMPARE_DEATH_COIL,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 3,
		h_rank = 3,
	},
	[SC_SPELL_HELLFIRE] = {
		name = STATCOMPARE_HELLFIRE,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 3,
		h_rank = 3,
	},
	[SC_SPELL_IMMOLATE] = {
		name = STATCOMPARE_IMMOLATE,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 8,
		h_rank = 8,
		d_h_ot = SC_SPELL_IMMOLATE_DOT,
	},
	[SC_SPELL_RAIN_OF_FIRE] = {
		name = STATCOMPARE_RAIN_OF_FIRE,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 4,
		h_rank = 4,
	},
	[SC_SPELL_SEARING_PAIN] = {
		name = STATCOMPARE_SEARING_PAIN,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_SIPHON_LIFE] = {
		name = STATCOMPARE_SIPHON_LIFE,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 4,
		h_rank = 4,
	},
	[SC_SPELL_SHADOW_BOLT] = {
		name = STATCOMPARE_SHADOW_BOLT,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 10,
		h_rank = 10,
	},
	[SC_SPELL_SHADOWBURN] = {
		name = STATCOMPARE_SHADOWBURN,
		effect = { "DMG", "SHADOWDMG" },
		type = "a",
		l_rank = 6,
		h_rank = 6,
	},
	[SC_SPELL_SOUL_FIRE] = {
		name = STATCOMPARE_SOUL_FIRE,
		effect = { "DMG", "FIREDMG" },
		type = "a",
		l_rank = 2,
		h_rank = 2,
	},
}


SC_SpellRanks = {
-- Druid
  -- Casted
  [SC_SPELL_HEALING_TOUCH] = {
    [1] = { base=47, castratio=0.429, levelratio=0.288 },
    [2] = { base=106, castratio=0.571, levelratio=0.55 },
    [3] = { base=228, castratio=0.714, levelratio=0.775 },
    [4] = { base=417, castratio=0.857, levelratio=1.0 },
    [5] = { base=650, castratio=1.0, levelratio=1.0 },
    [6] = { base=838, castratio=1.0, levelratio=1.0 },
    [7] = { base=1050, castratio=1.0, levelratio=1.0 },
    [8] = { base=1339, castratio=1.0, levelratio=1.0 },
    [9] = { base=1685, castratio=1.0, levelratio=1.0 },
    [10] = { base=2086, castratio=1.0, levelratio=1.0 },
    [11] = { base=2472, castratio=1.0, levelratio=1.0 },
  },
  [SC_SPELL_REGROWTH] = { -- Only 50% of the bonus because one spell, 2 effects
    [1] = { base=100, castratio=0.571*0.50, levelratio=0.70 },
    [2] = { base=188, castratio=0.571*0.50, levelratio=0.925 },
    [3] = { base=272, castratio=0.571*0.50, levelratio=1.0 },
    [4] = { base=357, castratio=0.571*0.50, levelratio=1.0 },
    [5] = { base=451, castratio=0.571*0.50, levelratio=1.0 },
    [6] = { base=566, castratio=0.571*0.50, levelratio=1.0 },
    [7] = { base=711, castratio=0.571*0.50, levelratio=1.0 },
    [8] = { base=887, castratio=0.571*0.50, levelratio=1.0 },
    [9] = { base=1061.5, castratio=0.571*0.50, levelratio=1.0 },
  },
  -- Instant
  [SC_SPELL_REJUVENATION] = { 
    [1] = { base=32, castratio=1.0*0.80, levelratio=0.40, tick=3, totle=4 },
    [2] = { base=56, castratio=1.0*0.80, levelratio=0.625, tick=3, totle=4 },
    [3] = { base=116, castratio=1.0*0.80, levelratio=0.845, tick=3, totle=4 },
    [4] = { base=180, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [5] = { base=244, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [6] = { base=304, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [7] = { base=388, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [8] = { base=488, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [9] = { base=608, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [10] = { base=756, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4 },
    [11] = { base=888, castratio=1.0*0.80, levelratio=1.0, tick=3, totle=4},
  },
  [SC_SPELL_REGROWTH_HOT] = { -- Only 50% of the bonus because one spell, 2 effects
    [1] = { base=98, castratio=1.0*0.50, levelratio=0.70, tick=3, totle=7 },
    [2] = { base=175, castratio=1.0*0.50, levelratio=0.925, tick=3, totle=7 },
    [3] = { base=259, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7 },
    [4] = { base=343, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7 },
    [5] = { base=427, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7 },
    [6] = { base=546, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7 },
    [7] = { base=686, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7 },
    [8] = { base=861, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7 },
    [9] = { base=1064, castratio=1.0*0.50, levelratio=1.0, tick=3, totle=7},
  },
  [SC_SPELL_MOONFIRE] = { -- Only 50% of the bonus because one spell, 2 effects
    [10] = { base=205.5, castratio=1.0*0.429/2, levelratio=1.0 },
  },
  [SC_SPELL_MOONFIRE_HOT] = { -- Only 50% of the bonus because one spell, 2 effects
    [10] = { base=384, castratio=1.0*0.80/2, levelratio=1.0, tick=3 , totle = 4},
  },
  [SC_SPELL_STARFIRE] = {
    [7] = { base=540, castratio=1.0, levelratio=1.0 },
  },
  [SC_SPELL_WRATH] = {
    [8] = { base=274.5, castratio=0.571, levelratio=1.0 },
  },
  [SC_SPELL_INSECTSWARM] = {
    [5] = { base=324, castratio=1.0, levelratio=1.0, tick=2, totle=6 },
  },

  -- Group
  -- Channel
  [SC_SPELL_TRANQUILITY] = {
    [1] = { base=470, castratio=0.33, levelratio=1.0, tick=2, totle=5 },
    [2] = { base=690, castratio=0.33, levelratio=1.0, tick=2, totle=5 },
    [3] = { base=1025, castratio=0.33, levelratio=1.0, tick=2, totle=5 },
    [4] = { base=1470, castratio=0.33, levelratio=1.0, tick=2, totle=5 },
  },

-- Priest
-- Base values and ranks from the OctoWoW spell database.
  [SC_SPELL_LESSER_HEAL] = {
    [1] = { base=52, castratio=0.429, levelratio=0.288 },
    [2] = { base=83, castratio=0.571, levelratio=0.4 },
    [3] = { base=154, castratio=0.714, levelratio=0.625 },
  },
  [SC_SPELL_HEAL] = {
    [1] = { base=330, castratio=0.857, levelratio=0.85 },
    [2] = { base=476, castratio=0.857, levelratio=1 },
    [3] = { base=624, castratio=0.857, levelratio=1 },
    [4] = { base=770, castratio=0.857, levelratio=1 },
  },
  [SC_SPELL_FLASH_HEAL] = {
    [1] = { base=224, castratio=0.429, levelratio=1 },
    [2] = { base=297, castratio=0.429, levelratio=1 },
    [3] = { base=339, castratio=0.429, levelratio=1 },
    [4] = { base=413, castratio=0.429, levelratio=1 },
    [5] = { base=531.5, castratio=0.429, levelratio=1 },
    [6] = { base=659, castratio=0.429, levelratio=1 },
    -- OctoWoW Flash Heal rank 7 calibration from normal heals at 36 and 904 healing.
    [7] = { base=820.5, castratio=0.37, levelratio=1 },
  },
  [SC_SPELL_GREATER_HEAL] = {
    [1] = { base=918.5, castratio=0.857, levelratio=1 },
    [2] = { base=1169.5, castratio=0.857, levelratio=1 },
    [3] = { base=1457.5, castratio=0.857, levelratio=1 },
    [4] = { base=1793.5, castratio=0.857, levelratio=1 },
    [5] = { base=1966.5, castratio=0.857, levelratio=1 },
  },
  [SC_SPELL_RENEW] = {
    [1] = { base=45, castratio=1, levelratio=0.55, tick=3, totle=5 },
    [2] = { base=100, castratio=1, levelratio=0.775, tick=3, totle=5 },
    [3] = { base=175, castratio=1, levelratio=1, tick=3, totle=5 },
    [4] = { base=245, castratio=1, levelratio=1, tick=3, totle=5 },
    [5] = { base=315, castratio=1, levelratio=1, tick=3, totle=5 },
    [6] = { base=400, castratio=1, levelratio=1, tick=3, totle=5 },
    [7] = { base=510, castratio=1, levelratio=1, tick=3, totle=5 },
    [8] = { base=650, castratio=1, levelratio=1, tick=3, totle=5 },
    [9] = { base=810, castratio=1, levelratio=1, tick=3, totle=5 },
    [10] = { base=970, castratio=1, levelratio=1, tick=3, totle=5 },
  },
  [SC_SPELL_PRAYER_OF_HEALING] = {
    [1] = { base=322, castratio=0.33, levelratio=1 },
    [2] = { base=404, castratio=0.33, levelratio=1 },
    [3] = { base=593, castratio=0.33, levelratio=1 },
    [4] = { base=820, castratio=0.33, levelratio=1 },
    [5] = { base=909.5, castratio=0.33, levelratio=1 },
  },
  [SC_SPELL_SMITE] = {
    [1] = { base=17, castratio=0.429, levelratio=0.2875 },
    [2] = { base=31, castratio=0.571, levelratio=0.475 },
    [3] = { base=62, castratio=0.714, levelratio=0.775 },
    [4] = { base=104, castratio=0.714, levelratio=1 },
    [5] = { base=168, castratio=0.714, levelratio=1 },
    [6] = { base=236, castratio=0.714, levelratio=1 },
    [7] = { base=316, castratio=0.714, levelratio=1 },
    [8] = { base=406, castratio=0.714, levelratio=1 },
    [9] = { base=429, castratio=0.714, levelratio=1 },
  },
  [SC_SPELL_HOLYFIRE] = {
    [1] = { base=88.5, castratio=1, levelratio=1, periodicBase=30 },
    [2] = { base=108.5, castratio=1, levelratio=1, periodicBase=40 },
    [3] = { base=149.5, castratio=1, levelratio=1, periodicBase=55 },
    [4] = { base=187.5, castratio=1, levelratio=1, periodicBase=65 },
    [5] = { base=231.5, castratio=1, levelratio=1, periodicBase=85 },
    [6] = { base=288.5, castratio=1, levelratio=1, periodicBase=100 },
    [7] = { base=345.5, castratio=1, levelratio=1, periodicBase=125 },
    [8] = { base=402.5, castratio=1, levelratio=1, periodicBase=145 },
  },
  [SC_SPELL_HOLYNOVA] = {
    [1] = { base=30.5, castratio=0.072, levelratio=1 },
    [2] = { base=54.5, castratio=0.072, levelratio=1 },
    [3] = { base=82.5, castratio=0.072, levelratio=1 },
    [4] = { base=114.5, castratio=0.072, levelratio=1 },
    [5] = { base=151.5, castratio=0.072, levelratio=1 },
    [6] = { base=195.5, castratio=0.072, levelratio=1 },
  },
  -- Healing ranges from OctoWoW's spell records. Use the Classic healing coefficient as an estimate.
  [SC_SPELL_HOLY_NOVA] = {
    [1] = { base=56.5, castratio=0.114, levelratio=1 },
    [2] = { base=92.5, castratio=0.114, levelratio=1 },
    [3] = { base=130.5, castratio=0.114, levelratio=1 },
    [4] = { base=174.5, castratio=0.114, levelratio=1 },
    [5] = { base=253.5, castratio=0.114, levelratio=1 },
    [6] = { base=326.5, castratio=0.114, levelratio=1 },
  },
  [SC_SPELL_MANABURN] = {
    [1] = { base=98.75, castratio=0.429, levelratio=1 },
    [2] = { base=159.75, castratio=0.429, levelratio=1 },
    [3] = { base=227.75, castratio=0.429, levelratio=1 },
    [4] = { base=296.75, castratio=0.429, levelratio=1 },
    [5] = { base=379.75, castratio=0.429, levelratio=1 },
  },
  [SC_SPELL_MINDBLAST] = {
    [1] = { base=44, castratio=0.429, levelratio=0.625 },
    [2] = { base=79, castratio=0.429, levelratio=0.85 },
    [3] = { base=121, castratio=0.429, levelratio=1 },
    [4] = { base=179, castratio=0.429, levelratio=1 },
    [5] = { base=232, castratio=0.429, levelratio=1 },
    [6] = { base=297, castratio=0.429, levelratio=1 },
    [7] = { base=366, castratio=0.429, levelratio=1 },
    [8] = { base=449, castratio=0.429, levelratio=1 },
    [9] = { base=522, castratio=0.429, levelratio=1 },
  },
  [SC_SPELL_PAIN] = {
    [1] = { base=30, castratio=1, levelratio=0.4, tick=3, totle=6 },
    [2] = { base=66, castratio=1, levelratio=0.625, tick=3, totle=6 },
    [3] = { base=132, castratio=1, levelratio=0.925, tick=3, totle=6 },
    [4] = { base=234, castratio=1, levelratio=1, tick=3, totle=6 },
    [5] = { base=366, castratio=1, levelratio=1, tick=3, totle=6 },
    [6] = { base=510, castratio=1, levelratio=1, tick=3, totle=6 },
    [7] = { base=672, castratio=1, levelratio=1, tick=3, totle=6 },
    [8] = { base=852, castratio=1, levelratio=1, tick=3, totle=6 },
  },
  [SC_SPELL_MINDFLAY] = {
    [1] = { base=75, castratio=0.6, levelratio=1, tick=1, totle=3 },
    [2] = { base=126, castratio=0.6, levelratio=1, tick=1, totle=3 },
    [3] = { base=186, castratio=0.6, levelratio=1, tick=1, totle=3 },
    [4] = { base=261, castratio=0.6, levelratio=1, tick=1, totle=3 },
    [5] = { base=330, castratio=0.6, levelratio=1, tick=1, totle=3 },
    [6] = { base=426, castratio=0.6, levelratio=1, tick=1, totle=3 },
  },
  [SC_SPELL_PWS] = {
    [1] = { base=48, castratio=0.1, levelratio=0.475 },
    [2] = { base=94, castratio=0.1, levelratio=0.7 },
    [3] = { base=166, castratio=0.1, levelratio=0.925 },
    [4] = { base=244, castratio=0.1, levelratio=1 },
    [5] = { base=312, castratio=0.1, levelratio=1 },
    [6] = { base=394, castratio=0.1, levelratio=1 },
    [7] = { base=499, castratio=0.1, levelratio=1 },
    [8] = { base=622, castratio=0.1, levelratio=1 },
    [9] = { base=782, castratio=0.1, levelratio=1 },
    [10] = { base=942, castratio=0.1, levelratio=1 },
  },

-- Shaman
  -- Casted
  [SC_SPELL_HEALING_WAVE] = {
    [1] = { base=41, castratio=0.429, levelratio=0.288 },
    [2] = { base=76, castratio=0.571, levelratio=0.475 },
    [3] = { base=149, castratio=0.714, levelratio=0.70 },
    [4] = { base=303, castratio=0.857, levelratio=0.925 },
    [5] = { base=421, castratio=0.857, levelratio=1.0 },
    [6] = { base=595, castratio=0.857, levelratio=1.0 },
    [7] = { base=816, castratio=0.857, levelratio=1.0 },
    [8] = { base=1115, castratio=0.857, levelratio=1.0 }, -- To update
    [9] = { base=1486, castratio=0.857, levelratio=1.0 }, -- To update
    [10] = { base=1735, castratio=0.857, levelratio=1.0 },
  },
  [SC_SPELL_LESSER_HEALING_WAVE] = {
    [1] = { base=182, castratio=0.429, levelratio=1.0 },
    [2] = { base=274, castratio=0.429, levelratio=1.0 },
    [3] = { base=371, castratio=0.429, levelratio=1.0 },
    [4] = { base=501, castratio=0.429, levelratio=1.0 },
    [5] = { base=686, castratio=0.429, levelratio=1.0 }, -- To update
    [6] = { base=880, castratio=0.429, levelratio=1.0 }, -- To update
  },
  [SC_SEPLL_CHAIN_LIGHTNING] = {
    [4] = { base=522.5, castratio=0.714, levelratio=1.0 },
  },
  [SC_SPELL_LIGHTNING_BOLT] = {
    [10] = { base=452, castratio=0.857, levelratio=1.0 },
  },

  -- Instant
  [SC_SPELL_EARTH_SHOCK] = {
    [7] = { base=506, castratio=0.429, levelratio=1.0 },
  },

  [SC_SPELL_FLAME_SHOCK] = {
    [6] = { base=292, castratio=1.0*0.429/2, levelratio=1.0 },
  },
  [SC_SPELL_FLAMESHOCK_DOT] = { -- Only 50% of the bonus because one spell, 2 effects
    [6] = { base=320, castratio=1.0*0.80/2, levelratio=1.0, tick=3 , totle = 4},
  },
  [SC_SPELL_FROST_SHOCK] = {
    [4] = { base=456, castratio = 0.429, levelratio=1.0},
  },
  -- Instant
  -- Group
  [SC_SPELL_CHAIN_HEAL] = {
    [1] = { base=356, castratio=0.714, levelratio=1.0 },
    [2] = { base=435, castratio=0.714, levelratio=1.0 }, -- To update
    [3] = { base=590, castratio=0.714, levelratio=1.0 }, -- To update
  },
  -- Channel

-- Paladin
  -- Casted
  [SC_SPELL_HOLY_LIGHT] = {
    [1] = { base=46, castratio=0.714, levelratio=0.288 },
    [2] = { base=88, castratio=0.714, levelratio=0.475 },
    [3] = { base=181, castratio=0.714, levelratio=0.775 },
    [4] = { base=345, castratio=0.714, levelratio=1.0 },
    [5] = { base=537, castratio=0.714, levelratio=1.0 },
    [6] = { base=758, castratio=0.714, levelratio=1.0 },
    [7] = { base=1022, castratio=0.714, levelratio=1.0 },
    [8] = { base=1343, castratio=0.714, levelratio=1.0 },
    [9] = { base=1680, castratio=0.714, levelratio=1.0 },
  },
  [SC_SPELL_FLASH_OF_LIGHT] = {
    [1] = { base=67.5, castratio=0.429, levelratio=1.0 },
    [2] = { base=103.5, castratio=0.429, levelratio=1.0 },
    [3] = { base=154.5, castratio=0.429, levelratio=1.0 },
    [4] = { base=209.5, castratio=0.429, levelratio=1.0 },
    [5] = { base=283.5, castratio=0.429, levelratio=1.0 },
    [6] = { base=363.5, castratio=0.429, levelratio=1.0 },
  },
  -- Instant
  [SC_SPELL_HOLY_SHOCK_DMG] = {
    [1] = { base=212.5, castratio=0.429, levelratio=1.0 },
    [2] = { base=290.5, castratio=0.429, levelratio=1.0 },
    [3] = { base=380.5, castratio=0.429, levelratio=1.0 },
  },
  [SC_SPELL_HOLY_SHOCK_HEALS] = {
    [1] = { base=212.5, castratio=0.429, levelratio=1.0 },
    [2] = { base=290.5, castratio=0.429, levelratio=1.0 },
    [3] = { base=380.5, castratio=0.429, levelratio=1.0 },
  },
  -- Group
  -- Channel
  [SC_SPELL_CONSECRATION] = {
    [5] = { base=384, castratio=0.333, levelratio=1.0, tick=1, totle=8 },
  },
  [SC_SPELL_EXORCISM] = {
    [6] = { base=534, castratio=0.429, levelratio=1.0 },
  },
  [SC_SPELL_HAMMER_OF_WRATH] = {
    [3] = { base=530, castratio=0.429, levelratio=1.0 }
  },
  [SC_SPELL_HOLY_WRATH] = {
    [2] = { base=533.5, castratio=0.189, levelratio=1.0},
  },
-- Hunter
  [SC_SPELL_SRCANE_SHOT] = {
    [8] = { base=183, castratio=0.429, levelratio=1.0},
  },
  [SC_SPELL_EXPLOSIVE_TRAP] = {
    [3] = { base=236, castratio = 1.0*0.429/2, levelratio=1.0},
  },
  [SC_SPELL_EXPLOSIVE_TRAP_DOT] = {
    [3] = { base=330, castratio=1.0*0.80/2, levelratio=1.0, tick=2 , totle = 10}
  },
  [SC_SPELL_IMMOLATION_TRAP] = {
    [5] = { base=690, castratio = 1.0, levelratio=1.0, tick=3, totle=5},
  },
  [SC_SPELL_SERPENT_STING] = {
    [9] = { base=555, castratio = 1.0, levelratio=1.0, tick=3, totle=5},
  },
--  [SC_SPELL_VOLLEY] = {
--    [3] = { base=480, castratio = 0.333, levelratio=1.0}
--  },
-- Mage
  [SC_SPELL_ARCANEEXPLOSION] = {
    [6] = { base=259, castratio=0.143, levelratio=1.0 },
  },
  [SC_SPELL_ARCANEMISSILES] = {
    [8] = { base=1150, castratio=1.0, levelratio=1.0, tick=1, totle=5 },
  },
  [SC_SPELL_BLASTWAVE] = {
    [5] = { base=503, castratio=0.143, levelratio=1.0 },
  },
  [SC_SPELL_BLIZZARD] = {
    [6] = { base=1192, castratio=0.333, levelratio=1.0, tick=1, totle=8 },
  },
  [SC_SPELL_CONECODE] = {
    [5] = { base=353, castratio=0.143, levelratio=1.0 },
  },
  [SC_SPELL_FIREBALL] = {
    [12] = {base=678.5, castratio=1.0, levelratio=1.0, periodicBase=76, periodicTicks=4, periodicInterval=2 },
  },
  [SC_SPELL_FIREBLAST] = {
    [7] = {base=470.5, castratio=0.429, levelratio=1.0 },
  },
  [SC_SPELL_FROSTBOLT] = {
    [11] = {base=535, castratio=0.814, levelratio=1.0 },
  },
  [SC_SPELL_PYROBLAST] = {
    [8] = {base=803.5, castratio=1.70, levelratio=1.0, periodicBase=268, periodicTicks=4, periodicInterval=3 },
  },
  [SC_SPELL_SCORCH] = {
    [7] = {base=258, castratio=0.429, levelratio=1.0 },
  },
-- Warlock
  [SC_SPELL_CONFLAGRATE] = {
    [4] = {base=502, castratio=0.429, levelratio=1.0 },
  },
  [SC_SPELL_CORRUPTION] = {
    [7] = {base=822, castratio=1.0, levelratio=1.0, tick=3, totle=6 },
  },
  [SC_SPELL_CURSE_OF_AGONY] = {
    [6] = {base=1044, castratio=1.0, levelratio=1.0 },
  },
  [SC_SPELL_DRAIN_LIFE] = {
    [6] = {base=355, castratio=0.50, levelratio=1.0, tick=1, totle=5 },
  },
  [SC_SPELL_DRAIN_SOUL] = {
    [4] = {base=455, castratio=0.50, levelratio=1.0, tick=3, totle=5 },
  },
  [SC_SPELL_DEATH_COIL] = {
    [3] = {base=470, castratio=0.215, levelratio=1.0 },
  },
  [SC_SPELL_HELLFIRE] = {
    [3] = {base=3120, castratio=0.333, levelratio=1.0, tick=1, totle=15 },
  },
  [SC_SPELL_IMMOLATE] = {
    [8] = {base=279, castratio=1.0*0.429/2, levelratio=1.0 },
  },
  [SC_SPELL_IMMOLATE_DOT] = {
    [8] = {base=510, castratio=0.5, levelratio=1.0, tick= 3, totle=5 },
  },
  [SC_SPELL_RAIN_OF_FIRE] = {
    [4] = {base=904, castratio=0.333, levelratio=1.0, tick = 2, totle = 4, tick=2, totle=4 },
  },
  [SC_SPELL_SEARING_PAIN] = {
    [6] = {base=314, castratio=0.429, levelratio=1.0 },
  },
  [SC_SPELL_SIPHON_LIFE] = {
    [4] = {base=450, castratio=0.50, levelratio=1.0, tick = 3, totle = 10 },
  },
  [SC_SPELL_SHADOW_BOLT] = {
    [9] = {base=481, castratio=0.857, levelratio=1.0 },
    [10] = {base=510, castratio=0.857, levelratio=1.0 },
  },
  [SC_SPELL_SHADOWBURN] = {
    [6] = {base=488, castratio=0.429, levelratio=1.0 },
  },
  [SC_SPELL_SOUL_FIRE] = {
    [2] = {base=633, castratio=1.0, levelratio=1.0 },
  },
};

if IsPlayingOnTurtleWoW() then
	-- As of Turtle WoW 1.17.3 they've removed the damage element of Holy Shock and have instead buffed the healing aspect as well as given a 4th rank.
	SC_SpellCollections[SC_SPELL_HOLY_SHOCK_DMG] = nil
	SC_SpellCollections[SC_SPELL_HOLY_SHOCK_HEALS] = {
		spellbookName = STATCOMPARE_HOLY_SHOCK,
		name = STATCOMPARE_HOLY_SHOCK .. GREEN_FONT_COLOR_CODE .. STATCOMPARE_TWOW_MOD .. FONT_COLOR_CODE_CLOSE,
		effect = { "HEAL" },
		type = "h",
		l_rank = 4,
		h_rank = 4,
	}

	SC_SpellRanks[SC_SPELL_HOLY_SHOCK_DMG] = nil
	SC_SpellRanks[SC_SPELL_HOLY_SHOCK_HEALS] = {
		[1] = { base=315, castratio=0.429, levelratio=1.0 },
		[2] = { base=365, castratio=0.429, levelratio=1.0 },
		[3] = { base=500, castratio=0.429, levelratio=1.0 },
		[4] = { base=650, castratio=0.429, levelratio=1.0 },
	}
	
	-- Turtle WoW has a custom spell named Holy Strike. Does damage and heals all nearby party members.
	--[[
		Rank 1 (Level 4): 20-22 Holy Damage, 10 Health and 5 Mana restored, 5 Mana Cost
		Rank 2 (Level 12): 41-45 Holy Damage, 24 Health and 12 Mana restored, 12 Mana Cost
		Rank 3 (Level 22 -> 20): 64-67 Holy Damage, 50 Health and 25 Mana restored, 25 Mana Cost
		Rank 4 (Level 34 -> 28): 94-101 Holy Damage, 76 Health and 38 Mana restored, 38 Mana Cost
		Rank 5 (Level 42 -> 36): 152-171 Holy Damage, 102 Health and 51 Mana restored, 51 Mana Cost
		Rank 6 (Level 48 -> 44): 193-214 Holy Damage, 128 Health and 64 Mana restored, 64 Mana Cost
		Rank 7 (Level 54 -> 52): 242-267 Holy Damage, 150 Health and 75 Mana restored, 75 Mana Cost
		Rank 8 (Level 58 -> 60): 293-325 Holy Damage, 180 Health and 90 Mana and Health restored, 90 Mana Cost
	--]]
	SC_SpellCollections[SC_SPELL_HOLY_STRIKE_DMG] = {
		spellbookName = STATCOMPARE_HOLY_STRIKE,
		name = STATCOMPARE_HOLY_STRIKE .. GREEN_FONT_COLOR_CODE .. STATCOMPARE_TWOW_MOD .. FONT_COLOR_CODE_CLOSE,
		effect = { "DMG", "HOLYDMG" },
		type = "a",
		l_rank = 8,
		h_rank = 8,
	}
	SC_SpellRanks[SC_SPELL_HOLY_STRIKE_DMG] = {
		[1] = { base=21, castratio=0.429, levelratio=1.0 },
		[2] = { base=43, castratio=0.429, levelratio=1.0 },
		[3] = { base=65, castratio=0.429, levelratio=1.0 },
		[4] = { base=96, castratio=0.429, levelratio=1.0 },
		[5] = { base=161, castratio=0.429, levelratio=1.0 },
		[6] = { base=200, castratio=0.429, levelratio=1.0 },
		[7] = { base=255, castratio=0.429, levelratio=1.0 },
		[8] = { base=305, castratio=0.429, levelratio=1.0 },
	}
	
	SC_SpellCollections[SC_SPELL_HOLY_STRIKE_HEALS] = {
		spellbookName = STATCOMPARE_HOLY_STRIKE,
		name = STATCOMPARE_HOLY_STRIKE .. GREEN_FONT_COLOR_CODE .. STATCOMPARE_TWOW_MOD .. FONT_COLOR_CODE_CLOSE,
		effect = { "HEAL" },
		type = "h",
		l_rank = 8,
		h_rank = 8,
	}
	SC_SpellRanks[SC_SPELL_HOLY_STRIKE_HEALS] = {
		[1] = { base=10, castratio=0.429, levelratio=1.0 },
		[2] = { base=24, castratio=0.429, levelratio=1.0 },
		[3] = { base=50, castratio=0.429, levelratio=1.0 },
		[4] = { base=76, castratio=0.429, levelratio=1.0 },
		[5] = { base=102, castratio=0.429, levelratio=1.0 },
		[6] = { base=128, castratio=0.429, levelratio=1.0 },
		[7] = { base=150, castratio=0.429, levelratio=1.0 },
		[8] = { base=180, castratio=0.429, levelratio=1.0 },
	}
end

SC_SpellTalents = {
-- Druid
  [SC_SPELL_HEALING_TOUCH] = { ratios={SC_TALENT_GIF_OF_NATURE} };
  [SC_SPELL_REGROWTH] = { ratios={SC_TALENT_GIF_OF_NATURE} };
  [SC_SPELL_REJUVENATION] = { ratios={SC_TALENT_GIF_OF_NATURE} };
  [SC_SPELL_REGROWTH_HOT] = { ratios={SC_TALENT_GIF_OF_NATURE} };
  [SC_SPELL_TRANQUILITY] = { ratios={SC_TALENT_GIF_OF_NATURE} };
  [SC_SPELL_MOONFIRE] = { ratios={SC_TALENT_IMPROVED_MOONFIRE, SC_TALENT_MOONFURY, SC_TALENT_VENGEANCE} };
  [SC_SPELL_MOONFIRE_HOT] = { ratios={SC_TALENT_IMPROVED_MOONFIRE, SC_TALENT_MOONFURY} };
  [SC_SPELL_STARFIRE] = { ratios={SC_TALENT_MOONFURY, SC_TALENT_VENGEANCE} };
  [SC_SPELL_WRATH] = { ratios={SC_TALENT_MOONFURY, SC_TALENT_VENGEANCE} };
-- Priest
  [SC_SPELL_LESSER_HEAL] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_HEAL] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_FLASH_HEAL] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_GREATER_HEAL] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_RENEW] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_IMPROVED_RENEW,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_PRAYER_OF_HEALING] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_HOLY_NOVA] = { ratios={SC_TALENT_SPIRITUAL_HEALING,SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_SMITE] = { ratios={SC_TALENT_FORCE_OF_WILL, SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_HOLYFIRE] = { ratios={SC_TALENT_FORCE_OF_WILL, SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_HOLYNOVA] = { ratios={SC_TALENT_FORCE_OF_WILL, SC_TALENT_SPIRITUAL_GUIDANCE} };
  [SC_SPELL_MINDBLAST] = { ratios={SC_TALENT_FORCE_OF_WILL, SC_TALENT_SPIRITUAL_GUIDANCE, SC_TALENT_DARKNESS} };
  [SC_SPELL_PAIN] = { ratios={SC_TALENT_FORCE_OF_WILL, SC_TALENT_SPIRITUAL_GUIDANCE, SC_TALENT_DARKNESS} };
  [SC_SPELL_MINDFLAY] = { ratios={SC_TALENT_FORCE_OF_WILL, SC_TALENT_SPIRITUAL_GUIDANCE, SC_TALENT_DARKNESS} };
-- Shaman
  [SC_SEPLL_CHAIN_LIGHTNING] = { ratios={SC_TALENT_CONCUSSION, SC_TALENT_ELEMENTAL_FURY, SC_TALENT_ELEMENTAL_FURY_CRIT} };
  [SC_SPELL_LIGHTNING_BOLT] = { ratios={SC_TALENT_CONCUSSION, SC_TALENT_ELEMENTAL_FURY, SC_TALENT_ELEMENTAL_FURY_CRIT} };
  [SC_SPELL_EARTH_SHOCK] = { ratios={SC_TALENT_CONCUSSION, SC_TALENT_ELEMENTAL_FURY, SC_TALENT_ELEMENTAL_FURY_CRIT} };
  [SC_SPELL_FLAME_SHOCK] = { ratios={SC_TALENT_CONCUSSION, SC_TALENT_ELEMENTAL_FURY, SC_TALENT_CALL_OF_FLAME, SC_TALENT_ELEMENTAL_FURY_CRIT} };
  [SC_SPELL_FROST_SHOCK] = { ratios={SC_TALENT_CONCUSSION, SC_TALENT_ELEMENTAL_FURY, SC_TALENT_ELEMENTAL_FURY_CRIT} };
-- Paladin
  [SC_SPELL_HOLY_LIGHT] = { ratios={SC_TALENT_HEALING_LIGHT}};
  [SC_SPELL_FLASH_OF_LIGHT] = { ratios={SC_TALENT_HEALING_LIGHT} };
-- Warlock
  [SC_SPELL_DRAIN_LIFE] = {ratios={SC_TALENT_IMPROVED_DRAINS,SC_TALENT_SHADOW_MASTERY}};
  [SC_SPELL_CURSE_OF_AGONY] = {ratios={SC_TALENT_IMPROVED_CURSE_OF_AGONY,SC_TALENT_SHADOW_MASTERY}};
  [SC_SPELL_CORRUPTION] = { ratios={SC_TALENT_SHADOW_MASTERY} };
  [SC_SPELL_DRAIN_SOUL] = { ratios={SC_TALENT_IMPROVED_DRAINS, SC_TALENT_SHADOW_MASTERY} };
  [SC_SPELL_DEATH_COIL] = { ratios={SC_TALENT_SHADOW_MASTERY} };
  [SC_SPELL_SIPHON_LIFE] = {ratios={SC_TALENT_SHADOW_MASTERY}};
  [SC_SPELL_SHADOW_BOLT] = {ratios={SC_TALENT_SHADOW_MASTERY, SC_TALENT_RUIN}};
  [SC_SPELL_SHADOWBURN] =  {ratios={SC_TALENT_SHADOW_MASTERY, SC_TALENT_RUIN}};
  [SC_SPELL_IMMOLATE] = {ratios={SC_TALENT_IMPROVED_IMMOLATE,SC_TALENT_EMBERSTOM, SC_TALENT_RUIN}};
  [SC_SPELL_CONFLAGRATE] = {ratios={SC_TALENT_EMBERSTOM, SC_TALENT_RUIN}};
  [SC_SPELL_SEARING_PAIN] = {ratios={SC_TALENT_EMBERSTOM, SC_TALENT_RUIN}};
  [SC_SPELL_SOUL_FIRE] =  {ratios={SC_TALENT_EMBERSTOM, SC_TALENT_RUIN}};
  [SC_SPELL_RAIN_OF_FIRE] = {ratios={SC_TALENT_EMBERSTOM}};
  [SC_SPELL_HELLFIRE] =  {ratios={SC_TALENT_EMBERSTOM}};

  [SC_SPELL_INSECTSWARM] = { ratios={SC_TALENT_MOONFURY} };
  [SC_SPELL_FLAMESHOCK_DOT] = { ratios={SC_TALENT_CONCUSSION, SC_TALENT_ELEMENTAL_FURY, SC_TALENT_CALL_OF_FLAME} };
  [SC_SPELL_HOLY_SHOCK_HEALS] = { ratios={SC_TALENT_HEALING_LIGHT} };
  [SC_SPELL_IMMOLATE_DOT] = { ratios={SC_TALENT_IMPROVED_IMMOLATE, SC_TALENT_EMBERSTOM} };
  [SC_SPELL_BLASTWAVE] = { ratios={SC_TALENT_FIRE_POWER} };
  [SC_SPELL_FIREBALL] = { ratios={SC_TALENT_FIRE_POWER} };
  [SC_SPELL_FIREBLAST] = { ratios={SC_TALENT_FIRE_POWER} };
  [SC_SPELL_PYROBLAST] = { ratios={SC_TALENT_FIRE_POWER} };
  [SC_SPELL_SCORCH] = { ratios={SC_TALENT_FIRE_POWER} };
  [SC_SPELL_FROSTBOLT] = { ratios={SC_TALENT_PIERCING_ICE, SC_TALENT_ICE_SHARDS} };
  [SC_SPELL_CONECODE] = { ratios={SC_TALENT_PIERCING_ICE, SC_TALENT_ICE_SHARDS} };
  [SC_SPELL_BLIZZARD] = { ratios={SC_TALENT_PIERCING_ICE} };
  [SC_SPELL_ARCANEEXPLOSION] = { ratios={SC_TALENT_ARCANE_POTENCY} };
};

if IsPlayingOnTurtleWoW() then
	-- Corresponding to the Turtle WoW change to boost Holy Shock heals, they also added it to the Healing Light talent.
	SC_SpellTalents[SC_SPELL_HOLY_SHOCK_HEALS] = { ratios={SC_TALENT_HEALING_LIGHT} };
end

SC_BLESSING_OF_LIGHT_TEXTURE = "spell_holy_prayerofhealing02";
SC_GREATER_BLESSING_OF_LIGHT_TEXTURE = "spell_holy_greaterblessingoflight";
SC_POWER_INFUSION_TEXTURE = "spell_holy_powerinfusion";
SC_DIVINE_FAVOR_TEXTURE = "spell_holy_heal";
SC_HEALING_OF_THE_AGES_TEXTURE = "spell_nature_healingwavegreater";
SC_UNSTABLE_POWER_TEXTURE = "spell_lightning_lightningbolt01";


local SC_UNTAMED_TRAPPER_ICON = "interface\\icons\\spell_nature_slow";

-- These effects are weapon damage-class spells in the Tortoise templates.
local weaponCriticalEffects = {
	[SC_SPELL_HOLY_STRIKE_DMG] = true,
	[SC_SPELL_SRCANE_SHOT] = true,
};

local function _SC_GetEstimated(bself, SpellName, SpellRank, talentRanks, priestRanks, healingTalentBonus, trapAttackPower, fullstats, sharedHealing, inputs)
	local estimated = 0;
	local spiritadd = 0;
	local critedval = 0;
	local tickval = nil;
	local tick = nil;
	local ticktotal = nil;
	local totaltickval = nil;
	local nocrit = 0;
	local critBonusMultiplier = 1;
	local finalMultiplier = 1;

	if(SpellName and SpellRank and SC_SpellRanks[SpellName] and SC_SpellRanks[SpellName][SpellRank]) then
		local infos = SC_SpellRanks[SpellName][SpellRank];
		local spell = SC_SpellCollections[SpellName];
		local extraHealing = spell and spell.type == "h" and healingTalentBonus or 0;
		estimated = infos.base;

		-- Check Talent values
		local tinfos = SC_SpellTalents[SpellName];
		if(tinfos) then
			if(tinfos.ratios) then -- Ratio
				for _,tid in pairs(tinfos.ratios) do
					local talent = SC_Talents[tid];
					local rank = StatCompare_GetTalentRank(talentRanks, talent.texture, talent.englishName);
					if rank > 0 then
						local ratio = talent.rankratio and talent.rankratio[rank];
						if ratio and (tid == SC_TALENT_SPIRITUAL_HEALING or tid == SC_TALENT_FORCE_OF_WILL) then
							finalMultiplier = finalMultiplier * ratio;
						elseif ratio and talent.type ~= "c" then
							estimated = estimated * ratio;
						elseif ratio and talent.type == "c" then
							critBonusMultiplier = critBonusMultiplier + ratio - 1;
						elseif talent.spiritratio and talent.spiritratio[rank] then
							spiritadd = StatCompare_GetSpiritualGuidanceBonus(rank);
						end
					end
				end
			end
		end

		if infos.periodicBase then
			totaltickval = infos.periodicBase * (estimated / infos.base);
			tick = infos.periodicInterval or 2;
			ticktotal = infos.periodicTicks or 5;
			tickval = totaltickval / ticktotal;
		end

		-- Add +heal values
		local itembonus = extraHealing;
		if spell and spell.effect then
			itembonus = itembonus + StatCompare_SpellStats_GetTotalValue(spell.effect, fullstats, sharedHealing);
		end
		if priestRanks then
			if sharedHealing == nil or spell.type ~= "h" then itembonus = itembonus + spiritadd; end
			spiritadd = 0;
		end
		if inputs then
			inputs.base = infos.base;
			inputs.power = itembonus;
			inputs.coefficient = infos.castratio * infos.levelratio;
			inputs.multiplier = finalMultiplier;
			inputs.source = sharedHealing ~= nil and spell.type == "h" and "BCS" or "StatCompare";
		end
		-- Untamed Trapper: Tortoise SpellDamageBonusDone, script 5068.
		if itembonus > 0 then
			estimated = estimated + itembonus * infos.castratio * infos.levelratio;
		end
		if trapAttackPower and SpellName == SC_SPELL_EXPLOSIVE_TRAP then
			estimated = estimated + math.floor(trapAttackPower / 6.5);
		elseif trapAttackPower and SpellName == SC_SPELL_IMMOLATION_TRAP then
			estimated = estimated + math.floor(trapAttackPower / 10) * infos.totle;
		end


		-- Check for WillCrit
		local index = 0;
		local texture;
		while(bself == true and GetPlayerBuffTexture(index)) do
			texture = GetPlayerBuffTexture(index);
			applications = GetPlayerBuffApplications(index);
			if(texture and string.find(string.lower(texture), string.lower(SC_UNSTABLE_POWER_TEXTURE))) then
				estimated = estimated + (70 * applications * infos.castratio * infos.levelratio);
			elseif(texture and string.find(string.lower(texture), string.lower(SC_HEALING_OF_THE_AGES_TEXTURE))) then
				estimated = estimated + (350 * infos.castratio * infos.levelratio);
			end
			index = index + 1;
		end

		if(infos.tick) then
			tickval = estimated / infos.totle;
			tick = infos.tick;
			ticktotal = infos.totle;
			if SpellName == SC_SPELL_RENEW and priestRanks and StatCompare_GetTalentRank(priestRanks, SC_EMPOWERED_RECOVERY_ICON, "Empowered Recovery") > 0 then
				ticktotal = ticktotal + 1;
				estimated = estimated + tickval;
			end
			nocrit = 1;
		elseif(SC_SpellCollections[SpellName] and SC_SpellCollections[SpellName].d_h_ot) then
			if(SC_SpellRanks[SC_SpellCollections[SpellName].d_h_ot][SpellRank]) then
				local d_hot_spell = SC_SpellCollections[SpellName].d_h_ot;
				local hotestimated = SC_SpellRanks[d_hot_spell][SpellRank].base;
				-- Check Talent values
				local tmpinfos = SC_SpellTalents[d_hot_spell];
				if(tmpinfos) then
					if(tmpinfos.ratios) then -- Ratio
						for _,tmpid in pairs(tmpinfos.ratios) do
							local talent = SC_Talents[tmpid];
							local rank = StatCompare_GetTalentRank(talentRanks, talent.texture, talent.englishName);
							local ratio = rank > 0 and talent.rankratio and talent.rankratio[rank];
							if ratio and talent.type ~= "c" then
								hotestimated = hotestimated * ratio;
							end
						end
					end
				end

				-- Add +heal values
				local titembonus = extraHealing;

				if spell and spell.effect then
					titembonus = titembonus + StatCompare_SpellStats_GetTotalValue(spell.effect, fullstats, sharedHealing);
				end
				if priestRanks and sharedHealing == nil then
					local guidance = SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE];
					titembonus = titembonus + StatCompare_GetSpiritualGuidanceBonus(
						StatCompare_GetTalentRank(priestRanks, guidance.texture, guidance.englishName));
				end
				local periodic = SC_SpellRanks[d_hot_spell][SpellRank];
				totaltickval = hotestimated + titembonus * periodic.castratio * periodic.levelratio;
				if trapAttackPower and SpellName == SC_SPELL_EXPLOSIVE_TRAP then
					totaltickval = totaltickval + math.floor(trapAttackPower / 30) * periodic.totle;
				end
				tickval = totaltickval / SC_SpellRanks[d_hot_spell][SpellRank].totle;
				tick = SC_SpellRanks[d_hot_spell][SpellRank].tick;
				ticktotal = SC_SpellRanks[d_hot_spell][SpellRank].totle;
			end
		end
	end
	estimated = estimated * finalMultiplier;
	if totaltickval then totaltickval = totaltickval * finalMultiplier; end
	if tickval then tickval = tickval * finalMultiplier; end
	local hit = math.floor(estimated);
	local critBonus = weaponCriticalEffects[SpellName] and hit or math.floor(hit / 2);
	critedval = hit + math.floor(critBonus * critBonusMultiplier);
	if(totaltickval) then
		estimated = estimated + totaltickval;
		critedval = critedval + totaltickval;
	end
	if nocrit == 1 or SpellName == SC_SPELL_EXPLOSIVE_TRAP then
		critedval = 0;
	end
	if(tickval) then
		return math.ceil(estimated + spiritadd), math.ceil(critedval), math.ceil(tickval), tick, ticktotal;
	else
		return math.ceil(estimated + spiritadd), math.ceil(critedval);
	end
end

local function StatCompare_NormalizeSpellName(name)
	local trimmed = string.gsub(name, "　", "");
	return string.lower((string.gsub(trimmed, "%s+$", "")));
end

local function StatCompare_GetSpellbookRanks()
	local ranks = {};
	for tab = 1, GetNumSpellTabs() do
		local _, _, offset, count = GetSpellTabInfo(tab);
		for index = offset + 1, offset + count do
			local name, subtext = GetSpellName(index, BOOKTYPE_SPELL);
			if name then
				local _, _, number = string.find(subtext or "", "(%d+)");
				local rank = tonumber(number) or 1;
				local key = StatCompare_NormalizeSpellName(name);
				ranks[key] = ranks[key] or {};
				ranks[key][rank] = true;
			end
		end
	end
	return ranks;
end

local function StatCompare_GetSupportedSpellRank(spellbookRanks, spellName, spellId)
	local learned = spellName and spellbookRanks[StatCompare_NormalizeSpellName(spellName)];
	local estimates = SC_SpellRanks[spellId];
	local highest;
	if learned and estimates then
		for rank in pairs(learned) do
			if estimates[rank] and (not highest or rank > highest) then
				highest = rank;
			end
		end
	end
	return highest;
end

-- Base estimates mirror the class formulas in CharStats. Talent bonuses below are
-- percentage points applied to the chance, never to the critical result amount.
local improvedMoonfire = { texture = "interface\\icons\\spell_nature_starfall", englishName = "Improved Moonfire", bonuses = { 5, 10 } };
local improvedRegrowth = { texture = "interface\\icons\\spell_nature_resistnature", englishName = "Improved Regrowth", bonuses = { 10, 20, 30, 40, 50 } };
local holyPower = { texture = "interface\\icons\\spell_holy_power", englishName = "Holy Power", bonuses = { 2, 4, 6 } };
local divineFavor = { texture = "interface\\icons\\spell_holy_heal", englishName = "Divine Favor", bonuses = { 10, 20, 30, 40, 50 } };
local callOfThunder = { texture = "interface\\icons\\spell_nature_callstorm", englishName = "Call of Thunder", bonuses = { 1, 2, 3, 4, 6 } };
local tidalMastery = { texture = "interface\\icons\\spell_nature_tranquility", englishName = "Tidal Mastery", bonuses = { 1, 2, 3, 4, 5 } };
local arcaneImpact = { texture = "interface\\icons\\spell_nature_wispsplode", englishName = "Arcane Impact", bonuses = { 2, 4, 6 } };
local criticalMass = { texture = "interface\\icons\\spell_nature_wispheal", englishName = "Critical Mass", bonuses = { 2, 4, 6 } };
local devastation = { texture = "interface\\icons\\spell_fire_flameshock", englishName = "Devastation", bonuses = { 1, 2, 3, 4, 5 } };
local improvedSearingPain = { texture = "interface\\icons\\spell_fire_soulburn", englishName = "Improved Searing Pain", bonuses = { 2, 4, 6, 8, 10 } };

local elementsGrace = { englishName = "Element's Grace", bonuses = { 2, 4, 6, 8, 10 } };

local spellCritTalents = {
	[SC_SPELL_EARTH_SHOCK] = { elementsGrace },
	[SC_SPELL_FLAME_SHOCK] = { elementsGrace },
	[SC_SPELL_FROST_SHOCK] = { elementsGrace },
	[SC_SPELL_MOONFIRE] = { improvedMoonfire },
	[SC_SPELL_REGROWTH] = { improvedRegrowth },
	[SC_SPELL_HOLY_LIGHT] = { holyPower },
	[SC_SPELL_FLASH_OF_LIGHT] = { holyPower },
	[SC_SPELL_HOLY_SHOCK_DMG] = { divineFavor },
	[SC_SPELL_HOLY_SHOCK_HEALS] = { divineFavor },
	[SC_SEPLL_CHAIN_LIGHTNING] = { callOfThunder, tidalMastery },
	[SC_SPELL_LIGHTNING_BOLT] = { callOfThunder, tidalMastery },
	[SC_SPELL_HEALING_WAVE] = { tidalMastery },
	[SC_SPELL_LESSER_HEALING_WAVE] = { tidalMastery },
	[SC_SPELL_CHAIN_HEAL] = { tidalMastery },
	[SC_SPELL_ARCANEEXPLOSION] = { arcaneImpact },
	[SC_SPELL_ARCANEMISSILES] = { arcaneImpact },
	[SC_SPELL_BLASTWAVE] = { criticalMass },
	[SC_SPELL_FIREBALL] = { criticalMass },
	[SC_SPELL_FIREBLAST] = { criticalMass },
	[SC_SPELL_PYROBLAST] = { criticalMass },
	[SC_SPELL_SCORCH] = { criticalMass },
	[SC_SPELL_CONFLAGRATE] = { devastation },
	[SC_SPELL_IMMOLATE] = { devastation },
	[SC_SPELL_SEARING_PAIN] = { devastation, improvedSearingPain },
	[SC_SPELL_SHADOW_BOLT] = { devastation },
	[SC_SPELL_SHADOWBURN] = { devastation },
	[SC_SPELL_SOUL_FIRE] = { devastation },
};

-- Arcane Missiles rolls critical chance separately for each missile.
local function StatCompare_GetEstimatedCritChance(class, spellId, base, talentRanks, forceOfWill, divinity, fullstats)
	local chance = base;
	local collection = SC_SpellCollections[spellId];
	local holy = class == "PALADIN" or (class == "PRIEST" and
		(collection.type == "h" or spellId == SC_SPELL_SMITE or spellId == SC_SPELL_HOLYFIRE or spellId == SC_SPELL_HOLYNOVA));
	if holy then
		chance = chance + divinity + StatCompare_SpellStats_GetTotalValue("HOLYCRIT", fullstats);
	end
	if class == "PRIEST" and collection.type == "a" then
		chance = chance + forceOfWill;
	end
	local modifiers = spellCritTalents[spellId];
	if modifiers then
		for _, modifier in ipairs(modifiers) do
			local rank = StatCompare_GetTalentRank(talentRanks, modifier.texture, modifier.englishName);
			chance = chance + (modifier.bonuses[rank] or 0);
		end
	end
	return math.min(100, math.max(0, chance));
end

local lastPlayerSpellInputs = {};

function StatCompare_SpellStats_Scan(fullstats, unit, sharedTalentRanks, sharedSpellCrit, sharedHealing)
	local sunit;
	local found = false;
	local bself = false;

	StatCompare_SpellsVals = {};

	if(unit) then
		sunit = unit;
	else
		sunit = "target";
	end

	if ( not UnitIsPlayer(sunit)) then
		return;
	end
	if(sunit == "player") then
		bself = true;
		lastPlayerSpellInputs = {};
	else
		sharedHealing = nil;
	end

	local level = UnitLevel(sunit);
	
	if(level ~= 60) then
		return;
	end
	
	local _, race = UnitRace(sunit);
	local _, class = UnitClass(sunit);

	local talentRanks;
	local spellbookRanks;
	if bself then
		spellbookRanks = StatCompare_GetSpellbookRanks();
		talentRanks = sharedTalentRanks or StatCompare_ReadPlayerTalentRanks();
	end
	local priestRanks = class == "PRIEST" and talentRanks or nil;
	local healingTalentBonus = bself and not priestRanks and sharedHealing == nil and StatCompare_GetPlayerHealingTalentBonus(talentRanks) or 0;
	local trapAttackPower;
	if bself and class == "HUNTER" and StatCompare_GetTalentRank(talentRanks, SC_UNTAMED_TRAPPER_ICON, "Untamed Trapper") > 0 then
		local base, bonus, penalty = UnitAttackPower("player");
		trapAttackPower = math.max(0,base + bonus + penalty);
	end

	local SpellsOfClass = {
		["DRUID"] = {
			first_spell = SC_SPELL_FIRST_DRUID,
			last_spell = SC_SPELL_LAST_DRUID,
		},
		["PRIEST"] = {
			first_spell = SC_SPELL_FIRST_PRIEST,
			last_spell = SC_SPELL_LAST_PRIEST,
		},
		["PALADIN"] = {
			first_spell = SC_SPELL_FIRST_PALADIN,
			last_spell = SC_SPELL_LAST_PALADIN,
		},
		["SHAMAN"] = {
			first_spell = SC_SPELL_FIRST_SHAMAN,
			last_spell = SC_SPELL_LAST_SHAMAN,
		},
		["HUNTER"] = {
			first_spell = SC_SPELL_FIRST_HUNTER,
			last_spell = SC_SPELL_LAST_HUNTER,
		},
		["MAGE"] = {
			first_spell = SC_SPELL_FIRST_MAGE,
			last_spell = SC_SPELL_LAST_MAGE,
		},
		["WARLOCK"] = {
			first_spell = SC_SPELL_FIRST_WARLOCK,
			last_spell = SC_SPELL_LAST_WARLOCK,
		},
	};

	local baseCrit;
	if bself then
		baseCrit = sharedSpellCrit or StatCompare_GetPlayerSpellCrit(fullstats);
	end
	local forceOfWill = 0;
	local divinity = 0;
	if priestRanks and bself then
		forceOfWill = StatCompare_GetTalentRank(priestRanks, SC_Talents[SC_TALENT_FORCE_OF_WILL].texture, SC_Talents[SC_TALENT_FORCE_OF_WILL].englishName);
		divinity = StatCompare_GetTalentRank(priestRanks, SC_DIVINITY_ICON, "Divinity");

		local shieldRank = StatCompare_GetSupportedSpellRank(spellbookRanks, STATCOMPARE_PWS_NAME, SC_SPELL_PWS);
		local shield = SC_SpellRanks[SC_SPELL_PWS][shieldRank];
		if shield then
			local guidance = StatCompare_GetTalentRank(priestRanks, SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE].texture, SC_Talents[SC_TALENT_SPIRITUAL_GUIDANCE].englishName);
			local shieldPower = sharedHealing or (StatCompare_SpellStats_GetTotalValue("HEAL", fullstats) + StatCompare_GetSpiritualGuidanceBonus(guidance));
			local improvedShield = StatCompare_GetTalentRank(priestRanks, SC_IMPROVED_PWS_ICON, "Improved Power Word: Shield");
			-- Tortoise adds the healing contribution after the aura's base spellmods.
			local baseAbsorb = math.floor(shield.base * (1 + improvedShield * 0.05 + forceOfWill * 0.04));
			local healingAbsorb = math.floor(shieldPower * shield.castratio * shield.levelratio);
			StatCompare_SpellsVals[SC_SPELL_PWS] = { rank = shieldRank, absorption = baseAbsorb + healingAbsorb };
		end
	end

	if(SpellsOfClass[class]) then
		for i=SpellsOfClass[class].first_spell, SpellsOfClass[class].last_spell do
			if(SC_SpellCollections[i]) then
				local SpellRank = SC_SpellCollections[i].h_rank;
				if spellbookRanks then
					local name = SC_SpellCollections[i].spellbookName or SC_SpellCollections[i].name;
					SpellRank = StatCompare_GetSupportedSpellRank(spellbookRanks, name, i);
				end
				if SpellRank and SC_SpellRanks[i] and SC_SpellRanks[i][SpellRank] then
					local spell = SC_SpellCollections[i];
					local inputs = bself and spell.type == "h" and {} or nil;
					local value, crit_val,tick_val,tick,ticktotal = _SC_GetEstimated(bself, i, SpellRank, talentRanks, priestRanks,
						healingTalentBonus, trapAttackPower, fullstats, spell.type == "h" and sharedHealing or nil, inputs);
					if inputs then
						inputs.rank, inputs.estimated = SpellRank, value;
						local name = StatCompare_NormalizeSpellName(spell.spellbookName or spell.name);
						lastPlayerSpellInputs[name] = inputs;
					end
					StatCompare_SpellsVals[i] = {};
					StatCompare_SpellsVals[i].rank = SpellRank;
					StatCompare_SpellsVals[i].spellname = SC_SpellCollections[i].label or SC_SpellCollections[i].name;
					StatCompare_SpellsVals[i].avg = value;
					StatCompare_SpellsVals[i].avgcrit = crit_val;
					if baseCrit and not weaponCriticalEffects[i] and (crit_val > 0 or i == SC_SPELL_ARCANEMISSILES) and i ~= SC_SPELL_MANABURN then
						StatCompare_SpellsVals[i].critChance = StatCompare_GetEstimatedCritChance(class, i, baseCrit, talentRanks, forceOfWill, divinity, fullstats);
					end
					if(tick_val) then
						StatCompare_SpellsVals[i].tickval = tick_val;
						StatCompare_SpellsVals[i].tick = tick;
						StatCompare_SpellsVals[i].ticktotal = ticktotal;
					end
				end
			end
		end
	end
end

function StatCompare_GetSpellsTooltipText(fullstats, unit, sharedTalentRanks, sharedSpellCrit, sharedHealing)
	local retstr="";
	local healstr="";
	local attackstr="";

	StatCompare_SpellStats_Scan(fullstats, unit, sharedTalentRanks, sharedSpellCrit, sharedHealing);
	if(StatCompare_SpellsVals) then
		for i,e in pairs(StatCompare_SpellsVals) do
			local critChanceText = e.critChance and string.format(" (%s %.2f%%)", STATCOMPARE_SPELL_CRIT_CHANCE, e.critChance) or "";
			if e.absorption then
				healstr = healstr .. "\n" .. STATCOMPARE_TEXT_INDENT2 .. string.format(STATCOMPARE_PWS_ESTIMATE, e.rank, e.absorption);
			elseif(SC_SpellCollections[i].type == "h") then
				healstr = healstr.."\n" .. STATCOMPARE_TEXT_INDENT2.. e.spellname .. ": " .. e.avg;
				if(e.avgcrit > 0) then
					healstr = healstr .. " / " .. GREEN_FONT_COLOR_CODE .. e.avgcrit .. FONT_COLOR_CODE_CLOSE ;
				end
				healstr = healstr .. critChanceText;
				if(e.tick) then
					healstr = healstr.."\n" .. STATCOMPARE_TEXT_INDENT2 ..STATCOMPARE_HOT_PREFIX..": ".. e.tickval.. " / " ..e.tick.."s (".. e.ticktotal ..")";
				end
			elseif(SC_SpellCollections[i].type == "a") then
				attackstr = attackstr.."\n" .. STATCOMPARE_TEXT_INDENT2.. e.spellname .. ": " .. e.avg;
				if(e.avgcrit > 0) then
					attackstr = attackstr.. " / " .. GREEN_FONT_COLOR_CODE .. e.avgcrit .. FONT_COLOR_CODE_CLOSE ;
				end
				attackstr = attackstr .. critChanceText;
				if(e.tick) then
					attackstr = attackstr.."\n" .. STATCOMPARE_TEXT_INDENT2 ..STATCOMPARE_DOT_PREFIX..": ".. e.tickval.. " / " ..e.tick.."s (".. e.ticktotal ..")";
				end
			end
		end

		if(healstr~="") then
			retstr = STATCOMPARE_TEXT_INDENT1 .. GREEN_FONT_COLOR_CODE ..STATCOMPARE_HEALSPELL_PREFIX .. FONT_COLOR_CODE_CLOSE.. ":" .. healstr .. "\n";
		end
		if(healstr~="" or attackstr~="") then
			retstr = retstr .. STATCOMPARE_TEXT_INDENT1 .. GREEN_FONT_COLOR_CODE .. STATCOMPARE_ATTACKSPELL_PREFIX .. ":" ..FONT_COLOR_CODE_CLOSE.. attackstr;
		end
		local settitle="\n\n"..GREEN_FONT_COLOR_CODE..STATCOMPARE_SPELLSKILL_INFO..FONT_COLOR_CODE_CLOSE.."\n"
		if (retstr~="") then retstr=settitle..retstr; end
	end
	-- Throw it to GC
	StatCompare_SpellsVals = {};
	return retstr;
end

function StatCompare_SpellStats_GetTotalValue(effect, fullstats, sharedHealing)
	fullstats = fullstats or StatScanner_bonuses;
	if type(effect) == "string" then
		if effect == "HEAL" and sharedHealing ~= nil then return sharedHealing; end
		return tonumber(fullstats[effect]) or 0;
	end
	local value = 0;
	for _, key in pairs(effect) do
		value = value + StatCompare_SpellStats_GetTotalValue(key, fullstats, sharedHealing);
	end
	return value;
end

function StatCompare_PrintSpellEstimateInputs(name)
	local inputs = lastPlayerSpellInputs[StatCompare_NormalizeSpellName(name)];
	if not inputs then
		DEFAULT_CHAT_FRAME:AddMessage("StatCompare: open your spell estimates and use /statc spellcalc <heal name>.");
		return;
	end
	DEFAULT_CHAT_FRAME:AddMessage(string.format(
		"StatCompare [%s] %s R%d: base %.1f, healing %.1f, coefficient %.3f, multiplier %.2f, avg %d",
		inputs.source, name, inputs.rank, inputs.base, inputs.power, inputs.coefficient, inputs.multiplier, inputs.estimated));
end

function StatCompare_GetPlayerHealingTalentBonus(talentRanks)
	local _, class = UnitClass("player");
	if class == "PRIEST" then
		return StatCompare_GetPlayerSpellDamageTalentBonus(talentRanks);
	elseif class == "PALADIN" then
		return StatCompare_GetIroncladHealingBonus(talentRanks);
	elseif class == "DRUID" and GetNumShapeshiftForms and GetShapeshiftFormInfo then
		for index = 1, GetNumShapeshiftForms() do
			local texture, _, active = GetShapeshiftFormInfo(index);
			if texture and (active == 1 or active == true) and string.lower(texture) == "interface\\icons\\ability_druid_treeoflife" then
				local _, spirit = UnitStat("player", 5);
				return math.floor(spirit * 0.20);
			end
		end
	end
	return 0;
end
