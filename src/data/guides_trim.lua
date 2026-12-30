-- Trimmed comp cape walkthroughs, written from the RuneScape Wiki's achievement pages. Format: see src/guides.lua.
-- Requirements that are only a set of other achievements have none: "Show parts" lists those.
local all = require("src/data/guide_forms").all
local G = {}

local MORVRAN, WAIKO_SHOP, FISH_FARM = { 2194, 3327, 0 }, { 3811, 1952, 0 }, { 4074, 3294, 0 }

-- Shops and unlocks ---------------------------------------------------------------------------

---One purchase from Boni's reward shop at Waiko.
local function waiko(what, chimes, taijitu, var)
  return { text = ("Buy the %s from the Waiko reward shop (%s chimes and %d taijitu)."):format(what, chimes, taijitu), at = WAIKO_SHOP, when = { var, 1 } }
end

G[1922] = { steps = { waiko("energy-gathering scrimshaw scroll", "5,000", 5, "ELR2_REWARD_SCRIMSHAW_ENERGYGATHERING") } }
G[1929] = { steps = { waiko("memory-crushing scrimshaw scroll", "5,000", 5, "ELR2_REWARD_SCRIMSHAW_MEMORYCRUSHING") } }
G[1926] = { steps = { waiko("bonecrusher upgrade", "25,000", 25, "ELR2_BONECRUSHER_UPGRADE_UNLOCKED") } }
G[1933] = { steps = { waiko("Death Lotus boots scroll", "2,500", 3, "ELR2_REWARD_BOOTS_RANGED"), waiko("Death Lotus gloves scroll", "2,500", 3, "ELR2_REWARD_GLOVES_RANGED") } }
G[1934] = { steps = { waiko("seasinger boots scroll", "2,500", 3, "ELR2_REWARD_BOOTS_MAGIC"), waiko("seasinger gloves scroll", "2,500", 3, "ELR2_REWARD_GLOVES_MAGIC") } }
G[1935] = { steps = { waiko("superior tetsu kogake scroll", "2,500", 3, "ELR2_REWARD_BOOTS_MELEE"), waiko("superior tetsu kote scroll", "2,500", 3, "ELR2_REWARD_GLOVES_MELEE") } }

G[3219] = {
  tip = "193,950 Crux Eqal favour in all.",
  steps = {
    { text = "Buy Plant Power up to tier 4 from Sydekix in the Garden of Kharid (33,950 for tier 4).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_MULTISEEDING_TIER_UNLOCKED", 4 } },
    { text = "Buy Speedy Growth (25,000).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_HERB_GROWTH_UNLOCKED", 1 } },
    { text = "Buy Bountiful Harvest (15,000).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_BONUS_PRODUCE_UNLOCKED", 1 } },
    { text = "Buy Quick-cense (30,000).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_FAST_INCENSE_CREATION_UNLOCKED", 1 } },
    { text = "Buy Makes-cense (30,000).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_INCENSE_CREATION_BONUS", 1 } },
    { text = "Buy Buckets All the Way Down (10,000).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_BUCKETLESS_COMPOST_UNLOCKED", 1 } },
    { text = "Buy Honorary Druid (50,000).", at = { 3325, 3306, 0 }, when = { "DESERT_FARM_TITLE_UNLOCKED", 1 } },
  },
}

G[1778] = {
  tip = "The loot beams and the bonfire booster can be paid for with Slayer points instead of Reaper points. The ring of death upgrade is not needed.",
  steps = {
    { text = "Buy the Book of Death from Death in his office (500 Reaper points).", when = { "BSLAY_DEATH_BOOK", 1 } },
    { text = "Buy Reaper's choice (250 Reaper points).", when = { "BSLAY_REAPER_CHOICE", 1 } },
    { text = "Buy the Reaper Scroll (250 Reaper points).", when = { "BSLAY_SLAYER_SCROLL", 1 } },
    { text = "Buy Death's Support (250 Reaper points).", when = { "BSLAY_DEATHS_SUPPORT", 1 } },
    { text = "Buy the bonfire booster (250 Reaper or 2,500 Slayer points).", when = { "BSLAY_BONFIRE_BOOST", 1 } },
    { text = "Buy the rainbow loot beam (75 Reaper or 750 Slayer points).", when = { "BSLAY_ALT_LOOTBEAM", 1 } },
    { text = "Buy the grave loot beam (75 Reaper or 750 Slayer points).", when = { "BSLAY_GRAVESTONE_LOOTBEAM", 1 } },
  },
}

G[2853] = {
  tip = "1,900 Slayer points in all, spent at any Slayer Master's reward shop.",
  steps = {
    { text = "Learn to fletch broad arrows and bolts (300).", when = { "SMKI_MISSILE_MAKE", 1 } },
    { text = "Learn to craft rings of slaying (300).", when = { "SMKI_RING_MAKE", 1 } },
    { text = "Learn to craft Slayer helmets (400).", when = { "SMKI_HEAD_MAKE", 1 } },
    { text = "Learn to deliver killing blows quicker (400).", when = { "SMKI_AUTOSMASH_GARGOYLE", 1 } },
    { text = "Learn to fuse rings onto Slayer helmets (500).", when = { "NJSLAY_BOUGHT_FUSED", 1 } },
  },
}

