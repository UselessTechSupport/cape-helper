-- Comp cape walkthroughs, written from the RuneScape Wiki's achievement pages. Format: see src/guides.lua.
local all = require("src/data/guide_forms").all
local G = {}

-- Skilling and shops ---------------------------------------------------------------------------

G[2934] = {
  tip = "500 contract credits in all. A contract pays at most 5, so about 100 contracts; contract enhancers cut that a lot.",
  steps = {
    { text = "Do Construction Contracts for credits." },
    { text = "Buy the plank box from the Estate Agents Shop (50 credits), then its first upgrade (150)." },
    { text = "Buy the second upgrade (300).", when = { "CHEEVO_CON_CONTRACTS_MAX_PLANK_BOX", 1 } },
  },
}

G[4032] = {
  tip = "Needs 105 Runecrafting and 95 Divination, no boosts. The three parts can be made in any order, at any non-necrotic runecrafting altar.",
  steps = {
    { text = "Buy a hungry hood for 20,000 Runespan points from Wizard Rinsit, on the top floor of the Wizards' Tower.", at = { 3096, 3155, 3 } },
    { text = "Feed the hood an empty small, medium, large, giant and massive pouch. Only the massive one may be degraded; the dark mage in the Abyss repairs the rest for free." },
    { text = "Use unnoted talismans on it until it is sated. The number is random (players report 2 to 60) and the types can be mixed." },
    { text = "Shielded exterior: make a sign of runic protection (2,500 incandescent energy) and use it on an altar with 1 royal dragon leather, 2 dinosaur leather and 10 felt, all unnoted." },
    { text = "Pouch cord: craft 7,500 essence without going through the Abyss to get Ilme's thread, then use it on an altar with 100 magical thread in your backpack." },
    { text = "Use any of the three parts on an altar to join them, then solve the large Runedoku on the sealed pouch." },
    { text = "Mine rune essence at the Rune Essence mine until the bottomless pouch is full.", when = { "RC_EXPANSIVE_POUCH_COMPLETE", 1 } },
  },
}

G[2486] = {
  tip = "Every perk costs one point, and a whole tier must be bought before the next opens.",
  steps = {
    { text = "Earn perk points: golden fish eggs (from fishing, prawn balls and crackers), plus one each at 1, 20, 100 and 200 prawn balls." },
    { text = "Buy the perks from the Prawnbroker, tier by tier." },
    { text = "Once you have them all, choose 'Prawn perks' on the Prawnbroker again to complete this." },
  },
}

G[2606] = {
  tip = "38,600 beans in all. The three trait boosts are 27,000 of that.",
  steps = {
    { text = "Sell animals at the Farmers' Market on Manor Farm for beans.", at = { 2646, 3357, 0 } },
    { text = "Buy the six pen deeds first (2,100 beans), so you can raise more at once.", at = { 2646, 3357, 0 }, all = all(2606, { 1, 6 }) },
    { text = "Buy the bank chest (300), 6 farm totems (1,200), noted produce (3,000) and the seasonaliser wheel (5,000).", at = { 2646, 3357, 0 }, all = all(2606, { 7, 10 }) },
    { text = "Buy multiple trait boost: small (6,000), medium (9,000) and large (12,000).", at = { 2646, 3357, 0 }, all = all(2606, { 11, 13 }) },
  },
}

G[2646] = {
  tip = "35,100 beans in all, spent at the farmers' market on Anachronia.",
  steps = {
    { text = "Buy the pen deeds: small (100), medium (500), large I and II (1,000 each) and breeding (1,000).", all = all(2646, { 1, 5 }) },
    { text = "Buy breeding in small (6,000), medium (8,000) and large (10,000) pens.", all = all(2646, { 6, 8 }) },
    { text = "Buy the storm barn deeds (7,500).", all = all(2646, 9) },
  },
}

G[2783] = {
  tip = "50 stone spirits of an ore halve the mining for it. Banite from the Glacor cavern does not count. Needs 90 Mining.",
  steps = {
    { text = "Mine 100 of each ore below. For coal, use a concentrated coal deposit: it gives 5 at a time." },
  },
}

G[3517] = {
  tip = "Primal stone spirits roughly halve the mining. The ores are yours to keep, so this also counts while attuning the pickaxe of earth and song.",
  steps = { { text = "Mine 100 of each primal ore below." } },
}

G[3616] = {
  tip = "Needs 90 Woodcutting. Wood spirits and the Seer's headband's doubled logs count.",
  steps = {
    { text = "Turn off anything that burns logs (Superheat Form, inferno adze, Always Adze, Furnace): burnt logs do not count." },
    { text = "Cut 100 of each log below. Divine trees, and the maple, teak and mahogany on Miscellania and Etceteria, do not count." },
  },
}

G[3617] = {
  tip = "Needs 100 Woodcutting. Extra logs from eternal magic wood spirits count; burnt logs do not.",
  steps = {
    {
      text = "Cut 100 eternal magic logs.",
      show = { { "Logs cut", "WOODCUTTING_WOODBOX_ETERNAL_UPGRADED" } },
      when = { "WOODCUTTING_WOODBOX_ETERNAL_UPGRADED", 100 },
    },
  },
}

G[2871] = {
  tip = "384 elder rune bars from scratch, or 192 if you buy the +4 pieces.",
  steps = {
    { text = "Bring bars to an anvil: helm 64, platebody 160, platelegs 96, gauntlets 32, boots 32 (totals from scratch to +5)." },
    { text = "Take each piece from +4 to +5 yourself." },
  },
}

G[3519] = {
  tip = "384 primal bars from scratch, or 192 if you buy the +4 pieces.",
  steps = {
    { text = "Bring bars to an anvil: helm 64, platebody 160, platelegs 96, gauntlets 32, boots 32 (totals from scratch to +5)." },
    { text = "Take each piece from +4 to +5 yourself." },
  },
}

G[4040] = {
  tip = "384 starbloom cloth from scratch, which is 768 starbloom thread. Only the step from +4 to +5 is checked.",
  steps = {
    { text = "Get cloth: hat 64, robe top 160, robe bottom 96, gloves 32, boots 32 (totals from scratch to +5)." },
    { text = "Take each piece from +4 to +5 yourself." },
  },
}

