# StatCompare v2.0.3 for Vanilla World of Warcraft v 1.12.1
StatCompare adds a stats panel for gear checks or comparing your gear to another player.

## What does it show?

* Lists **stats**, **attack** power, **spell** power, **resistances**, **hit** and **crit** info
* Lists equipped **gear** and **enchants**
* * Great for **screenshotting gear** of players
* * Greatfor submitting **raid gear checks** (_especially so on servers that allow transmogrification_)
* Lists your **talent tree** summary (for submitting gear checks - lets raid leaders know you're, say, a Fire Mage not a Frost Mage)
* Lists **active buffs** (lets raid leaders know your stats might be inflated so you don't have to resubmit a screenshot)
* Lists custom private-server abilities such as **Haste** and **Vampirism** and talents like Crusader Strike (Turtle WoW)

## Screenshots

### View  your own stats (e.g. for Gear Checks)

This screenshot shows all stats showing 
Character's **Spell info** (toggle with <img src="https://raw.githubusercontent.com/grimfiendish/StatCompare/9ce8af148fcce7a9273114824a7d90ce8f1ebb33/media/inv_misc_book_08.jpg" alt="Spellbook" height="16px"/>),
 **Stats** (toggle with <img src="https://raw.githubusercontent.com/grimfiendish/StatCompare/9ce8af148fcce7a9273114824a7d90ce8f1ebb33/media/inv_misc_note_01.jpg" alt="Note Icon" height="16px"/>,
 and **Armor/Enchants** (toggle with <img src="https://raw.githubusercontent.com/grimfiendish/StatCompare/9ce8af148fcce7a9273114824a7d90ce8f1ebb33/media/inv_helmet_10.jpg" alt="Armor" height="16px"/>)

![Use StatCompare to view your own stats](https://raw.githubusercontent.com/grimfiendish/StatCompare/129ac15b6b7b0308f0a14a214fcf9b0d3e9a2092/media/Character%20-%20Show%20Armor%20-%20Show%20Spells%20-%20Show%20Stats.jpg)

Examples of showing only what you want:

<img src="https://raw.githubusercontent.com/grimfiendish/StatCompare/129ac15b6b7b0308f0a14a214fcf9b0d3e9a2092/media/Character%20-%20Show%20Armor%20-%20Hide%20Spells%20-%20Hide%20Stats.jpg" width="30%" title="Show Armor/Enchants"></img> 
<img src="https://raw.githubusercontent.com/grimfiendish/StatCompare/129ac15b6b7b0308f0a14a214fcf9b0d3e9a2092/media/Character%20-%20Hide%20Armor%20-%20Show%20Spells%20-%20Hide%20Stats.jpg" width="30%" title="Show Spell info"></img> 
<img src="https://raw.githubusercontent.com/grimfiendish/StatCompare/129ac15b6b7b0308f0a14a214fcf9b0d3e9a2092/media/Character%20-%20Hide%20Armor%20-%20Hide%20Spells%20-%20Show%20Stats.jpg" width="30%" title="Show Character Statistics"></img> 

### Quickly review your target's stats

View detailed stats on your inspection target

![Use StatCompare to view your own stats](https://raw.githubusercontent.com/grimfiendish/StatCompare/129ac15b6b7b0308f0a14a214fcf9b0d3e9a2092/media/Inspect%20-%20Show%20Armor%20-%20Show%20Spells%20-%20Show%20Stats.jpg)

**Again - If this is too much information, just click the icons at the top-right to hide what you're not interested in.**

### 1.7 Screenshots

For comparison, here's the previous version (1.7)'s UI:

![StatCompare 1.7](https://user-images.githubusercontent.com/24671466/27562912-1a698a34-5acf-11e7-9bac-b029c9160eb4.png)


## Too long; Didn't Read

* _This version comes bundled with "StatCompareBuff", "StatCompareChar", "StatCompareSpell", "StatCompareArmor", "StatCompareBetterCharacterStats" and "StatCompareUI"._
* This addon was originally written in 2006 for what appears to be a primarily Chinese audience.
* [The Linae-Kronos version](https://github.com/Linae-Kronos/StatCompare) is a slightly updated one from 2007.
* [The shines77 version](https://gitee.com/shines77/TurtleWoW_AddOns) from 2020 is bundled with "child" addons, such as StatCompareBuffs. This addon is based on that codebase.
* Folder name was "StatCompare" and in-game name was "Character Status Compare", which was awkward and made it hard to find online, so I got rid of the "Character Status Compare" name in the English name of the addon.
* ... From there, a pretty update was made to the codebase in [Grimfiendish's repo](https://github.com/grimfiendish/StatCompare/). See below.


## What's different from the 1.x addon?

The original addon (1.7-) showed stats and not much else. 

The grimfiendish/2.0+ version adds:

* **Gear and enchants** - Lists equipped item names and enchants for you and your inspection target, in the comparison window too
* **Active buffs** - Shows your buffs under an "Active Buffs" label so people know your stats might be inflated
* **Talent spec summary** - Shows your spec (e.g. 33/0/18) on your own pane
* **Toggle icons** - Three icons at the top-right of the pane hide or show **stats**, **spell info** and **armor/enchants**, so you only see what you care about
* **Cleaner layout** - Reformatted spell power lines, resistances on one line, armor labels and sorting, and "Chance" metrics shown as percents
* **Works on both screens** - The character screen and the inspect screen
* **Turtle-clone support** (Nothing requires TWoW, but if you're on a TWoW clone, this addon should support its custom spells/enchants/gear/talents)
  * Fixes the inspection pane, which the old addon broke by hiding your target's talent tree
  * Adds custom enchants 
  * Adds Haste and Vampirism 
  * Adds talent tree customizations, specifically Paladins (Holy Shock, Holy Strike, Crusader Strike, and the Libram of Light and Libram of Divinity) and Rogues (Blade Rush).
* **BetterCharacterStats integration** - Shows BetterCharacterStats numbers when that addon is loaded
* **Debug flag** - `/statc debug on` shows enchant IDs, which helps when a private server reuses a known ID for something new
* **Bug fixes** - Target frame hiding behind the HUD, buff icons not clearing, buff offsets, inspection padding, and a Chinese character that was being read as `)`
* **Cleanup** - Hardcoded Chinese was moved to i18n, dead code and orphaned references to "best gear" code (missing for ~20 years) were removed, and the stat scanner's functions are now local. 

## Installation
1. Close any instance of WoW
2. Download **[StatCompare Zip file](https://github.com/grimfiendish/StatCompare/archive/master.zip)**
3. Extract the zip file wherever you want
4. Copy the folder "StatCompare" to Wow_Folder\Interface\AddOns. Your addon folder should look like this :
```
├── WoW_Folder
    ├── Interface
        ├── Addons
            ├── StatCompare
            	├── StatCompare.toc
```

## Configuration

```
/statc on | off       - Turns on/off the addon
/statc debug on | off - Prints debug information. Primarily useful if you discover an enchant is displaying incorrectly, it will show the effect ID in the Stat panel. Send a bug ticket on the github page, [here](https://github.com/grimfiendish/StatCompare/).
```

## Found a bug?

If you find an issue with the enchants, turn on debugging with `/statc debug on` then send me the ID and the correct name of the enchant via a bug ticket on [the project's github page](https://github.com/grimfiendish/StatCompare). If you're on a custom server, note that.