G[2851] = {
  tip = "Every Slayer Master lists this, but only Morvran sells it, and only after Plague's End.",
  steps = { { text = "Buy the ferocious ring upgrade from Morvran's Slayer rewards in Prifddinas.", at = MORVRAN, when = { "ELFCITY_FERO_RING_UPGRADED", 1 } } },
}

G[4062] = {
  tip = "The Sunken Pyramid needs 99 Slayer and part of The Jack of Spades.",
  steps = {
    { text = "Buy the fourth room of the Slayer dungeon from the Slayer Rewards shop (3,000 Slayer points), then go into it.", when = { "SLAYER_POD_FOURTH_ROOM_PURCHASED", 1 } },
  },
}

G[2569] = {
  tip = "180,000 Dungeoneering tokens in all. The scroll of gathering is not needed.",
  steps = {
    { text = "Buy each scroll below from the rewards trader at Daemonheim: life (10,000), quick teleportation (50,000), and cleansing, proficiency, efficiency, restoration, dexterity and the wild card (20,000 each).", at = { 3443, 3698, 0 } },
  },
}

G[3621] = {
  tip = "28,000 stardust in all. The Honed perk can double a drop. Take the Furnace perk off, or use your tool belt pickaxe: it burns up stardust.",
  steps = {
    { text = "Buy portable telescope 1 from Wizard Rosalina, upstairs in the Wizards' Tower (2,500).", at = { 3104, 3143, 2 }, when = { "STAR_TELESCOPE_TIER_UNLOCKED", 1 } },
    { text = "Buy portable telescope 2 (5,000).", at = { 3104, 3143, 2 }, when = { "STAR_TELESCOPE_TIER_UNLOCKED", 2 } },
    { text = "Buy portable telescope 3 (7,500).", at = { 3104, 3143, 2 }, when = { "STAR_TELESCOPE_TIER_UNLOCKED", 3 } },
    { text = "Buy the Stargazer title (3,000).", at = { 3104, 3143, 2 }, when = { "STAR_STARGAZER_TITLE_UNLOCKED", 1 } },
    { text = "Buy the star sprite pet (10,000).", at = { 3104, 3143, 2 }, when = { "STAR_SPRITE_PET_UNLOCKED", 1 } },
  },
}

G[428] = {
  tip = "4,950 Treasure Trail points in all.",
  steps = {
    { text = "Buy the globetrotter jacket from Zaida, south-west of the Grand Exchange (1,500).", at = { 3127, 3460, 0 }, when = { "TRAIL_OUTFIT_TORSO_OWNED", 1 } },
    { text = "Buy the backpack (1,200).", at = { 3127, 3460, 0 }, when = { "TRAIL_OUTFIT_CAPE_OWNED", 1 } },
    { text = "Buy the shorts (1,000).", at = { 3127, 3460, 0 }, when = { "TRAIL_OUTFIT_LEGS_OWNED", 1 } },
    { text = "Buy the arm guards (750).", at = { 3127, 3460, 0 }, when = { "TRAIL_OUTFIT_GLOVES_OWNED", 1 } },
    { text = "Buy the boots (500).", at = { 3127, 3460, 0 }, when = { "TRAIL_OUTFIT_BOOTS_OWNED", 1 } },
  },
}

G[3268] = {
  tip = "This is for building them all, not filling them. Each takes 4 planks and 10 nails of one type. Visible Construction boosts work.",
  steps = {
    { text = "Get the list of hidey-holes from the noticeboard by Zaida, south-west of the Grand Exchange.", at = { 3127, 3460, 0 } },
    { text = "Build the 25 easy ones (27 Construction, 100 planks)." },
    { text = "Build the 13 medium ones (42 Construction, 52 oak planks)." },
    { text = "Build the 9 hard ones (55 Construction, 36 teak planks)." },
    { text = "Build the 11 master ones (88 Construction, 44 mahogany planks and 11 gold leaves).", when = { "TRAIL17_HIDEY_HOLES_BUILT", 1 } },
  },
}

G[445] = {
  tip = "Needs One Small Favour, Dwarf Cannon, The Path of Glouphrie, Succession, A Fairy Tale III, Lost Her Marbles and part of Legacy of Seergaze. Highest skills: 95 Archaeology, and 80 Crafting, Divination and Smithing.",
  steps = {
    { text = "Look through your tool belt for the empty slots, and add every tool you can buy or make." },
    { text = "Buy the bonecrusher, charming imp and advanced gold accumulator from the Dungeoneering rewards trader (1,650,000 tokens).", at = { 3443, 3698, 0 } },
    { text = "Unlock the Slayer section of the belt from a Slayer Master (2,500 Slayer points)." },
    { text = "Buy the master thief's lockpick and stethoscope from Dodgy Derek (2,500 pilfer points each)." },
    { text = "Add everything to the belt.", when = { "SLAYERBELT_TOOL_TITLE", 1 } },
  },
}