G[4937] = {
  tip = "384 apex leather and 12 apex sinew from scratch. Only the step from +4 to +5 is checked.",
  steps = {
    { text = "Get leather and sinew: cowl 64 and 2, body 160 and 5, chaps 96 and 3, vambraces 32 and 1, boots 32 and 1." },
    { text = "Also bring 3 steel studs (body, chaps, vambraces) and 1 steel bar (body)." },
    { text = "Take each piece from +4 to +5 yourself." },
  },
}

G[4031] = {
  tip = "Stop at 100% (saturated). Going on to ascended destroys the weapon.",
  steps = {
    { text = "Fletch an inert staff (2 eternal magic logs), wand (1) and orb (1).", all = all(4031, 1, 4, 7) },
    { text = "Take rune or pure essence to the highest elemental or catalytic altar you can use, which needs the least. Up to 960 for the staff and 800 each for the wand and orb." },
    { text = "Right-click the altar to imbue each weapon, and repeat until it is saturated.", all = all(4031, { 2, 3 }, { 5, 6 }, { 8, 9 }) },
  },
}

G[3613] = {
  tip = "189 eternal magic logs in all, 63 a weapon. The order does not matter.",
  steps = {
    { text = "Fletch and string an eternal magic shortbow (1 bowstring), then upgrade it to Mk. 5.", all = all(3613, { 1, 3 }) },
    { text = "Make two eternal magic stocks and two sets of primal limbs (1 primal bar each) and join them into two unstrung primal crossbows. One of the two can be bought instead.", all = all(3613, { 4, 6 }) },
    { text = "String one as a primal crossbow and the other as an off-hand primal crossbow (1 crossbow string each).", all = all(3613, 7, 9) },
    { text = "Upgrade both crossbows to Mk. 5.", all = all(3613, 8, 10) },
  },
}

G[3284] = {
  tip = "Each imbue also has a 1 in 1,000 chance to unlock it at once. Arrows do not have to be made at the fort.",
  steps = {
    { text = "Pick one kind of resonant anima and stick with it. Jas demonbane arrows do not count." },
    { text = "Imbue dinarrows 15 at a time, 500 times (7,500 arrows). Fewer than 15 at a time does not count." },
    { text = "Check progress at the Fletching workbench of a tier 3 Ranger's Workroom." },
  },
}

G[2742] = {
  tip = "Invention tasks pay both currencies. One new task every 12 hours and only 5 are kept, so clear them often.",
  steps = {
    { text = "Take tasks from the noticeboard in the Invention Guild, near Oldak in Dorgesh-Kaan or near Drorkar in Keldagrim.", at = { 2997, 3440, 0 } },
    { text = "Buy every dwarven blueprint: 295 Dwarven Currency in all.", all = all(2742, 1) },
    { text = "Buy every cave goblin blueprint: 240 Goblin Currency in all.", all = all(2742, 2) },
  },
}

G[2709] = {
  tip = "The recipes can also be bought on the Grand Exchange.",
  steps = {
    { text = "Excavate at the Orthen dig site for recipe fragments. Each recipe has four, and they drop in order." },
    { text = "Put the fragments together and read each of the five recipes below." },
  },
}

G[2765] = {
  tip = "130,000 produce points in all. Six or so livid plants can cover it, at 10,000 to 40,000 points each.",
  steps = {
    { text = "Switch to the Lunar spellbook and help Pauline Polaris at Livid Farm on Lunar Isle.", at = { 2111, 3942, 0 } },
    { text = "Or do one of Pauline's medium farming requests at Manor Farm to be able to buy livid plants there." },
    {
      text = "Unlock the eleven spells in order from the farm's rewards.",
      show = { { "Spells unlocked", "LUNARFM_SPELLS_UNLOCKED" } },
      when = { "LUNARFM_SPELLS_UNLOCKED", 11 },
    },
  },
}

G[2809] = {
  steps = {
    { text = "Buy the scroll of renewal from the Dungeoneering reward shop for 38,000 tokens.", at = { 3443, 3698, 0 } },
    { text = "Read it.", when = { "RAND_REWARD_RAPID_RENEWAL_PRAYER", 1 } },
  },
}

G[3266] = {
  tip = "Favour is given for each seed planted, so every tier you unlock speeds up the next.",
  steps = {
    { text = "Talk to Polletix in the Garden of Kharid if you have not yet, which opens Sydekix's shop.", at = { 3326, 3309, 0 } },
    { text = "Plant and harvest in the garden for Crux Eqal favour: 33,950 in all for the four tiers." },
    {
      text = "Buy Plant Power up to tier 4 from Sydekix.",
      at = { 3325, 3306, 0 },
      show = { { "Tier", "DESERT_FARM_MULTISEEDING_TIER_UNLOCKED" } },
      when = { "DESERT_FARM_MULTISEEDING_TIER_UNLOCKED", 4 },
    },
  },
}

G[3270] = {
  tip = "Plain whirligigs are quickest: crocodiles miss the higher ones more. Stacked scarabs count in full.",
  steps = {
    { text = "Catch whirligigs at Het's Oasis with a crocodile. While it chases one scarab, click up to three others to catch them at once." },
    { text = "Claim each upgrade from Dundee, at 250, 500, 1,000, 1,500, 2,500 and 3,000 scarabs.", at = { 3335, 3254, 0 } },
  },
}

G[2725] = {
  steps = {
    {
      text = "Catch 1,000 charm sprites with the yaktwee stick.",
      show = { { "Caught", "HUNTCHARM_STICKCOUNT" } },
      when = { "HUNTCHARM_STICKCOUNT", 1000 },
    },
  },
}

G[4929] = {
  tip = "The kind of pouch does not matter. Giant chinchompa pouches turned into scrolls need no banking. Scrolls themselves give nothing.",
  steps = {
    { text = "Make summoning pouches at an empowered obelisk until you have 5,000 Blessings of the Wolf. They are not spent.", at = { 4266, 3210, 0 } },
    { text = "Unlock everything in order from Pikkenflix, south of Wendlewick.", at = { 4273, 3213, 0 } },
  },
}

