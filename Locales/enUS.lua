StatCompareLocaleLoaders = {}

StatCompareLocaleLoaders.enUS = function()
	STATCOMPARE_HOLY_NOVA_HEAL_PER_ALLY = "Holy Nova (per ally)";
	STATCOMPARE_SPELL_CRIT_CHANCE = "Crit chance";
	STATCOMPARE_PWS_NAME = "Power Word: Shield";
	STATCOMPARE_PWS_ESTIMATE = "Power Word: Shield (Rank %d): ~%d absorb";

	-- Key bindings
	BINDING_HEADER_STATCOMPARE = "StatCompare"
	BINDING_NAME_STATCOMPARE_COMPARE_EQUIPMENT = "Compare equipment"
	BINDING_NAME_STATCOMPARE_ITEM_COLLECTION = "Toggle item collection"

	-- Core strings and item tooltip patterns
	-- English localized variables (default)
	-- general
	STATCOMPARE_ADDON_NAME = "StatCompare";
	STATCOMPARE_WHILE_CASTING = "While Casting";
	STATCOMPARE_ADDON_VERSION = GetAddOnMetadata(STATCOMPARE_ADDON_NAME, "Version");

	STATCOMPARE_ERROR_CANNOT_HIDE_ALL_FIELDS="Cannot hide all fields"
	STATCOMPARE_CFG_USAGE="usage"
	STATCOMPARE_CFG_HELP="Show Help instructions"
	STATCOMPARE_CFG_OPEN_ITEM_CONFIG="Open the Item Collection window"
	STATCOMPARE_CFG_ON_OFF_ADDON="Turn on/off "..STATCOMPARE_ADDON_NAME
	STATCOMPARE_CFG_SHOW_OPTIONS_WINDOW="Toggle "..STATCOMPARE_ADDON_NAME.." Configuration window"
	STATCOMPARE_CFG_SHOW_SETS_WINDOW="Open StatCompareSets window"
	STATCOMPARE_CFG_TOGGLE_DEBUG="Toggle debugging (shows enchant IDs)"
	STATCOMPARE_CFG_TOGGLE_FITTING_ROOM="Toggle stats in the fitting room"
	STATCOMPARE_CFG_REQUIRES_MODULE=" (requires %s)"
	STATCOMPARE_MSG_ADDON_ENABLED="Enabled"
	STATCOMPARE_MSG_ADDON_DISABLED="Disabled"
	STATCOMPARE_MSG_FITTING_ROOM_ENABLED="Fitting Room Enabled"
	STATCOMPARE_MSG_FITTING_ROOM_DISABLED="Fitting Room Disabled"
	STATCOMPARE_MSG_UNKNOWN_COMMAND="Unknown Command"
	STATCOMPARE_MSG_TRY="Try"
	STATCOMPARE_MSG_EQUIPMENT_LEVEL="Equipment Level"
	STATCOMPARE_MSG_SHIFTCLICK_ITEM_OR_LINK="Shift click on an item or link"
	STATCOMPARE_MSG_CONFIRM_DELETE="Are you sure you want to delete?"
	STATCOMPARE_ITEMRARITY_GRAY="Rough"
	STATCOMPARE_ITEMRARITY_WHITE="Common"
	STATCOMPARE_ITEMRARITY_GREEN="Uncommon"
	STATCOMPARE_ITEMRARITY_BLUE="Rare"
	STATCOMPARE_ITEMRARITY_PURPLE="Epic"
	STATCOMPARE_ITEMRARITY_ORANGE="Legendary"
	
	STATCOMPARE_ITEMTYPE_ALL="All"
	STATCOMPARE_ITEMTYPE_ARMS="Arms"
	STATCOMPARE_ITEMTYPE_ARMOR="Armor"
	STATCOMPARE_ITEMTYPE_OTHER="Other"
	STATCOMPARE_ITEMTYPE_ARMOR_PLATE="Plate"
	STATCOMPARE_ITEMTYPE_ARMOR_MAIL="Mail"
	STATCOMPARE_ITEMTYPE_ARMOR_LEATHER="Leather"
	STATCOMPARE_ITEMTYPE_ARMOR_CLOTH="Cloth"
	STATCOMPARE_ITEMTYPE_ARMOR_SHIELD="Shield"
	STATCOMPARE_ITEMTYPE_ARMOR_OTHER="Other"

	STATCOMPARE_CAT_ATT = "Base Stats";
	STATCOMPARE_CAT_RES = "Resistance";
	STATCOMPARE_CAT_MISC = "Misc";
	STATCOMPARE_CAT_SKILL = "Skills";
	STATCOMPARE_CAT_BON = "Melee & Ranged Attack";
	STATCOMPARE_CAT_SBON = "Spells";
	STATCOMPARE_CAT_OBON = "Health & Mana";
	STATCOMPARE_EQUIPPED = "Equipped Items";
	STATCOMPARE_ACTIVEBUFFS = "Active Buffs";
	STATCOMPARE_ATTACKNAME = "Attack";
	STATCOMPARE_TALENT_SPECIALIZATION="Talent Spec"

	STATCOMPARE_TUTORIAL_NOTE_ICON=[["Note" icon shows stats/resists/crit chance, etc.]]

	-- bonus names --- for display usage
	STATCOMPARE_STR = "Strength";
	STATCOMPARE_AGI = "Agility";
	STATCOMPARE_STA = "Stamina";
	STATCOMPARE_INT = "Intellect";
	STATCOMPARE_SPI = "Spirit";
	STATCOMPARE_ARMOR = "Armor";
	STATCOMPARE_ENARMOR = "Reinforced Armor";
	STATCOMPARE_DAMAGEREDUCE = "Damage Reduce";

	STATCOMPARE_SPEED	= "Attack and Casting Speed";
	STATCOMPARE_VAMPIRISM	= "Vampirism";
	STATCOMPARE_ARMORPEN	= "Armor Penetration";
	STATCOMPARE_RANGEDHIT = "Ranged Hit";
	STATCOMPARE_OFFHANDHIT = "Off-hand Hit";
	STATCOMPARE_SPELLHASTE = "Spell Casting Speed";
	STATCOMPARE_MELEEHASTE	= "Melee Attack Speed";
	STATCOMPARE_ENERGYTICK	= "Energy Tick Reduction";
	STATCOMPARE_ARCANERES	= "Arcane";	
	STATCOMPARE_FIRERES	= "Fire";
	STATCOMPARE_NATURERES	= "Nature";
	STATCOMPARE_FROSTRES	= "Frost";
	STATCOMPARE_SHADOWRES	= "Shadow";
	STATCOMPARE_DETARRES	= "Spell Pen";
	STATCOMPARE_ALLRES	= "All";

	STATCOMPARE_ARCANE_SHORT = "Ar"
	STATCOMPARE_FIRE_SHORT = "Fi"
	STATCOMPARE_NATURE_SHORT = "Na"
	STATCOMPARE_FROST_SHORT = "Fr"
	STATCOMPARE_SHADOW_SHORT = "Sh"
	STATCOMPARE_HOLY_SHORT = "Ho"

	STATCOMPARE_FISHING	= "Fishing";
	STATCOMPARE_MINING	= "Mining";
	STATCOMPARE_HERBALISM	= "Herbalism";
	STATCOMPARE_SKINNING	= "Skinning";
	STATCOMPARE_DEFENSE	= "Defense";
	STATCOMPARE_STEALTH	= "Stealth";
	STATCOMPARE_SWIMMING	= "Swim Speed";
		
	STATCOMPARE_BLOCK	= "Block";
	STATCOMPARE_TOBLOCK	= "Chance to block";
	STATCOMPARE_DODGE	= "Dodge";
	STATCOMPARE_PARRY	= "Parry";
	STATCOMPARE_ATTACKPOWER = "Attack Power";
	STATCOMPARE_ATTACKPOWERUNDEAD = "AP against Undead";
	STATCOMPARE_CRIT	= "Crit. hits";
	STATCOMPARE_RANGEDATTACKPOWER = "Ranged AP";
	STATCOMPARE_RANGEDCRIT	= "Crit. Shots";
	STATCOMPARE_TOHIT	= "Chance to Hit";
	STATCOMPARE_DMG		= "Spell Damage";
	STATCOMPARE_DMGUNDEAD	= "Damage against Undead";
	STATCOMPARE_ARCANEDMG	= "Arcane Damage";
	STATCOMPARE_FIREDMG	= "Fire Damage";
	STATCOMPARE_FROSTDMG	= "Frost Damage";
	STATCOMPARE_HOLYDMG	= "Holy Damage";
	STATCOMPARE_NATUREDMG	= "Nature Damage";
	STATCOMPARE_SHADOWDMG	= "Shadow Damage";
	STATCOMPARE_SPELLCRIT	= "Crit. Spell";
	STATCOMPARE_SPELLTOHIT	= "Spell Hit Chance";
	STATCOMPARE_HEAL	= "Healing";
	STATCOMPARE_HOLYCRIT	= "Crit. Holy Spell";
	STATCOMPARE_NATURECRIT	= "Crit. Nature Spell";
	STATCOMPARE_HEALTHREG	= "Life Regeneration";
	STATCOMPARE_MANAREG	= "Mana Regeneration";
	STATCOMPARE_MANAREGSPI	= "Mana Regen. with Spirit";
	STATCOMPARE_HEALTH	= "Life";
	STATCOMPARE_MANA	= "Mana";
	STATCOMPARE_DRUID_BEAR	= "Bear Form";
	STATCOMPARE_DRUID_CAT	= "Cat Form";
	STATCOMPARE_MEDITATION	= "Meditation";

	STATCOMPARE_FLASHHOLYLIGHT_HEAL	=	"Flash of Holy Light";
	STATCOMPARE_LESSER_HEALING_WAVE_HEAL = "Lesser Healing Wave";
	STATCOMPARE_CHAIN_LIGHTNING_DAM	= "Chain Lightning";
	STATCOMPARE_EARTH_SHOCK_DAM = "Earth Shock";
	STATCOMPARE_FLAME_SHOCK_DAM = "Flame Shock";
	STATCOMPARE_FROST_SHOCK_DAM = "Frost Shock";
	STATCOMPARE_LIGHTNING_BOLT_DAM = "Lighting Bolt";

	-- equip and set bonus patterns:
	STATCOMPARE_EQUIP_PREFIX = "Equip: ";
	STATCOMPARE_SET_PREFIX = "Set: ";

	STATCOMPARE_EQUIP_PATTERNS = {
		{ pattern = "+(%d+) ranged Attack Power%.", effect = "RANGEDATTACKPOWER" },
		{ pattern = "+(%d+) Stamina%.", effect = "STA" },
		{ pattern = "+(%d+) Agility%.", effect = "AGI" },
		{ pattern = "+(%d+) Strength%.", effect = "STR" },
		{ pattern = "+(%d+) Intellect%.", effect = "INT" },
		{ pattern = "+(%d+) Arcane Resistance%.", effect = "ARCANERES" },
		{ pattern = "+(%d+) Fire Resistance%.", effect = "FIRERES" },
		{ pattern = "+(%d+) Shadow Resistance%.", effect = "SHADOWRES" },
		{ pattern = "+(%d+) Nature Resistance%.", effect = "NATURERES" },
		{ pattern = "+(%d+) Frost Resistance%.", effect = "FROSTRES" },
		{ pattern = "+(%d+) Armor%.", effect = "ENARMOR"},
		{ pattern = "+(%d+) Attack Power%.", effect = {"ATTACKPOWER", "RANGEDATTACKPOWER"}},
		{ pattern = "+(%d+) All Stats%.", effect = {"ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"} },
		{ pattern = "Increases your chance to block attacks with a shield by (%d+)%%%.", effect = "TOBLOCK" },
		{ pattern = "Increases the block value of your shield by (%d+)%.", effect = "BLOCK" },
		{ pattern = "Increases your chance to dodge an attack by (%d+)%%%.", effect = "DODGE" },
		{ pattern = "Increases your chance to parry an attack by (%d+)%%%.", effect = "PARRY" },
		{ pattern = "Improves your chance to get a critical strike with spells by (%d+)%%%.", effect = "SPELLCRIT" },
		{ pattern = "Improves your chance to get a critical strike by (%d+)%%%.", effect = "CRIT" },
		{ pattern = "Increases damage done by Arcane spells and effects by up to (%d+)%.", effect = "ARCANEDMG" },
		{ pattern = "Increases damage done by Fire spells and effects by up to (%d+)%.", effect = "FIREDMG" },
		{ pattern = "Increases damage done by Frost spells and effects by up to (%d+)%.", effect = "FROSTDMG" },
		{ pattern = "Increases damage done by Holy spells and effects by up to (%d+)%.", effect = "HOLYDMG" },
		{ pattern = "Increases damage done by Nature spells and effects by up to (%d+)%.", effect = "NATUREDMG" },
		{ pattern = "Increases damage done by Shadow spells and effects by up to (%d+)%.", effect = "SHADOWDMG" },
		{ pattern = "Increases healing done by spells and effects by up to (%d+)%.", effect = "HEAL" },
		{ pattern = "Increases damage and healing done by magical spells and effects by up to (%d+)%.", effect = {"HEAL", "DMG"} },
		{ pattern = "Increases damage done to Undead by magical spells and effects by up to (%d+)", effect = "DMGUNDEAD" },
		{ pattern = "+(%d+) Attack Power when fighting Undead.", effect = "ATTACKPOWERUNDEAD" },
		{ pattern = "Restores (%d+) health per 5 sec%.", effect = "HEALTHREG" },
		{ pattern = "Restores (%d+) health every 5 sec%.", effect = "HEALTHREG" },
		{ pattern = "Restores (%d+) mana per 5 sec%.", effect = "MANAREG" },
		{ pattern = "Restores (%d+) mana every 5 sec%.", effect = "MANAREG" },
		{ pattern = "Improves your chance to hit by (%d+)%%%.", effect = "TOHIT" },
		{ pattern = "Improves your chance to hit with spells by (%d+)%%%.", effect = "SPELLTOHIT" },
		{ pattern = "Increased Defense +(%d+)%.", effect = "DEFENSE" },
		{ pattern = "Increases the critical effect chance of your Holy spells by (%d+)%%%.", effect = "HOLYCRIT" },
		{ pattern = "Improves your chance to get a critical strike with Holy spells by (%d+)%%%.", effect = "HOLYCRIT" },
		{ pattern = "Skinning +(%d+)%.", effect = "SKINNING" },
		{ pattern = "Increased Fishing +(%d+)%.", effect = "FISHING"},
		{ pattern = "Increases swim speed by (%d+)%%%.", effect = "SWIMMING"},
		{ pattern = "Decreases the magical resistances of your spell targets by (%d+)%.", effect = "DETARRES" },
		{ pattern = "Improves your chance to get a critical strike with Nature spells by (%d+)%%%.", effect = "NATURECRIT" },
		{ pattern = "Increases healing done by Lesser Healing Wave by up to (%d+)%.", effect = "LESSERHEALWAVE"},
		{ pattern = "Increases damage done by Chain Lightning and Lightning Bolt by up to (%d+)%.", effect = {"CHAINLIGHTNING","LIGHTNINGBOLT"}},
		{ pattern = "Increases damage done by Earth Shock, Flame Shock, and Frost Shock by up to (%d+)%.", effect = {"EARTHSHOCK","FLAMESHOCK","FROSTSHOCK"}}, 
		{ pattern = "Increases your effective stealth level by 1%.", effect = "STEALTH", value = 5},
		{ pattern = "Increases your effective stealth level%.", effect = "STEALTH", value = 8},
		{ pattern = "(%d+)%%% of damage dealt is returned as healing.", effect = "VAMPIRISM" },
		{ pattern = "Increases your attack and casting speed by (%d+)%%%.", effect = "HASTE" },
		{ pattern = "Your attacks ignore (%d+) of the target's armor.", effect = "ARMORPEN" },
		{ pattern = "Allows (%d+)%%% of your Mana regeneration to continue while casting.", effect = "MEDITATION" },
		{ pattern = "Increases healing done by Flash of Light by (%d+)", effect = "FLASHHOLYLIGHTHEAL" }, -- Libram of Light / Libram of Divinity
--		{ pattern = "Increases spell damage and healing by up to (%d+)%% of your total Spirit.", effect = "HEAL" } -- spiritual guidance ... but... it's a percent of total spirit. works needs done.
--		{ pattern = "Increases healing done by magical spells and effects of all party members within 30 yards by up to (%d+).", effect = "HEAL"}, -- TODO verify. https://www.wowhead.com/classic/search?q=Atiesh%2C+Greatstaff+of+the+Guardian

	};


	STATCOMPARE_S1 = {
		{ pattern = "Arcane", 	effect = "ARCANE" },	
		{ pattern = "Fire", 	effect = "FIRE" },	
		{ pattern = "Frost", 	effect = "FROST" },	
		{ pattern = "Holy", 	effect = "HOLY" },	
		{ pattern = "Shadow",	effect = "SHADOW" },
		{ pattern = "Nature", 	effect = "NATURE" }
	}; 	

	STATCOMPARE_S2 = {
		{ pattern = "Resist", 	effect = "RES" },	
		{ pattern = "Damage", 	effect = "DMG" },
		{ pattern = "Effects", 	effect = "DMG" },
	}; 	
		
	STATCOMPARE_TOKEN_EFFECT = {
		["All Stats"] 			= {"STR", "AGI", "STA", "INT", "SPI"},
		["Strength"]			= "STR",
		["Agility"]			= "AGI",
		["Stamina"]			= "STA",
		["Intellect"]			= "INT",
		["Spirit"] 			= "SPI",
		["Spell Damage"] 			= "DMG",
		["Healing and Spell Damage"]		= {"DMG", "HEAL"},
		["Damage and Healing Spells"]		= {"DMG", "HEAL"},
		["Spell Damage and Healing"]		= {"DMG", "HEAL"},

		["All Resistances"] 			= {"ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"},

		["Fishing"]			= "FISHING",
		["Fishing Lure"]			= "FISHING",
		["Increased Fishing"]		= "FISHING",
		["Mining"]			= "MINING",
		["Herbalism"]			= "HERBALISM",
		["Skinning"]			= "SKINNING",

		["Attack Power"] 			= {"ATTACKPOWER", "RANGEDATTACKPOWER"},
		["Dodge"] 			= "DODGE",
		["Block"]			= "BLOCK",
		["Blocking"]			= "BLOCK",
		["Hit"] 			= "TOHIT",
		["Ranged Hit"] = "RANGEDHIT",
		["Ranged Crit"] = "RANGEDCRIT",
		["Spell Hit"]			= "SPELLTOHIT",
		["Ranged Attack Power"]		= "RANGEDATTACKPOWER",
		["health every 5 sec"]		= "HEALTHREG",
		["Healing Spells"] 		= "HEAL",
		["Healing"]			= "HEAL",
		["Increases Healing"] 		= "HEAL",
		["mana every 5 sec"] 		= "MANAREG",
		["Mana Regen"]			= "MANAREG",
		["Damage"] 				= "DMG",
		["Critical"]			= "CRIT",
		["Critical Hit"] 		= "CRIT",
		["Health"]			= "HEALTH",
		["HP"]				= "HEALTH",
		["Mana"]			= "MANA",
		["Armor"]			= "ENARMOR",
		["Reinforced Armor"]			= "ENARMOR",
		["Defense"]			= "DEFENSE",
		["Increased Defense"]		= "DEFENSE",
		["returned as healing"]		= "VAMPIRISM",
		["Vampirism"]			= "VAMPIRISM",
		["Haste"]			= "HASTE",
		["Armor Penetration"]		= "ARMORPEN",
	};

	STATCOMPARE_OTHER_PATTERNS = {
		{ pattern = "(%d+)%% Haste%s*$", effect = "HASTE" },
		{ pattern = "(%d+) Block", effect = "BLOCK"},
		{ pattern = "(%d+) Armor", effect = "ARMOR"},
		{ pattern = "Health Regen (%d+) per 5 sec%.", effect = "HEALTHREG" },
		{ pattern = "Health Regen (%d+) every 5 sec%.", effect = "HEALTHREG" },
		{ pattern = "Mana Regen (%d+) per 5 sec%.", effect = "MANAREG" },
		{ pattern = "Mana Regen (%d+) every 5 sec%.", effect = "MANAREG" },
		{ pattern = "Minor Wizard Oil", effect = "DMG", value = 8 },
		{ pattern = "Lesser Wizard Oil", effect = "DMG", value = 16 },
		{ pattern = "Wizard Oil", effect = "DMG", value = 24 },
		{ pattern = "Brilliant Wizard Oil", effect = {"DMG", "SPELLCRIT"}, value = {36, 1} },
		{ pattern = "Minor Mana Oil", effect = "MANAREG", value = 4 },
		{ pattern = "Lesser Mana Oil", effect = "MANAREG", value = 8 },
		{ pattern = "Brilliant Mana Oil", effect = { "MANAREG", "HEAL"}, value = {12, 25} },
		{ pattern = "Eternium Line", effect = "FISHING", value = 5 },
		{ pattern = "Increased Stealth", effect = "STEALTH", value = 5},
	};

	-- Spells Related
	STATCOMPARE_HEALSPELL_PREFIX	= "Healing Spells";
	STATCOMPARE_ATTACKSPELL_PREFIX	= "Damage Spells";
	STATCOMPARE_SPELLSKILL_INFO	= "Spells/Skills  (avg / avgcrit)";
	STATCOMPARE_DOT_PREFIX		= " DOT";
	STATCOMPARE_HOT_PREFIX		= " HOT";
	STATCOMPARE_HEALIN_TOUCH	= "Healing Touch";
	STATCOMPARE_REGROWTH		= "Regrowth";
	STATCOMPARE_REJUVENATION	= "Rejuvenation";
	STATCOMPARE_TRANQUILITY		= "Tranquility";
	STATCOMPARE_WRATH		= "Wrath";
	STATCOMPARE_STARFIRE		= "StarFire";
	STATCOMPARE_MOONFIRE		= "MoonFire";
	STATCOMPARE_INSECTSWARM		= "Insect Swarm";
	STATCOMPARE_LESSER_HEAL		= "Lesser Heal";
	STATCOMPARE_HEAL		= "Heal";
	STATCOMPARE_SPELL_HOLYFIRE	= "Holy Fire";
	STATCOMPARE_SPELL_HOLYNOVA	= "Holy Nova";
	STATCOMPARE_SPELL_MANABURN	= "Mana Burn";
	STATCOMPARE_SPELL_SMITE		= "Smite";
	STATCOMPARE_SPELL_PAIN		= "Shadow Word: Pain";
	STATCOMPARE_SPELL_MINDBLAST	= "Mind Blast";
	STATCOMPARE_SPELL_MINDFLAY	= "Mind Flay";
	STATCOMPARE_FLASH_HEAL		= "Flash Heal";
	STATCOMPARE_GREATER_HEAL	= "Greater Heal";
	STATCOMPARE_RENEW		= "Renew";
	STATCOMPARE_PRAYER_OF_HEALING	= "Prayer of Healing";
	STATCOMPARE_HEALING_WAVE	= "Healing Wave";
	STATCOMPARE_LESSER_HEALING_WAVE = "Lesser Healing Wave";
	STATCOMPARE_CHAIN_HEAL		= "Chain Heal";
	STATCOMPARE_CHAIN_LIGHTNING	= "Chain Lightning";
	STATCOMPARE_EARTH_SHOCK		= "Earth Shock";
	STATCOMPARE_FLAME_SHOCK		= "Flame Shock";
	STATCOMPARE_FROST_SHOCK		= "Frost Shock";
	STATCOMPARE_LIGHTNING_BOLT	= "Lightning Bolt";
	STATCOMPARE_HOLY_LIGHT		= "Holy Light";
	STATCOMPARE_HOLY_SHOCK		= "Holy Shock";
	STATCOMPARE_HOLY_STRIKE		= "Holy Strike"; -- TWoW Only
	STATCOMPARE_HOLY_WRATH		= "Holy Wrath";
	STATCOMPARE_FLASH_OF_LIGHT	= "Flash of Light";
	STATCOMPARE_CONSECRATION	= "Consecration";
	STATCOMPARE_EXORCISM		= "Exorcism";
	STATCOMPARE_HAMMER_OF_WRATH	= "Hammer of Wrath";
	STATCOMPARE_ARCANEEXPLOSION	= "Arcane Explosion";
	STATCOMPARE_ARCANEMISSILES	= "Arcane Missiles";
	STATCOMPARE_BLASTWAVE		= "Blast Wave";
	STATCOMPARE_BLIZZARD		= "Blizzard";
	STATCOMPARE_CONECOLD		= "Cone of Cold";
	STATCOMPARE_FIREBALL		= "Fireball";
	STATCOMPARE_FIREBLAST		= "Fireblast";
	STATCOMPARE_FROSTBOLT		= "Frostbolt";
	STATCOMPARE_PYROBLAST		= "Pyroblast";
	STATCOMPARE_SCORCH		= "Scorch";
	STATCOMPARE_SRCANE_SHOT		= "Arcane Shot";
	STATCOMPARE_EXPLOSIVE_TRAP	= "Explosive Trap";
	STATCOMPARE_IMMOLATION_TRAP	= "Immolation Trap";
	STATCOMPARE_SERPENT_STING	= "Serpent Sting";
	STATCOMPARE_VOLLEY		= "Volley";
	STATCOMPARE_WYVERN_STING	= "";
	STATCOMPARE_CONFLAGRATE		= "Conflagrate";
	STATCOMPARE_CORRUPTION		= "Corruption";
	STATCOMPARE_CURSE_OF_AGONY	= "Curse of Agony";
	STATCOMPARE_DRAIN_LIFE		= "Drain Life";
	STATCOMPARE_DRAIN_SOUL		= "Drain Soul";
	STATCOMPARE_DEATH_COIL		= "Death Coil";
	STATCOMPARE_HELLFIRE		= "Hellfire";
	STATCOMPARE_IMMOLATE		= "Immolate";
	STATCOMPARE_RAIN_OF_FIRE	= "Rain of Fire";
	STATCOMPARE_SEARING_PAIN	= "Searing Pain";
	STATCOMPARE_SIPHON_LIFE		= "Siphon Life";
	STATCOMPARE_SHADOW_BOLT		= "Shadow Bolt";
	STATCOMPARE_SHADOWBURN		= "Shadowburn";
	STATCOMPARE_SOUL_FIRE		= "Soul Fire";

	-- Tutorial
	STATCOMPARE_TUTORIAL_INTRO = [[
See your character info in one place.

Compare yourself to your target.

The icons above toggle what's shown:]]

	STATCOMPARE_TUTORIAL_SPELLBOOK_ICON=[["Spellbook" icon shows avg attack and crit values]]

	-- Equipment and talents
	STATCOMPARE_TUTORIAL_ARMOR_ICON=[["Armor" icon shows equipped items/enchants]]

	STATCOMPARE_UNITSLOT = {}
	STATCOMPARE_UNITSLOT[ 1] = "Helm"
	STATCOMPARE_UNITSLOT[ 2] = "Neck"
	STATCOMPARE_UNITSLOT[ 3] = "Mantle"
	STATCOMPARE_UNITSLOT[ 4] = "Shirt" --?
	STATCOMPARE_UNITSLOT[ 5] = "Chest"
	STATCOMPARE_UNITSLOT[ 6] = "Belt"
	STATCOMPARE_UNITSLOT[ 7] = "Leg"
	STATCOMPARE_UNITSLOT[ 8] = "Feet"
	STATCOMPARE_UNITSLOT[ 9] = "Wrist"
	STATCOMPARE_UNITSLOT[10] = "Gloves"
	STATCOMPARE_UNITSLOT[11] = "Finger" -- Top ring
	STATCOMPARE_UNITSLOT[12] = "Finger" -- Bottom ring
	STATCOMPARE_UNITSLOT[13] = "Trinket" -- Top trinket
	STATCOMPARE_UNITSLOT[14] = "Trinket" -- Bottom trinket
	STATCOMPARE_UNITSLOT[15] = "Cloak"
	STATCOMPARE_UNITSLOT[16] = "Mainhand"
	STATCOMPARE_UNITSLOT[17] = "Offhand"
	STATCOMPARE_UNITSLOT[18] = "Ranged"
	STATCOMPARE_UNITSLOT[19] = "Tabard"

	-- Buff tooltip patterns
	-- English localized variables (default)
	-- general

	STATCOMPARE_BUFF_PATTERNS = {
		{ pattern = "Stealth detection is dramatically increased,%s*and spell and physical critical strike chance is increased by (%d+)%%",
			effect = {"SPELLCRIT", "RANGEDCRIT"} },
		-- Mark of the Wild buff
		{ pattern = "Increases armor by (%d+)%.", effect = "ARMOR"},
		{ pattern = "Increases armor by 65 and all attributes by 2%.",
			effect = {"ARMOR", "STR", "AGI", "STA", "INT", "SPI"},
			value = {65, 2, 2, 2, 2, 2}},
		{ pattern = "Increases armor by 105 and all attributes by 4%.",
			effect = {"ARMOR", "STR", "AGI", "STA", "INT", "SPI"},
			value = {105, 4, 4, 4, 4, 4}},
		{ pattern = "Increases armor by 150, all attributes by 6 and all resistances by 5%.",
			effect = {"ARMOR", "STR", "AGI", "STA", "INT", "SPI", "ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"},
			value = {150, 6, 6, 6, 6, 6, 5, 5, 5, 5, 5}},
		{ pattern = "Increases armor by 195, all attributes by 8 and all resistances by 10%.",
			effect = {"ARMOR", "STR", "AGI", "STA", "INT", "SPI", "ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"},
			value = {195, 8, 8, 8, 8, 8, 10, 10, 10, 10, 10}},
		{ pattern = "Increases armor by 240, all attributes by 10 and all resistances by 15%.",
			effect = {"ARMOR", "STR", "AGI", "STA", "INT", "SPI", "ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"},
			value = {240, 10, 10, 10, 10, 10, 15, 15, 15, 15, 15}},
		{ pattern = "Increases armor by 285, all attributes by 12 and all resistances by 20%.",
			effect = {"ARMOR", "STR", "AGI", "STA", "INT", "SPI", "ARCANERES", "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES"},
			value = {285, 12, 12, 12, 12, 12, 20, 20, 20, 20, 20}},
	};

	-- Spell estimates
	STATCOMPARE_TUTORIAL_SPELLBOOK_ICON=[["Spellbook" icon shows avg attack and crit values]]
	STATCOMPARE_TWOW_MOD=" (TWoW)" -- Used to call out that a spell stat has been modified by TurtleWoW.

	-- Interface
	-- English localized variables (default)
	-- general

	-- UI related
	STATCOMPARE_OPTIONS		= "StatCompare Options Window";
	STATCOMPARE_BASIC_CONFIG	= "General";
	STATCOMPARE_ADVANCE_CONFIG	= "Advance";
	STATCOMPARE_OK			= "OK";
	STATCOMPARE_DISPLAY_IN_LIST	= "Choose the stats be showed";
	STATCOMPARE_DISPLAY_STR		= "Strength";
	STATCOMPARE_DISPLAY_AGI		= "Agility";
	STATCOMPARE_DISPLAY_STA		= "Stamina";
	STATCOMPARE_DISPLAY_INT		= "Intellect";
	STATCOMPARE_DISPLAY_SPI		= "Spirit";
	STATCOMPARE_DISPLAY_ARMOR	= "Armor";
	STATCOMPARE_DISPLAY_ENARMOR	= "Reinforced Armor";
	STATCOMPARE_DISPLAY_DR		= "Damage Reduce";
	STATCOMPARE_DISPLAY_ARCANERES	= "Arcane Resist";
	STATCOMPARE_DISPLAY_FIRERES	= "Fire Resist";
	STATCOMPARE_DISPLAY_NATURERES	= "Nature Resist";
	STATCOMPARE_DISPLAY_FROSTRES	= "Frost Resist";
	STATCOMPARE_DISPLAY_SHADOWRES	= "Shadow Resist";
	STATCOMPARE_DISPLAY_DETARRES	= "Reduced Resist";

	STATCOMPARE_DISPLAY_FISHING	= "Fishing";
	STATCOMPARE_DISPLAY_MINING	= "Mining";
	STATCOMPARE_DISPLAY_HERBALISM	= "Herbalism";
	STATCOMPARE_DISPLAY_SKINNING	= "Skinning";
	STATCOMPARE_DISPLAY_DEFENSE	= "Defense";

	STATCOMPARE_DISPLAY_BLOCK = "Block";
	STATCOMPARE_DISPLAY_TOBLOCK = "Chance to Block";
	STATCOMPARE_DISPLAY_DODGE = "Dodge";
	STATCOMPARE_DISPLAY_PARRY = "Parry";
	STATCOMPARE_DISPLAY_AP = "Attack Power";
	STATCOMPARE_DISPLAY_CRIT = "Critical Hit";
	STATCOMPARE_DISPLAY_RAP = "Ranged Attack Power";
	STATCOMPARE_DISPLAY_RCRIT = "Critical Shot";
	STATCOMPARE_DISPLAY_TOHIT = "Chance to Hit";
	STATCOMPARE_DISPLAY_HEALTHREGEN = "Health Regen";
	STATCOMPARE_DISPLAY_MANAREGEN = "Mana Regen";
	STATCOMPARE_DISPLAY_MANAREGENSPI = "Mana Regen with Spirit";
	STATCOMPARE_DISPLAY_HEALTH = "Life";
	STATCOMPARE_DISPLAY_MANA = "Mana";

	STATCOMPARE_TOOLTIP_MINIMAP = "StatCompare\nLeft click to open menu\n";
	STATCOMPARE_MINIMAP_ENABLE = "Enable";
	STATCOMPARE_MINIMAP_DISABLE = "Disable";
	STATCOMPARE_MINIMAP_CONFIG = "Config";
	STATCOMPARE_TOOLTIP_MINIMAP1 = "StatCompare\nLeft click to open menu\nRight click to open StatCompareSets Window\n";
	STATCOMPARE_MINIMAPBUTTONPOS = "Button position on the Minimap";
	STATCOMPARE_MINIMAPBUTTON_POS_TOOLTIP = "Allow you adjust the position of StatCompare button on the minimap";
	STATCOMPARE_SHOW_MINIMAP_BUTTON = "Show/Hide button on the minimap";
	STATCOMPARE_SHOW_SELFFRAME = "Show self stats info when view the others";
	STATCOMPARE_SHOW_BUFFBONUS = "Show buf bonus info in StatCompare window";
end