G[259] = {
  tip = "Needs The Feud. Opening the small casket is not enough.",
  steps = {
    { text = "Talk to Ali Morrisane in Al Kharid about the rune trade.", at = { 3303, 3211, 0 } },
    { text = "Talk to Aubury in Varrock about a rune deal, then go back to Ali.", done = { { "ROGUETRADER_RUNES", 3 } } },
    { text = "Work through the locks on the rune caskets until you open a large casket.", at = { 3303, 3211, 0 }, when = { "ROGUETRADER_RUNES", 5 } },
  },
}

G[2766] = {
  steps = {
    { text = "Buy a Mazcab teleport codex from the Armoursmith on Mazcab (2,000 teci)." },
    { text = "Read it to learn the spell.", when = { "RAID1_TELEPORT_SPELL_UNLOCKED", 1 } },
  },
}

-- Skilling ------------------------------------------------------------------------------------

G[2240] = {
  tip = "250 laps each. An agile outfit enhancer halves that.",
  steps = {
    { text = "Run the advanced Gnome Stronghold course (85 Agility) for the agile legs. A lap where you fail the signpost run does not count.", at = { 2480, 3427, 0 }, when = { "GNOMEASSAULT_AGILE_GNOMEREWARD", 1 } },
    { text = "Run the advanced Barbarian Outpost course (90 Agility) for the agile top. Only laps without a fail count.", at = { 2543, 3558, 0 }, when = { "BARBASSAULT_AGILE_BARBREWARD", 1 } },
  },
}

---A canoe station and the planks it takes.
local function canoe(where, level, planks, x, z, var)
  return { text = ("Repair the canoe station %s: 6 %s planks and 20 steel nails (%d Construction)."):format(where, planks, level), at = { x, z, 0 }, when = { var, 1 } }
end

G[4917] = {
  tip = "In all: 18 willow, 6 maple, 6 yew and 6 magic planks, and 120 steel nails. Better planks or nails do not work; a plank box does.",
  steps = {
    canoe("west of the Burnt Lobster Tavern", 20, "willow", 4187, 3296, "HAVENHYTHE_BOAT_STATION_WENDLEWICK_WEST_STATE"),
    canoe("north of the Blighted Cave", 20, "willow", 4354, 3352, "HAVENHYTHE_BOAT_STATION_WENDLEWICK_EAST_STATE"),
    canoe("west of the Deserted Mine", 20, "willow", 4304, 3145, "HAVENHYTHE_BOAT_STATION_WENDLEWICK_SOUTHEAST_STATE"),
    canoe("east of Amberfell", 40, "maple", 4467, 3372, "HAVENHYTHE_BOAT_STATION_AMBERFELL_EAST_STATE"),
    canoe("south-east of Heathervein", 70, "yew", 4603, 3432, -62025),
    canoe("north-west of Linbog Village", 80, "magic", 4590, 3284, -62026),
  },
}

---250 of one fish from the Wendlewick pools.
local function pool(fish, level, var)
  return {
    tip = "Fish eaten up by a shark outfit do not count.",
    steps = { { text = ("Stock and feed the %s pool at the Wendlewick fish farm and catch 250 (%d Fishing)."):format(fish, level), at = FISH_FARM, when = { var, 250 }, show = { { "Caught", var } } } },
  }
end

G[4941] = pool("swordfish", 50, "WENDLE_FISH_FARM_SWORDFISH_CAUGHT")
G[4942] = pool("shark", 70, "WENDLE_FISH_FARM_SHARK_CAUGHT")
G[4943] = pool("giant crayfish", 80, "WENDLE_FISH_FARM_GIANT_CRAYFISH_CAUGHT")

G[5091] = {
  tip = "Needs part of Heralds of Crimson. Only the first layer has to break: you do not have to empty the rock.",
  steps = {
    { text = "Talk to Azur on the lowest level of the Exalted Quarry, south of Heathervein.", at = { 4556, 3429, 0 } },
    { text = "Crack every rock below: essence veins (65 Mining), essence deposits (85) and large essence deposits (105)." },
  },
}

G[5090] = {
  tip = "Needs Heralds of Crimson. Uncracked rocks give the legs, so use a weak pickaxe (bronze on veins, mithril on deposits, orikalkum on large deposits) and do not re-click. Once it cracks, empty it with your best one. About 10 to 12 legs an hour.",
  steps = {
    { text = "Mine colossal legs in the Exalted Quarry.", at = { 4556, 3429, 0 } },
    { text = "Exchange 100 of them with Azur.", at = { 4556, 3429, 0 }, when = { -62034, 100 }, show = { { "Handed in", -62034 } } },
  },
}

G[5094] = {
  tip = "The biggest totem needs 105 Woodcutting and 105 Fletching.",
  steps = {
    { text = "Talk to Mossteeth, by the totem deposit pile in Fenmoor, south of Linbog Village." },
    { text = "Chop petrified wood and fletch a toad totem.", at = { 4626, 3217, 0 }, when = { -62030, 1 } },
    { text = "Fletch a mollusc totem.", when = { -62031, 1 } },
    { text = "Fletch an elemental totem.", when = { -62032, 1 } },
  },
}

---500 full sets of one Elder God arrow.
local function anima(god, var)
  return { text = ("Imbue 500 sets of 15 dinarrows with resonant anima of %s."):format(god), when = { var, 1 } }