G[4939] = {
  tip = "With all four pools fed, algae is slower and rarer. Maya swaps noted raw tuna and lobster for the real thing.",
  steps = {
    { text = "Stock the Wendlewick pools: 10 raw lobsters, 10 raw swordfish, 8 raw sharks and 6 raw giant crayfish.", at = { 4074, 3294, 0 } },
    { text = "Fill all four food hatches, and take clams from the crate o' clams." },
    { text = "Pull the food dispenser controls, and use clams on any pool as soon as algae shows, until all four are full.", when = { "WENDLE_FISH_FARM_ALL_POOLS_FULL", 1 } },
  },
}

G[3429] = {
  steps = {
    { text = "Wear a brown apron, with no cosmetic override over your torso, and carry a moonstone, cut or uncut." },
    { text = "Talk to the Former Master Crafter in the City of Um.", at = { 1131, 1811, 1 }, when = { "NECRO_HUB_MASTER_CRAFTER_MOONSTONE_UNLOCKED", 1 } },
  },
}

G[2241] = {
  tip = "One lap of each course. The list below shows the ones left.",
  steps = {
    { text = "Brimhaven only counts when you tag the lit pillar and get a ticket.", all = all(2241, 3) },
    { text = "The Werewolf course only counts if you finish the death slide without falling.", all = all(2241, 11) },
    { text = "Dorgesh-Kaan only counts once you use both the agility route and the grapple route, for Turgall's two boiler parts.", all = all(2241, 14) },
    { text = "Run every other course below once. Gnome Stronghold and Barbarian Outpost each need the advanced course as well.", all = all(2241, { 1, 2 }, { 4, 10 }, { 12, 13 }, { 15, 16 }) },
  },
}

-- Combat and Slayer ----------------------------------------------------------------------------

G[3264] = {
  tip = "The chance of a challenge starts at 1 in 50 and grows by one with every Slayer task you finish, from any master. Cancelling a task resets it.",
  steps = {
    { text = "Ask the Raptor about his reward trophies and make sure special assignments are on.", at = { 3290, 3540, 0 } },
    { text = "Finish Slayer tasks and keep asking the Raptor for one until he offers a challenge." },
    { text = "Kill the undead around the fort. Risen ghosts count for three and armoured phantoms for four." },
    { text = "Collect the trophy from the Raptor and mount it in the Guardhouse. Do this three times: zombie, skeleton, then phantom (30, 50 and 90 Slayer)." },
  },
}

G[2115] = {
  steps = {
    { text = "After Fate of the Gods, go to the Pit in Freneskae, stand in the middle of the room and choose to replay the boss fight." },
    { text = "Hit all four nihil so that you are fighting every one, and only then kill them. Killing one early spoils the attempt.", when = { "TPR_NIHIL_TITLE_EARNED", 1 } },
  },
}

G[1843] = {
  tip = "Each dinosaur once is enough, and you do not have to stay the whole hour. Later ones need raw meat from earlier ones.",
  steps = {
    { text = "Get raw shark, sailfish and manta ray as bait. Hunt the arcane apoterrasaur, scimitops and bagrada rex (75 Hunter, 55 Slayer), and keep their meat.", all = all(1843, { 1, 3 }) },
    { text = "Spicati apoterrasaur (80 Hunter, 60 Slayer) with raw bagrada rex meat.", when = { "DINO_GAME_CREATURE_4_KILLS", 1 } },
    { text = "Asciatops (85, 65) with raw arcane apoterrasaur meat.", when = { "DINO_GAME_CREATURE_5_KILLS", 1 } },
    { text = "Corbicula rex (90, 70) with raw scimitops meat.", when = { "DINO_GAME_CREATURE_6_KILLS", 1 } },
    { text = "Oculi apoterrasaur (94, 74) with raw asciatops meat.", when = { "DINO_GAME_CREATURE_7_KILLS", 1 } },
    { text = "Malletops (95, 75) with raw corbicula rex meat.", when = { "DINO_GAME_CREATURE_8_KILLS", 1 } },
    { text = "Pavosaurus rex (96, 76) with raw spicati apoterrasaur meat.", when = { "DINO_GAME_CREATURE_9_KILLS", 1 } },
  },
}

G[2849] = {
  tip = "Airut only drop the pieces while you are on an airut Slayer task.",
  steps = {
    { text = "On an airut task, collect the five pieces: top, plate, headpiece, upper tusks and lower tusks." },
    { text = "Put them together. You do not need to be on task for this.", when = { "HOTM_CONSTRUCTED_TUSKA_MASK", 1 } },
  },
}

G[2850] = {
  tip = "The challenge costs Slayer points and can be started once a week.",
  steps = {
    { text = "Start Morvran's special challenge in the Iorwerth district of Prifddinas.", at = { 2194, 3327, 0 } },
    { text = "Kill each boss below once. The Giant Mole must be in hard mode.", all = all(2850, { 1, 13 }) },
  },
}

G[2023] = {
  tip = "Any difficulty and a trial run will do. It is a safe death, and the bank chest outside can be used mid-run.",
  steps = {
    { text = "Talk to Morvran in Prifddinas and start Rush of Blood (85 Slayer).", at = { 2194, 3327, 0 } },
    { text = "Clear wave 20, so that you reach 21. Bring two or three combat styles.", done = { any = true, { "ELFCITY_SLAYER_PERSONAL_BEST_BRONZE", 20 }, { "ELFCITY_SLAYER_PERSONAL_BEST_SILVER", 20 }, { "ELFCITY_SLAYER_PERSONAL_BEST_GOLD", 20 }, { "ELFCITY_SLAYER_PERSONAL_BEST_PLATINUM", 20 } } },
    { text = "Claim the Slayer lamp from Morvran.", at = { 2194, 3327, 0 }, when = { "ELFCITY_ME3_LAMP_SLAYER", 1 } },
  },
}