end

G[3285] = {
  tip = "Always imbue 15 at a time: smaller sets do not count. Each set also has a 1 in 1,000 chance to unlock the perk at once. A tier 3 Ranger's Workroom at Fort Forinthry shows your progress.",
  steps = {
    anima("Bik", "WISDOM_OF_ANIMA_UNLOCKED_BIK"),
    anima("Ful", "WISDOM_OF_ANIMA_UNLOCKED_FUL"),
    anima("Wen", "WISDOM_OF_ANIMA_UNLOCKED_WEN"),
    anima("Jas", "WISDOM_OF_ANIMA_UNLOCKED_JAS"),
  },
}

G[3274] = {
  tip = "159 blueprints. Some are bought or found instead of discovered, so check the ones still listed below early.",
  steps = { { text = "Discover every blueprint below at an inventor's workbench, such as the one in the Invention Guild.", at = { 2997, 3440, 0 } } },
}

G[2826] = {
  tip = "211,860 Runespan points in all; the last rank alone is 125,000.",
  steps = {
    {
      text = "Buy esteem from Wizard Finix, on top of the Wizards' Tower or inside the Runespan, up to rank 1.",
      at = { 3109, 3155, 3 },
      when = { "RCSIPHONXP_ESTEEM", 10 },
      show = { { "Ranks bought (of 10)", "RCSIPHONXP_ESTEEM" } },
    },
  },
}

G[2876] = {
  steps = { { text = "Earn respect at the Artisans' Workshop in Falador, and buy every piece of the Necturion, Invictum and Aetherium outfits from Egil.", at = { 3040, 3339, 0 } } },
}

G[3095] = {
  tip = "200 pieces of Het in all, found 1 or 2 at a time. Luck helps.",
  steps = {
    { text = "Collect 200 pieces of Het at Het's Oasis." },
    { text = "Cross the fallen palm north-west of the statue of Het and repair the head, arm, necklace and the finishing touches (50 pieces each).", at = { 3370, 3230, 0 }, when = { "DUEL_ARENA_REMOVAL_CHEEVO_HET_STATUE", 1 } },
  },
}

---An upgrade Dundee gives at a number of scarabs.
local function crocodile(what, scarabs, var)
  return { text = ("At %s scarabs, claim %s from Dundee."):format(scarabs, what), at = { 3335, 3254, 0 }, when = { "DUEL_ARENA_REMOVAL_REWARD_SHOP_" .. var, 1 } }
end

G[3099] = {
  tip = "The total counts up, and stacked scarabs count too. Catch plain whirligigs: the crocodile fails more on the higher ones. Click other scarabs while it is on its way to one.",
  steps = {
    crocodile("the catch rate", "250", "SUCCESS_CHANCE_UNLOCKED"),
    crocodile("double loot", "500", "DOUBLE_LOOT_UNLOCKED"),
    crocodile("flower saving", "1,000", "FLOWER_SAVING_UNLOCKED"),
    crocodile("the XP rate", "1,500", "XP_INCREASE_UNLOCKED"),
    crocodile("automatic looting", "2,500", "LOOT_PICKUP_UNLOCKED"),
    crocodile("bigger scarab stacks", "3,000", "STACK_INCREASE_UNLOCKED"),
    crocodile("the golden crocodile", "5,000", "COSMETIC_UNLOCKED"),
  },
}

G[3273] = {
  tip = "2,500,000 reputation. Farming Guild requests give 2,750 (easy), 5,500 (medium) or 13,750 (hard); most Farming actions add a little too.",
  steps = { { text = "Do Farming Guild requests at Manor Farm, and keep up your farm runs, to the top rank.", at = { 2646, 3357, 0 }, when = { "POF_MAX_REP_TITLE_UNLOCK", 1 } } },
}

G[2487] = {
  tip = "Three points more than Almost as Perky as a Prawn needs. You only have to earn them, not spend them.",
  steps = { { text = "Collect golden fish eggs, prawn balls and prawn crackers for the Prawnbroker in your aquarium. Balls and crackers give points at 1, 20, 100 and 200.", when = { "POH_AQUA_PRAWNPERK_POINTS", 3 } } },
}

-- Archaeology ---------------------------------------------------------------------------------

G[2300] = {
  tip = "1,039,500 chronotes in all.",
  steps = {
    { text = "Buy every permanent unlock from Ezreal at the Archaeology Guild: soil box, material storage, workbench storage, mattock precision, the auto-screener blueprint, both outfits and the extra relic loadout. What is left is listed below.", at = { 3320, 3382, 0 } },
  },
}

G[2256] = {
  tip = "Five of the six consultants: Dr Nabanik, Gee'ka, Zanik, Movario, Vanescula Drakan and Mr Mordaut. Intern Jimmy does not count.",
  steps = {
    { text = "Finish every mystery at five of the consultants' dig sites, then recruit each manager." },
    { text = "Send a team of five consultants on a research contract from the research notes at the Archaeology Guild.", at = { 3362, 3355, 0 }, when = { "CHEEVO_ARCHAEOLOGY_CONSULTANT_RESEARCH_TEAM", 1 } },
  },
}

G[1087] = { steps = { { text = "Restore the artefacts for each collection below and hand them to its collector." } } }

G[3272] = {
  steps = { { text = "Offer the relic for each power below at the mysterious monolith, at the Varrock Dig Site.", at = { 3360, 3380, 0 } } },
}

-- Anachronia ----------------------------------------------------------------------------------

---A totem and where its three pieces come from.
local function totem(name, var, pieces)
  return { text = ("Totem of %s: %s"):format(name, pieces), when = { "DINO_TOTEM_" .. var .. "_ALL_PIECES_OWNED", 7 } }
end

G[1839] = {
  tip = "Many pieces are random from the Agility course, Big Game Hunter and Slayer on Anachronia, so do these alongside. The Remototem is not needed here.",
  steps = {
    totem("Treasure", "CLUES", "top from Big Game Hunter, middle from the Agility course, base from pulling up 20 ancient zygomites."),
    totem("Navigation", "PORTS", "top from the rubble east of Laniakea, middle from pulling up 40 ancient zygomites, base from clearing an overgrown idol."),
    totem("Crystal", "ELVES", "top from the Agility course, middle from the rubble in the ruins north-east of the base camp, base from Herby Werby (200 points)."),
    totem("the Abyss", "TELE", "top from Herby Werby (200 points), middle from Big Game Hunter, base from the rubble by the northern building of the southern ruins."),
    totem("Vitality", "AURA", "top from pulling up all 60 ancient zygomites, middle from Slayer monsters on the island, base from the Agility course."),
    totem("Intimidation", "GWD1", "top from the rubble just north of the north-eastern ruins, middle from the Helping Laniakea miniquest, base from Slayer monsters on the island."),
    totem("Summoning", "LORE", "top from the Agility course, middle from Slayer monsters on the island, base from Big Game Hunter."),
  },
}

G[1840] = {
  steps = {
    { text = "Get the Remototem's base from the Desperate Measures quest." },
    { text = "Get the middle by mining on Anachronia (random)." },
    { text = "Get the top by selling animals at the Anachronia Dinosaur Farm (random)." },
    { text = "Build the remote totem access point in the base camp.", when = { "DINO_BASE_CAMP_BUILDING_TIER_TOTEM", 1 } },
  },
}

---A base camp building at its top tier.
local function camp(name, var, tier, note)
  return { text = ("%s the %s%s."):format(tier > 1 and "Fully upgrade" or "Build", name, note or ""), when = { "DINO_BASE_CAMP_BUILDING_TIER_" .. var, tier } }
end

G[1838] = {
  tip = "The town hall limits every other building, and sleeping quarters give more workers, so start with those. Workers keep gathering while you are logged out. Skills cannot be boosted. The remote totem is not needed here.",
  steps = {
    camp("town hall", "TOWNHALL", 3),
    camp("sleeping quarters", "SLEEPING_QUARTERS", 3),
    camp("storehouse", "STOREHOUSE", 3),
    camp("spa", "SPA", 3, " (needs essential oils)"),
    camp("hunter lodge", "HUNTER_LODGE", 3, " (needs reinforced dinosaur pelts)"),
    camp("slayer lodge", "SLAYER_LODGE", 3, " (needs dinosaur teeth)"),
    camp("player lodge", "PLAYER_LODGE", 3, " (needs dinosaur rib bones)"),
    camp("bank chest", "BANK_CHEST", 1),
    camp("lodestone", "LODESTONE", 1),
  },
}

-- Bosses and combat ---------------------------------------------------------------------------

G[3041] = {
  tip = "This is hard mode: deaths are not safe and you cannot teleport out.",
  steps = { { text = "Defeat the Arch-Glacor at 100% enrage or more, at the Glacor Front. It must be done solo.", at = { 1751, 1102, 0 }, when = { "EGWD_WEN_BOSS_HIGHEST_ENRAGE", 100 }, show = { { "Highest enrage", "EGWD_WEN_BOSS_HIGHEST_ENRAGE" } } } },
}

G[1411] = {
  tip = "At 100% the fight has a fifth phase that lower enrages do not.",
  steps = { { text = "Defeat Telos in the Heart of Gielinor at 100% enrage or more.", when = { "GWD2_SOLO_HIGHEST_ENRAGE", 100 }, show = { { "Highest enrage", "GWD2_SOLO_HIGHEST_ENRAGE" } } } },
}

G[1432] = {
  tip = "Your team can collect the pieces, but you must land the final blow yourself.",
  steps = {
    { text = "Fight Vorago in the Borehole, north of Falador.", at = { 2972, 3433, 0 } },
    { text = "Collect the three maul of omens pieces, in phases 1, 2 and 4." },
    { text = "Finish Vorago off with the maul in phase 5.", when = { "LRC2_BOSS_KILLED_BOSS", 1 } },
  },
}

G[1393] = {
  tip = "For one to four players. The brothers' positions change every day at 00:00.",
  steps = {
    { text = "Defeat all six brothers in Barrows: Rise of the Six.", at = { 3542, 3311, 0 } },
    { text = "Loot the chest, then get out of the tunnel before it collapses.", when = { "BARROWS2_DEFEATED_ENCOUNTER", 1 } },
  },
}