G[2854] = {
  tip = "A trial run counts, and any lower titles you are missing unlock with it.",
  steps = {
    { text = "Start Rush of Blood on platinum with Morvran in Prifddinas.", at = { 2194, 3327, 0 } },
    { text = "Clear wave 20 within the ten minutes. Only reaching it is not enough.", when = { "ELFCITY_SLAYER_TITLES", 4 } },
  },
}

G[3158] = {
  tip = "Hellhounds count as demons. Those and the lesser and greater demons in the Forinthry Dungeon are the easy ones.",
  steps = {
    {
      text = "Kill 144 demons in the Wilderness. The Chaos Elemental does not count.",
      show = { { "Killed", "WILDY_CHEEVO_DEMONS_SLAIN" } },
      when = { "WILDY_CHEEVO_DEMONS_SLAIN", 144 },
    },
  },
}

G[3611] = {
  steps = {
    { text = "Ensoul a spectral lens at a ritual site (80 Necromancy): 3 Elemental II, 2 Change II, 1 Change I and 6 basic ritual candles." },
    { text = "Attach it to a full slayer helmet. It then applies to every one you own." },
    { text = "Make a corrupted slayer helmet (2,500 Slayer points the first time) and put it on. If you were already wearing it, take it off and on again.", when = { "CHEEVO_SLAYER_UPGRADE_HELMET", 1 } },
  },
}

G[380] = {
  tip = "Needs The Elder Kiln, and the first entry costs a fire cape, so finish the Fight Cave first.",
  steps = {
    { text = "Go to the Fight Kiln in TzHaar City. The TokKul-Zo teleports there; from fairy ring BLP, run east through the city.", at = { 4743, 5173, 0 } },
    { text = "Beat every wave. Kill the TokHaar-Tok-Xil first in most waves, and stay a square away from TokHaar-Mej.", when = { "TZKILN_COMPLETED_FIGHT_KILN", 1 } },
  },
}

G[2090] = {
  steps = { { text = "Kill the Queen Black Dragon, in the Grotworm Lair, and take the first dragonkin journal she drops.", at = { 2993, 3238, 0 }, when = { "QBD2_JOURNAL1_AVAILABLE", 1 } } },
}

G[1744] = {
  tip = "2,000 boss kills in all, and every boss that counts for one counts for the rest.",
  steps = {
    { text = "Hub teleport: 10 boss kills.", when = { "PVM_HUB_TELEPORT_UNLOCKED", 1 } },
    { text = "Second attunable portal: 100.", when = { "PVM_HUB_PORTAL_2_UNLOCKED", 1 } },
    { text = "Altar of War: 200.", when = { "PVM_HUB_ALTAR_UNLOCKED", 1 } },
    { text = "Ability cooldown: 500.", when = { "PVM_HUB_ALTAR_UPGRADE_UNLOCKED", 1 } },
    { text = "War's Grimoire: 750.", when = { "PVM_HUB_BOOK_SWITCHER_UNLOCKED", 1 } },
    { text = "Adrenaline crystal: 1,000.", when = { "PVM_HUB_ADRENALINE_CRYSTAL_UNLOCKED", 1 } },
    { text = "Adrenaline potion cooldown: 2,000.", when = { "HERB_ADREN_COOLDOWN_UNLOCKED", 1 } },
  },
}

G[3403] = {
  tip = "Your allies recover fully after every wave, even if they fell.",
  steps = {
    { text = "Take the rowboat in the Grove at Fort Forinthry to Ungael.", at = { 3358, 3556, 0 } },
    { text = "Go up the path, through the Ruins Entrance and north to the Imposing Statue, and start standard mode.", at = { 2340, 4066, 0 } },
    { text = "Beat all 12 waves. The last is two undead giants.", when = { "QUEST_FORT_ZEMO_STANDARD_COMBAT_ACTIVITY_COMPLETED", 1 } },
  },
}

-- Necromancy -----------------------------------------------------------------------------------

G[3373] = {
  tip = "Do the communion rituals at the City of Um: they cannot be done on Ungael.",
  steps = { { text = "Perform each ritual below once.", at = { 1038, 1776, 1 } } },
}

G[3375] = {
  tip = "Ruination is not needed.",
  steps = { { text = "Unlock each prayer below from Selene in the City of Um.", at = { 1147, 1732, 1 } } },
}

G[3433] = {
  steps = {
    { text = "Finish Rune Mythos and Requiem for a Dragon, which unlock the incantation.", quests = { "QUEST_NECROMANCY_ORIGINS", "QUEST_VORKATH" } },
    { text = "Cast Ungael Teleport (5 spirit runes).", when = { "CHEEVO_NECROMANCY_TELEPORT_UNGAEL", 1 } },
  },
}

G[3434] = {
  tip = "The upgrade is a random chance on every ritual. Lost the ring? Diango has it.",
  steps = {
    { text = "Wear Zorgoth's ring and talk to the Archivist by the Ungael ritual site." },
    { text = "Keep it on and do rituals there until it becomes Zorgoth's soul ring.", when = { "QUEST_VORKATH_RING_ENSOULED", 1 } },
  },
}

-- Prifddinas -----------------------------------------------------------------------------------

G[2018] = {
  steps = {
    { text = "Trahaearn: get 100 corrupted ore from the Seren stones.", at = { 2221, 3301, 0 }, when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 0 } },
    { text = "Iorwerth: finish 8 dark beast tasks from Morvran.", at = { 2194, 3327, 0 }, when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 1 } },
    { text = "Cadarn: kill 1,000 Cadarn rangers or magi.", when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 2 } },
    { text = "Crwys: grow an elder tree in the Crwys district's patch and check its health.", at = { 2272, 3389, 0 }, when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 3 } },
    { text = "Amlodd: summon a light creature, use its Enlightenment scroll, then talk to Lord Amlodd.", at = { 2140, 3372, 0 }, when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 4 } },
    { text = "Ithell: craft 100 crystal flasks.", when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 5 } },
    { text = "Hefin: run 200 laps of the Hefin Agility Course. Diaries of the Clans fills up on the way.", at = { 2181, 3423, 0 }, when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 6 } },
    { text = "Meilyr: harvest 50 harmony moss from the harmony pillars.", at = { 2234, 3400, 0 }, when = { "ELFCITY_ALL_CLAN_TITLES", 1, bit = 7 } },
  },
}