G[359] = {
  tip = "After Nomad's Elegy. All four phases are one fight, with no checkpoints. Rewards come once a week, resetting Wednesday 00:00.",
  steps = {
    { text = "Go into Death's office in Draynor Village and through Death's door." },
    { text = "Run north over the bridge and through the fortress door, and defeat the memory of Nomad." },
    { text = "Loot one of his bounty chests.", when = { "NOMEL_TRIM_REQ_CHECK", 1 } },
  },
}

G[3404] = {
  tip = "Standard mode must be beaten first. Hard mode enemies have 50% more health and hit 25% harder.",
  steps = {
    { text = "Take the rowboat in the Grove at Fort Forinthry to Ungael.", at = { 3358, 3556, 0 } },
    { text = "Start hard mode at the Imposing Statue and survive all 12 waves.", at = { 2340, 4066, 0 }, when = { "QUEST_FORT_ZEMO_HARD_COMBAT_ACTIVITY_COMPLETED", 1 } },
  },
}

G[3436] = {
  tip = "Needs part of the Osseous Rex quest. The keys drop from Osseous and can be bought.",
  steps = {
    { text = "Get three jail cell keys." },
    { text = "Free the baby bagrada rex, in the dungeon before the Rex Matriarchs.", when = { "REXKINGS_BAGRADA_REX_BABY_PET_UNLOCKED", 1 } },
    { text = "Free the baby corbicula rex.", when = { "REXKINGS_CORBICULA_REX_BABY_PET_UNLOCKED", 1 } },
    { text = "Free the baby pavosaurus rex.", when = { "REXKINGS_PAVOSAURUS_REX_BABY_PET_UNLOCKED", 1 } },
  },
}

---The nth battle commendation title.
local function commendation(n, title)
  return { text = ("Read a commendation for the %s title."):format(title), when = { "RAND_KALGERION_TITLES", n } }
end

G[2567] = {
  tip = "Kal'gerion demons drop the commendations, rarely, and you can only own one at a time. Each title also needs its Dungeoneering boss killed first; a commendation can wait in the bank until then.",
  steps = { commendation(1, "Bloodchiller"), commendation(2, "Riftsplitter"), commendation(3, "Pummeller"), commendation(4, "Thunderous"), commendation(5, "Warmonger") },
}

G[2855] = {
  tip = "Needs 99 Slayer. You do not have to be on task, unless the monster itself needs it. Every 20 souls add 1% Slayer XP, up to 5%.",
  steps = {
    { text = "Get the Slayer Codex from Faiza in the Sunken Pyramid. You need a ghostspeak amulet or cramulet, or the hard Morytania achievements." },
    { text = "Catch the soul of each monster below in an ushabti, and put it in the chest of souls or your Slayer dungeon." },
  },
}

G[320] = {
  tip = "Needs 33 quest points. Each scroll is a 1 in 5,000 drop from its race; a champion scroll enhancer adds 20% for 250 kills. Hunt in places with many of them, with a cannon or an Oldak coil.",
  steps = {
    { text = "Collect the 13 champion's scrolls and beat each champion below, in the basement of the Champions' Guild.", at = { 3187, 9766, 0 }, all = all(320, { 1, 10 }, { 12, 14 }) },
    { text = "After ten of them, beat the human champion, Leon d'Cour. He has no scroll.", at = { 3187, 9766, 0 }, when = { "CHAMPIONS_DEFEATED_OVERRIDE", 1, bit = 10 } },
    { text = "After all 13 and Leon, beat the gnome champion, Glophren.", at = { 3187, 9766, 0 }, when = { "CHAMPIONS_DEFEATED_OVERRIDE", 1, bit = 14 } },
  },
}

G[2139] = {
  tip = "After Big Chompy Bird Hunting. No need to pluck them, and jubblies count. A chompy bird enhancer doubles each kill. About 350 to 450 an hour with an Oldak coil.",
  steps = {
    { text = "Take ogre bellows from the chest in Rantz's cave. Drop them one at a time to take more, and leave 3 spaces for toads." },
    { text = "Equip an ogre bow with ogre or brutal arrows, and go north-west of fairy ring BKP, just south of Castle Wars." },
    { text = "Fill the bellows, inflate three toads by the pond, and drop them next to an active Oldak coil. Shoot any bird it cannot reach, up to 4,000 kills.", when = { "CBMULTI", 4000 }, show = { { "Chompies", "CBMULTI" } } },
  },
}

-- Minigames and diversions --------------------------------------------------------------------

G[2566] = {
  steps = { { text = "Finish every Dungeoneering floor below in hard mode, then claim the 'of Daemonheim' title." } },
}

G[2183] = {
  tip = "After Broken Home. You can do several at once. Peek through foggy doors and hurry through purple rooms; for the timed run, learn which way the next door is.",
  steps = {
    { text = "Replay the quest from Maria, at the mansion in Silvarea, without dying.", at = { 3360, 3481, 0 } },
    { text = "Replay it without dying, using at most one healing item.", at = { 3360, 3481, 0 } },
    { text = "Replay it in under 37 minutes.", at = { 3360, 3481, 0 }, when = { "HOUSE_DND_HARDMODE", 3 } },
  },
}

---The nth tackle box from Fish Flingers.
local function tackle(n, name)
  return { text = ("Buy the %s tackle box from the Fish Flingers fisherman outside the Fishing Guild."):format(name), at = { 2618, 3385, 0 }, when = { "FISHCOMP_REWARD_TACKLE_BOX_LEVEL", n } }
end

G[324] = {
  tip = "3,570 tokens and 500 medals from scratch. Your Fishing level makes no difference: find all six tackle combinations and help with the big fish to score well.",
  steps = { tackle(1, "beginner's"), tackle(2, "basic"), tackle(3, "standard"), tackle(4, "professional"), tackle(5, "champion's") },
}

G[322] = {
  tip = "Once a week. Each act gives one piece, chosen by your score: audience clothes up to 500, acrobat 501 to 1,000, clown 1,001 to 1,200, ringmaster from 1,201. The firemaker pieces need The Firemaker's Curse.",
  steps = { { text = "Find the week's ticket vendor and perform every act in the Big Top, until you have every piece below." } },
}

G[334] = {
  steps = {
    { text = "Claim a penguin spy device from Larry or Chuck.", at = { 2592, 3264, 0 } },
    { text = "Spy on 80 penguins in Penguin Hide and Seek, then adopt Sheldon.", when = { "PENG_SPY_SHELDON_PET_UNLOCKED", 1 } },
  },
}

G[2542] = {
  steps = { { text = "Fill the Memorial to Guthix with echoes and prestige it, three times.", at = { 2289, 3554, 0 }, when = { "HOG_OVERALL_PRESTIGE", 3 }, show = { { "Prestiges", "HOG_OVERALL_PRESTIGE" } } } },
}

G[2488] = {
  tip = "The first statue gives the plinth; each one after that gives one of the 30 replica pieces.",
  steps = {
    { text = "Collect pairs of strange rocks while skilling, and finish the statue of Dahmaroc in the Varrock Museum each time.", at = { 3254, 3445, 0 } },
    { text = "Add all 30 replica pieces to the statue in your house.", when = { "SKILLCAPE_DISTINCTION_COMPLETED_STATUE_ONCE", 1 } },
  },
}

G[2041] = {
  tip = "Needs 75 in every Prifddinas skill and Constitution. The second rock of a pair is rarer if your last rock came from the same skill, so switch skills.",
  steps = {
    { text = "Collect golden rocks in Prifddinas and finish the statue in the Tower of Voices 32 times.", at = { 2200, 3357, 0 }, when = { "ELFCITY_REPLICA_STATUE_STATE", 32 }, show = { { "Statues", "ELFCITY_REPLICA_STATUE_STATE" } } },
  },
}

G[1753] = {
  tip = "5,000 reputation. About 90 a day can be repeated, so start early. Unexpected Diplomacy adds 10%.",
  steps = {
    {
      text = "Every day on Mazcab, do the three tasks for Trinks (15 each) and the nine activities in the Nemi Forest (45 in all).",
      when = { "RAID1_GOEBIE_REP", 5000 },
      show = { { "Reputation", "RAID1_GOEBIE_REP" } },
    },
  },
}

---A title from one Prifddinas clan or character.
local function title(name, how, var, at)
  return { text = ("%s: %s"):format(name, how), at = at, when = { "ELFCITY_TITLE_" .. var, 1 } }
end

G[3271] = {
  tip = "The clan titles are the same tasks as the comp cape's clan titles. The rest can be done in any order.",
  steps = {
    title("of the Trahaearn", "mine 100 corrupted ore.", "TRAHAEARN", { 2221, 3301, 0 }),
    title("of the Iorwerth", "finish 8 dark beast tasks from Morvran.", "IORWERTH", MORVRAN),
    title("of the Cadarn", "defeat 1,000 Cadarn rangers or magi.", "CADARN"),
    title("of the Crwys", "grow an elder tree in the Crwys district's patch and check its health.", "CRWYS", { 2272, 3389, 0 }),
    title("of the Amlodd", "summon a light creature, use its Enlightenment scroll, then talk to Lord Amlodd.", "AMLODD", { 2140, 3372, 0 }),
    title("of the Ithell", "craft 100 crystal flasks.", "ITHELL"),
    title("of the Hefin", "run 200 laps of the Hefin Agility Course.", "HEFIN", { 2181, 3423, 0 }),
    title("of the Meilyr", "harvest 50 harmony moss from the harmony pillars.", "MEILYR", { 2234, 3400, 0 }),
    title("of Tarddiad", "talk to all 8 clan leaders about their clans.", "TARDDIAD"),
    title("the Elven", "buy all 8 elven clan capes.", "ELVEN"),
    title("Dark Elf", "wear the Iorwerth clan cape and talk to Seren in the Tower of Voices.", "DARKELF", { 2200, 3357, 0 }),
    title("Lord of the Wait", "wear the Hefin clan cape and rest at Seren in the Tower of Voices (90 Prayer).", "LORDOFTHEWAIT", { 2200, 3357, 0 }),
    title("the Mourner", "wear the full mourner outfit and talk to Lady Ithell.", "MOURNER", { 2176, 3345, 0 }),
    title("The Famous", "complete Morvran's Slayer challenge.", "FAMOUS", MORVRAN),
    title("of the Naragi", "plant a crystal acorn.", "NARAGI"),
    title("Lorehound", "collect all 16 numbered memoriam crystals, those on Freneskae and every page of The Voice of the Elders, and finish all quests. If it does not unlock, reset Dimension of Disaster and redo one of its subquests.", "LOREHOUND"),
    { text = "the Statuesque: finish the statue in the Tower of Voices 32 times.", at = { 2200, 3357, 0 }, when = { "ELFCITY_REPLICA_STATUE_STATE", 32 }, show = { { "Statues", "ELFCITY_REPLICA_STATUE_STATE" } } },
  },
}