G[2071] = {
  tip = "A page every 20 laps, in a random order, so 160 laps: about 1.9 hours at best. Shortcuts count.",
  steps = { { text = "Run the Hefin Agility Course in Prifddinas until the book has all eight pages.", at = { 2181, 3423, 0 } } },
}

G[2019] = {
  tip = "The third and fourth trees only become possible after two are checked and Glouron knows.",
  steps = {
    { text = "Plant a spirit tree at Brimhaven, and check its health when it is grown.", at = { 2802, 3203, 0 }, done = { { "FARMING_SPIRIT_TREE_VARBIT_3", 20, most = 20 } } },
    { text = "Do the same at Port Sarim.", at = { 3060, 3258, 0 }, done = { { "FARMING_SPIRIT_TREE_VARBIT_1", 20, most = 20 } } },
    { text = "Tell Glouron in Prifddinas.", at = { 2274, 3372, 0 } },
    { text = "Plant and check one on Etceteria.", at = { 2613, 3858, 0 }, done = { { "FARMING_SPIRIT_TREE_VARBIT_2", 20, most = 20 } } },
    { text = "Plant and check one at Manor Farm.", at = { 2659, 3383, 0 }, done = { { "FARMING_SPIRIT_TREE_VARBIT_4", 20, most = 20 } } },
    { text = "With all four grown, claim the Farming lamp from Glouron.", at = { 2274, 3372, 0 }, when = { "ELFCITY_ME3_LAMP_FARMING", 1 } },
  },
}

G[2021] = {
  tip = "Pick the cores up yourself: ones a legendary pet collects, or from the Hefin course, do not count. Have 75 Divination before claiming, since the lamp cannot be banked or replaced.",
  steps = {
    { text = "Cleanse 15 truthful shadow cores.", show = { { "Cleansed", "ELFCITY_AMLODD_CORES_COLLECTED1" } }, when = { "ELFCITY_AMLODD_CORES_COLLECTED1", 15 } },
    { text = "Cleanse 15 blissful shadow cores.", show = { { "Cleansed", "ELFCITY_AMLODD_CORES_COLLECTED2" } }, when = { "ELFCITY_AMLODD_CORES_COLLECTED2", 15 } },
    { text = "Cleanse 15 manifest shadow cores.", show = { { "Cleansed", "ELFCITY_AMLODD_CORES_COLLECTED3" } }, when = { "ELFCITY_AMLODD_CORES_COLLECTED3", 15 } },
    { text = "Claim the Divination lamp from Lord Amlodd.", at = { 2140, 3372, 0 }, when = { "ELFCITY_ME3_LAMP_DIVINATION", 1 } },
  },
}

G[2022] = {
  tip = "Implings caught before you could enter Prifddinas do not count. The ghost impling is not needed.",
  steps = {
    { text = "Talk to Daffyd in the Amlodd district first.", at = { 2131, 3383, 0 } },
    { text = "Hop worlds in the Gorajo resource dungeon in Prifddinas: implings are common there, and higher ones more so. No dragon or kingly.", at = { 2236, 3423, 0 }, all = all(2022, { 1, 12 }, 14, 16) },
    { text = "Get dragon and kingly implings in Puro-Puro. The Motherlode Maw can give any kind too.", all = all(2022, 13, 15) },
  },
}

G[2028] = {
  steps = {
    { text = "Talk to Lady Meilyr in Prifddinas, or no pages will appear.", at = { 2236, 3432, 0 } },
    { text = "Find one unreadable page in Daemonheim: any floor, best in hard mode. The rewards shop also sells them for 100,000 tokens. The first is always super melee." },
    { text = "Make a super melee potion yourself (81 Herblore)." },
    { text = "With it in your backpack, ask Lady Meilyr 'What can I do here?', then about the combination potion recipes.", at = { 2236, 3432, 0 }, when = { "ELFCITY_ME3_LAMP_MELEE", 1 } },
  },
}

G[2029] = {
  tip = "12,500,000 coins in all.",
  steps = {
    { text = "Talk to Lady Meilyr, then find all nine unreadable pages in Daemonheim, or buy them for 100,000 tokens each.", at = { 2236, 3432, 0 } },
    { text = "Buy every recipe below from the Recipe Shop, through Lady Meilyr or a harmony pillar farmer.", at = { 2236, 3432, 0 } },
  },
}

G[2030] = {
  tip = "These need no pages from Daemonheim.",
  steps = { { text = "Buy the three recipes below from the Recipe Shop, through Lady Meilyr or a harmony pillar farmer.", at = { 2236, 3432, 0 } } },
}

G[2036] = {
  tip = "The second rock of a skill is rarer right after the first, so switch skills in between. Rocks are likelier in a district with the Voice of Seren.",
  steps = {
    { text = "With 75 in every Prifddinas skill and Constitution (no boosts), talk to Auron Ithell in the Tower of Voices to start finding golden rocks.", at = { 2200, 3357, 0 } },
    { text = "Train until you have two golden rocks from every skill. The statue collection bag holds them." },
    { text = "Add them to the statue in pairs until it is finished.", at = { 2200, 3357, 0 }, when = { "ELFCITY_REPLICA_STATUE_STATE", 1 } },
  },
}

G[2037] = {
  tip = "You get a crystal seed back for each. Partly used weapons are refused: they must be at 100% charge.",
  steps = {
    { text = "Buy or make a crystal staff, orb, wand and ward. From seeds they take 1,875 harmonic dust in all." },
    { text = "Use them on Lady Ithell in Prifddinas, one at a time.", at = { 2176, 3345, 0 }, done = { { "ELFCITY_ME3_ITHELL_MAGIC_STAFF", 1 }, { "ELFCITY_ME3_ITHELL_MAGIC_WAND", 1 }, { "ELFCITY_ME3_ITHELL_MAGIC_ORB", 1 }, { "ELFCITY_ME3_ITHELL_MAGIC_SHIELD", 1 } } },
    { text = "Talk to her again and ask if there is anything else you can do, for the Magic lamp.", at = { 2176, 3345, 0 }, when = { "ELFCITY_ME3_LAMP_MAGIC", 1 } },
  },
}