G[3327] = {
  tip = "Needs Nomad's Elegy, the City of Um quests, and 101 Necromancy in the end: people arrive as your level rises. Each one below ticks off when met.",
  steps = {
    { text = "Talk to Selene in the shrine house (5 Necromancy) and to Frank in the town hall (10).", at = { 1147, 1732, 1 }, all = all(3327, 22, 23) },
    { text = "In The Last Call, use bones on Muncher and give Crunchy The Alms of Death (10 Necromancy). Talk to Zanik there too (33).", at = { 1130, 1777, 1 }, all = all(3327, 24, 25, 4) },
    { text = "After Kili Row, talk to Kili at the smithy (20 Necromancy).", at = { 1148, 1807, 1 }, all = all(3327, 1) },
    { text = "After Vessel of the Harbinger, give Dominique, east of the bank, any bonemeal, a century egg and a bucket of curdled milk (47 Necromancy).", at = { 1124, 1743, 1 }, all = all(3327, 26) },
    { text = "Talk to Zommy 'Brains' Walker in That Old Black Magic, then to the former master crafter west of the smithy (50 Necromancy).", at = { 1131, 1811, 1 }, all = all(3327, 12) },
    { text = "After Housing of Parliament, talk to Deryn at the owlery (54 Necromancy).", at = { 1158, 1844, 1 }, all = all(3327, 13) },
    { text = "Rent a boat from Ed (65 Necromancy) and meet Deano and Sammy on the lake.", at = { 1121, 1833, 1 }, all = all(3327, 2, 3) },
    { text = "Give Austin, north-west of the dark portal, a ghost impling jar (68 Necromancy). Thalmund sells one for 1,000 coins.", at = { 1143, 1836, 1 }, all = all(3327, 27) },
    { text = "In the owlery (75 Necromancy, While Guthix Sleeps), meet Turael, Ghommal, Duradel, Sloane and Cyrisus. Only one is there at a time: hop worlds to change who.", at = { 1161, 1845, 1 }, all = all(3327, { 5, 9 }) },
    { text = "Then meet Hazelmere there.", at = { 1161, 1845, 1 }, all = all(3327, 10) },
    { text = "Talk to Doctor Gehirn in the psychiatry clinic (77 Necromancy).", at = { 1150, 1772, 1 }, all = all(3327, 28) },
    { text = "Talk to the eight ghost rats (92 Necromancy): one on the roof of The Last Call, one by Dominique, one down the stairs south of the smithy, one at the boat house in the north, two by the former master crafter, one north-west of Austin and one west of the bank.", all = all(3327, { 14, 21 }) },
    { text = "After Alpha vs Omega, talk to Jack the ghost cat with a cramulet or catspeak amulet on (95 Necromancy). He wanders around the city.", all = all(3327, 11) },
    { text = "Talk to Mick Casey, in a house south of Kili and east of The Last Call (101 Necromancy).", at = { 1148, 1762, 1 }, all = all(3327, 29) },
  },
}

-- Player-owned ports --------------------------------------------------------------------------

G[408] = {
  steps = { { text = "Send voyages from your port to open each region, up to the Shield.", when = { "POP_EXPLORED", 4100000 }, show = { { "Distance", "POP_EXPLORED" } } } },
}

G[3267] = {
  tip = "Four pieces to a scroll, one from each successful scroll voyage. A voyage for a scroll you have finished is wasted.",
  steps = {
    { text = "Reach the Skull region, which lets you choose which scroll to look for." },
    { text = "Pick an unfinished scroll in Port Management and send a scroll voyage, until every group below is full." },
  },
}

-- Menaphos ------------------------------------------------------------------------------------

---Tier 10 with one district.
local function district(name, var)
  return {
    tip = "Soul obelisks are the quickest daily source, up to 20,060 a day. City quests give 2,000 and each new Slayer Codex soul 250.",
    steps = { { text = ("Set your reputation gain to the %s district in Menaphos and earn 3,000,000."):format(name), when = { var, 3000000 }, show = { { "Reputation", var } } } },
  }
end

G[1998] = district("Imperial", "MENAPHOS_ROYAL_FACTION_AMOUNT")
G[1999] = district("Worker", "MENAPHOS_SLAVE_FACTION_AMOUNT")
G[2000] = district("Port", "MENAPHOS_SAILOR_FACTION_AMOUNT")
G[2001] = district("Merchant", "MENAPHOS_MERCHANT_FACTION_AMOUNT")

return G