G[2040] = {
  tip = "You do not need the 89 Mining the game lists: the crystal chest gives corrupted ore too.",
  steps = {
    { text = "Get 100 corrupted ore and smelt it in the Trahaearn furnace in Prifddinas.", done = { { "ELFCITY_ME3_LAMP_SMITHING", 101 } } },
    { text = "Claim the Smithing lamp from Lady Trahaearn.", at = { 2221, 3298, 0 }, when = { "ELFCITY_ME3_LAMP_SMITHING", 102 } },
  },
}

local function crystal(bit, text, x, z) return { text = text, at = x and { x, z, 0 }, when = { "ELFCITY_MEMORY_BITMASK", 1, bit = bit }, tick = true } end

G[2039] = {
  tip = "If one will not turn up, talk to Arianwyn: that puts lost crystals back. Tick off each as you get it. Plant a bush in Crwys and a fruit tree in Meilyr before you start.",
  steps = {
    crystal(0, "Iorwerth: in front of the closed house west of Morvran.", 2181, 3323),
    crystal(1, "Crwys: the south side of the house east of the elder tree patch.", 2278, 3384),
    crystal(2, "Trahaearn: inside the clan tower, by the herald.", 2228, 3310),
    crystal(3, "Cadarn: inside Haf's Battlestaves.", 2241, 3348),
    crystal(4, "Cadarn: pickpocket Arianwyn, near the herald.", 2263, 3337),
    crystal(5, "Iorwerth: ask Lord Iorwerth about his clan until he mentions the world gate. Needs Fate of the Gods.", 2186, 3284),
    crystal(6, "Trahaearn: the crate on the west side of the building south of the Seren stones.", 2217, 3292),
    crystal(7, "Crwys: grow any berry in the bush patch and check its health.", 2246, 3387),
    crystal(8, "Hefin: in the cathedral, south of the corrupted Seren stone.", 2191, 3443),
    crystal(9, "Ithell: in the harp building, south-west of the district.", 2136, 3332),
    crystal(10, "Amlodd: in Daffyd's house, at the north-west edge.", 2133, 3385),
    crystal(11, "Meilyr: in Lady Meilyr's house, in the north-east corner.", 2236, 3430),
    crystal(12, "Hefin: next to the serenity posts, use a Hefin Bow, Ward, Lotus or Crane from the agility course (77 Agility).", 2196, 3397),
    crystal(13, "Ithell: with 10 or more empty buckets, try to fill them at the sandpit.", 2142, 3334),
    crystal(14, "Amlodd: arrive by fairy ring, code DJS."),
    crystal(15, "Meilyr: with a grown fruit tree in the Meilyr patch, drink a perfect juju farming potion and harvest a harmony pillar (75 Farming).", 2234, 3400),
    { text = "Put all sixteen in the memoriam device in the Tower of Voices.", at = { 2200, 3357, 0 } },
  },
}

-- Freneskae and the gods' memories -------------------------------------------------------------

local function memo(n, text, x, z, level)
  return { text = text, at = { x, z, level or 0 }, when = { ("TPR_MEMO_CRYSTAL_Z%02d"):format(n), 1 }, tick = true }
end

G[2227] = {
  tip = "After Fate of the Gods. The order below goes from the entrance inwards, then out from the Sanctum. Tick off each as you get it.",
  steps = {
    memo(2, "From the entrance, jump down twice, take the right (south) branch and climb the cliff. It is a little way along, on the left.", 3993, 6246, 1),
    memo(1, "Back at the fork, take the left (north) branch over the rock formation. It is on the right, before the first healing point.", 3996, 6230),
    memo(4, "From the first healing point go north, over the stepping stones and up the cliff. Go east and down the drop.", 4020, 6261, 1),
    memo(5, "Up the same cliff, go east and north over the overhang and climb down. It is north, at a dead end.", 4005, 6308, 1),
    memo(9, "From the Approach's entrance, go west and north to a dead end.", 3937, 6261),
    memo(11, "In the Sanctum.", 4056, 6247),
    memo(8, "From the Sanctum into the Approach, go south and squeeze through the crevice to the east.", 4027, 6297),
    memo(7, "From the Sanctum into the Approach, go north over a rock formation, then west and north to a dead end.", 3981, 6315),
    memo(6, "Back out of that dead end, take the south branch, cross two rock formations and climb down. It is among the lava vents to the west.", 3936, 6286),
    memo(10, "In the Pit, on the left just before the exit doors.", 4058, 6329),
    memo(3, "In the Cradle.", 4264, 6245),
    memo(12, "In the Elder Halls, near the end of the south-east passage.", 4304, 6302),
    { text = "Use the memoriam device in the centre of the Sanctum, then search the storage to the east.", when = { "TPR_ZAROS_HELM_UNLOCKED", 1 } },
  },
}

G[2207] = {
  tip = "Lightning hits for 750 to 1,500 and speeds up as you go. Bring about 20 rocktails; tank armour helps. Leaving resets the count, but not crystals you have taken.",
  steps = {
    { text = "After Fate of the Gods, quick-dial the World Gate to Freneskae and go to the Sanctum." },
    { text = "Leave by the south opening into the Approach. Go north over the rock bridge across the lava fall." },
    { text = "Go west and south, climb the formation with black spikes, then west past the purple healing crystals and down the cliff." },
    { text = "Go east over the rock bridge to the four pillars.", at = { 3973, 6255, 1 } },
    { text = "Tag whichever pillar is active, 80 times in all (about 5 minutes), then take the four crystals from the stand in the east corner." },
    { text = "Use the memoriam device in the centre of the Sanctum, then search the alcove on the west side.", all = all(2207, { 1, 5 }) },
  },
}

G[2123] = {
  tip = "The first memory comes with the book. Chronicles only appear when you are close, so follow every path to its end.",
  steps = {
    { text = "After The Mighty Fall, take the green portal east of Goblin Village (north of Falador) to Yu'biusk." },
    { text = "Catch one in the troll camp east of the entrance, and one on the path south-west of it." },
    { text = "One is on the path to Zarador, and one in the ogre camp east of him." },
    { text = "Climb the ladder south of Zarador: one in Graardor's camp to the south-west, one in his 'secret weapon' camp to the east, one near the ladder, and one on the plateau south of the cyclopes." },
    { text = "Back down: one in Bork's camp, one in your own camp to the west, and one under the bridge north of it." },
    { text = "The last two are in the north and south of the goblin camp." },
  },
}

local function engram(n, text, x, z, level)
  return { text = text, at = x and { x, z, level or 0 }, when = { ("HOG_ECHO_%d_PROGRESS"):format(n), 1 }, tick = true }
end

G[2541] = {
  tip = "Charging costs memory strands and divine energy. The energy can be bought, and you do not need the level for it.",
  steps = {
    engram(1, "At the Memorial to Guthix (north-west of the Eagles' Peak lodestone), talk to Orla Fairweather. She gives you the Naragi engram and 80 strands: charge it with 500 pale energy and finish her tutorial.", 2289, 3554),
    engram(5, "World Gate: by the rocks north-east of the World Gate.", 2376, 3374),
    engram(6, "Druid: on the ground by the Altar of Guthix, north-east of Taverley.", 2923, 3480),
    engram(7, "Stone of Jas: in the Gamers' Grotto east of Falador, through the south purple portal, on a shelf on the north wall.", 1699, 5606),
    engram(12, "Balance Elemental: on the centre standing stone, just east of the Gamers' Grotto.", 3038, 3399),
    engram(8, "Sheep: on the table in Fred the Farmer's house, north of Lumbridge.", 3203, 3292),
    engram(11, "Guardians of Guthix: south of Juna, at the Tears of Guthix.", 3242, 9499, 2),
    engram(3, "Fairy: under the mushrooms by the sandpit in Zanaris, east of the wheat field.", 2438, 4444),
    engram(4, "Gnome: the south central dead end of the maze at Tree Gnome Village.", 2530, 3148),
    engram(9, "Time: under a bush on the south side of Glarial's tombstone, north-west of the Fishing Guild.", 2555, 3440),
    engram(2, "Elder Sword: on a barrel at the south-east end of the Void Knights' Outpost. Sail from Port Sarim.", 2676, 2648),
    engram(10, "Sword of Edicts: by the sword in the Wilderness Crater. Telegrab does not work.", 3144, 3710),
    { text = "Charge each engram (check it, then follow the dialogue) and hand them all to Orla Fairweather.", at = { 2289, 3554, 0 } },
  },
}

G[2543] = {
  tip = "Memories move every 24 seconds, so follow them. Boosts can unlock the higher bots.",
  steps = {
    { text = "Talk to the Archivist in the Hall of Memories (70 Divination) for jars and a memory-storage bot.", at = { 2204, 9104, 0 } },
    {
      text = "Fill the memory-storage bots he gives you, one after another: Aagi, Seren, Juna, the Edicts and Cres.",
      show = { { "Stage (6 is done)", "DIVCHAMBER_RECOVERY_PROGRESS" } },
      when = { "DIVCHAMBER_RECOVERY_PROGRESS", 6 },
    },
  },
}

-- Quest follow-ups -----------------------------------------------------------------------------

G[2761] = {
  steps = {
    { text = "Go to Kethsi and run round the agility course. At the end, slide down the platform, go down the stairs and through the door (the Kethsian key opens it)." },
    { text = "Search the bookcase in the south-east corner for the tune bane scroll, and read it.", when = { "MAH5_LEARNT_TUNESPELL", 1 } },
  },
}

G[2142] = {
  steps = {
    { text = "After Carnillean Rising, climb down the ladder in the Carnillean Mansion. The Battlefield of Khazard spirit tree is close by.", at = { 2570, 3271, 0 } },
    { text = "Talk to Claus the chef and choose 'I'll bear it in mind'.", at = { 2566, 9670, 0 } },
    { text = "Enter the ominous portal and the passage to the south, kill the cave wolf matriarch and take her skull." },
    { text = "Leave to the south-west and give the skull to Claus.", at = { 2566, 9670, 0 }, when = { "CARNI", 110 } },
  },
}

G[2149] = {
  tip = "Turn run off and 'The Guns' never tires. In the last three hunts the wind turns your camera: face north again.",
  steps = {
    { text = "Talk to Jones outside the bank in the Fishing Guild.", at = { 2590, 3420, 0 } },
    { text = "Hunt the Thalassus ten times after the quest. The wrecks never move, so mark each one on a map. You may make 4 mistakes at first, but only 2 in the last hunt.", when = { "DEADLY_EXTRA_HUNTS", 11 } },
  },
}

G[2191] = {
  steps = { { text = "After River of Blood and the In Memory of the Myreque miniquest, talk to Veliaf Hurtz.", when = { "MYQ7_CASTLE_DRAKAN_VELIAF_VIS", 1 } } },
}

G[277] = {
  tip = "Needs What's Mine is Yours first. Boosts do not work, and Doric's items must be smithed while you are on the task. If the stairs in the hut are missing, turn textures off and on again.",
  steps = {
    { text = "Do Doric's eight tasks, one after the other, in the hut north of Falador. 70 Smithing.", at = { 2959, 3439, 0 } },
    { text = "Do Boric's three tasks, down the stairs in the same hut. 60 Mining." },
  },
}

G[299] = {
  tip = "The full version only plays if you have its extra levels, and it must be finished 100%. A failed one can be replayed.",
  steps = {
    { text = "Talk to Skaldrun at Daemonheim. You cannot be in a Dungeoneering party or have an overload running.", at = { 3429, 3701, 0 } },
    { text = "Finish the unabridged version of each saga below, with every secondary objective. Logging out keeps you at the last key door you opened." },
  },
}

G[2175] = {
  tip = "198 kudos in all. The information clerk in the museum tells you what is left.",
  steps = {
    { text = "Ask the information clerk what you are missing.", at = { 3253, 3454, 0 }, show = { { "Kudos", "VM_KUDOS" } } },
    { text = "Answer the natural history quiz in the basement (28), and clean finds (50)." },
    { text = "Tell Historian Minas upstairs about your quests (95).", at = { 3264, 3455, 1 } },
    { text = "Finish the statue of Dahmaroc once (10).", at = { 3254, 3445, 0 } },
    { text = "Ask Mr Mordaut about Dragonkin (15). He wants A Tail of Two Cats and Ritual of the Mahjarrat, a King Black Dragon kill and a Queen Black Dragon kill.", when = { "VM_KUDOS", 198 } },
  },
}

-- Minigames, ports and clues -------------------------------------------------------------------

G[332] = {
  tip = "The scan reaches about 20 squares, and 30 after ten penguins. 'Hint' tells you which area a spy is in.",
  steps = {
    { text = "Claim a penguin spy device from Larry or Chuck.", at = { 2592, 3264, 0 } },
    { text = "Spot 40 penguin spies. They count over any number of weeks, and the device upgrades itself.", when = { "PENG_SPY_DEVICE_ZAP_FUNCTION_UNLOCKED", 1 } },
  },
}

G[370] = {
  tip = "Every game starts at half past the hour.",
  steps = {
    { text = "Find the next game from the portal at Nyriki and Mieliki's house, directly south of the Gnome Stronghold's agility course. It also teleports you there, three times a day.", at = { 2486, 3398, 1 } },
    { text = "Climb down the hole and score 1,111 in one session.", when = { "BIGCHINCHOMPA_HASSCOREDHIGHLY", 1 } },
  },
}

G[409] = {
  tip = "Needs 90 in any one of Agility, Construction, Cooking, Divination, Dungeoneering, Fishing, Herblore, Hunter, Prayer, Runecrafting, Slayer or Thieving.",
  steps = { { text = "Go to your player-owned port and follow its tutorial to the end.", when = { "POP_TUTORIAL_PROGRESS", 63 } } },
}

G[413] = {
  tip = "One storyline is enough here. The Master Quest Cape needs one too.",
  steps = {
    { text = "Pick a trio and finish the story voyages of its three adventurers. Quin: Whaler, Assassin, Occultist. Hyu-Ji: Convict, Biologist, Missionary." },
    { text = "Eastern Curiosities: Chef, Trapper, Architect. Guardians of the World: Tengu, Memory, Exile." },
    { text = "Keep at least two of the three in port, so the trio's own voyages appear, and finish the last three of those." },
  },
}

G[422] = {
  steps = {
    { text = "In port management, choose the reefwalker's cape scroll." },
    {
      text = "Send ships on the special scroll voyages when they turn up. Four must succeed.",
      show = { { "Pieces", "POP_SCROLL_29_PIECES" } },
      when = { "POP_SCROLL_29_PIECES", 4 },
    },
  },
}

G[423] = {
  tip = "A lockbox skipping ticket does not count.",
  steps = { { text = "Solve a lockbox from a clue scroll yourself.", when = { "CHEEVO_MINIGAME_CLUES_LIGHTSOUT", 1 } } },
}

G[431] = {
  tip = "A tower skipping ticket does not count.",
  steps = { { text = "Solve a towers puzzle from a master clue scroll yourself.", when = { "CHEEVO_MINIGAME_CLUES_SKYSCRAPERS", 1 } } },
}

-- Anachronia and the Arc -----------------------------------------------------------------------

G[1841] = {
  tip = "About 540 hours of building in all, and it runs while you do other things. Start early.",
  steps = {
    { text = "Finish the base camp tutorial, which gives the first Town Hall.", when = { "DINO_BASE_CAMP_BUILDING_TIER_TOWNHALL", 1 } },
    { text = "Build the Storehouse and Sleeping Quarters to tier 1, then the Town Hall to tier 2 (20,000 each of wood, vines and stone).", when = { "DINO_BASE_CAMP_BUILDING_TIER_TOWNHALL", 2 } },
    { text = "Take the Storehouse and Sleeping Quarters to tier 2, then the Town Hall to tier 3 (70,000 each of wood, vines and stone).", when = { "DINO_BASE_CAMP_BUILDING_TIER_TOWNHALL", 3 } },
  },
}

G[1844] = {
  tip = "Any one totem will do. Crystal only needs 30 Agility; most others need Slayer or Hunter as well.",
  steps = { { text = "Put together a full totem and place it on Anachronia.", when = { "DINO_TOTEM_RITUAL_COMPLETED", 1 } } },
}

G[1923] = {
  tip = "100 ancestral energy in all. Needs 90 Divination, which can be boosted.",
  steps = {
    { text = "On the eastern of The Islands That Once Were Turtles, charge the portal by the old fortress. It is free.", at = { 4235, 1768, 0 } },
    { text = "Go through, and charge the portal on the west side of the middle island (50 ancestral energy).", at = { 4174, 1811, 0 } },
    { text = "Go through, and charge the portal to Waiko in the north-west of the western island (50 ancestral energy).", at = { 4075, 1789, 0 }, when = { "ELR1_REWARD_TORTLE_PORTAL_UNLOCKED", 3 } },
  },
}

G[1946] = {
  tip = "7,750 chimes and 5 taijitu in all.",
  steps = { { text = "Buy from the Waiko reward shop: grill (500), campfire (500), deposit box (750), arc journal teletabs (1,000), and the crystal tool siphon blueprint (5,000 and 5 taijitu).", at = { 3811, 1952, 0 } } },
}

G[1944] = {
  tip = "17,000 chimes and 16 taijitu in all.",
  steps = {
    { text = "Buy contracts per day (2,500 and 2 taijitu) and commodity sells per day (1,500 and 1) from the Waiko reward shop.", at = { 3811, 1952, 0 }, all = all(1944, 1, 3) },
    { text = "Buy supplies cap (2,000 and 2), supplies cost (3,000 and 3) and commodity sell price (8,000 and 8).", at = { 3811, 1952, 0 }, all = all(1944, 2, 4, 5) },
  },
}

return G
