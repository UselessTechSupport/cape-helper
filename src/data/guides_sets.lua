-- The four remaining Trimmed comp cape sets: the Heart of Gielinor factions, Kili's equipment, barbarian
-- training and War's Retreat, written from the RuneScape Wiki. Format: see src/guides.lua.
local G = {}

-- Conquered Everyone's Heart ------------------------------------------------------------------

---@param god string
---@param chosen string the faction's representative at the entrance
---@param general string the faction's own general, whose first kills give this faction nothing
local function faction(god, chosen, general)
  local var = "GWD2_REP_" .. god:upper()
  return {
    tip = "2,000 reputation, and it is never lost. The Unexpected Diplomacy relic power adds 10% to every gain.",
    steps = {
      { text = "Finish the Tales of the God Wars miniquest, which starts with the Curator at the Heart of Gielinor. Its anima crystal gives 500 reputation to one faction, handed to that faction's representative.", at = { 3381, 2881, 0 } },
      { text = ("Kill each general other than %s once: 50 reputation each, and 100 more for the first Challenge Mode kill."):format(general) },
      { text = ("Do bounties from Feng at the entrance and pick %s as the side to fight for: 150 each for 100 kills. A general counts as 25. You get one a day, and unused ones save up to five."):format(god) },
      {
        text = ("Give enemy generals' seals to %s for 5 each, and summon %s reinforcements with ingression fragments (100 for 5, or 250 for 15 once you have 250 reputation)."):format(chosen, god),
        show = { { "Reputation", var } },
        when = { var, 2000 },
      },
    },
  }
end
G[1680] = faction("Seren", "Helwyr's Chosen", "Helwyr")
G[1681] = faction("Sliske", "Gregorovic's Chosen", "Gregorovic")
G[1682] = faction("Zamorak", "Furies' Chosen", "the Twin Furies")
G[1683] = faction("Zaros", "Vindicta's Chosen", "Vindicta")

-- Honorary Imcando ----------------------------------------------------------------------------

local KILI, FORGE = { 1148, 1807, 1 }, { 1144, 1812, 1 }
local LESSER = "Make them in lesser ensoul material rituals: lesser unensouled bars (a bronze, an iron and a steel bar at a furnace), spider silk robes for cloth, and thread."
local NORMAL = "Make them in ensoul material rituals: unensouled bars (an adamant, a rune and an orikalkum bar at a furnace), mystic robes for cloth, and the four seasonal wools for thread."
local GREATER = "Make them in greater ensoul material rituals: greater unensouled bars (a necronium and a bane bar at a furnace), subjugation robes for cloth, and algarum thread. Multiply glyphs give more."
local ARMOUR = { { "HEAD", "hood" }, { "BODY", "robe top", true }, { "LEGS", "robe bottom", true }, { "HANDS", "gloves" }, { "FEET", "boots" } }

---@param kind "" | "POWER_" which set of vars
local function piece(kind, tier, slot, name, cost)
  return { text = name .. ": " .. cost .. ".", when = { ("NECRO_HUB_SMITH_UNDERWORLD_EQUIPMENT_%sT%d_%s_CREATED"):format(kind, tier, slot), 1 } }
end
local function weapons(steps, tier, cost)
  steps[#steps + 1] = piece("", tier, "ARMGUARD", "Death guard", cost)
  steps[#steps + 1] = piece("", tier, "LANTERN", "Skull lantern", cost)
end
---@param cost string with %d for the cloth: tops and bottoms take one more
local function robes(steps, kind, set, tier, cloth, cost)
  for _, a in ipairs(ARMOUR) do
    steps[#steps + 1] = piece(kind, tier, a[1], set .. " " .. a[2], cost:format(cloth + (a[3] and 1 or 0)))
  end
end
---@param learn string how Kili teaches this tier
---@param need string what the whole set takes
local function smithy(tip, learn, need, how)
  return { tip = tip, steps = {
    { text = learn, at = KILI },
    { text = "Bring " .. need .. ". " .. how },
    { text = "Upgrade the previous tier at the soul forge, next to Kili. Each piece's cost is below.", at = FORGE },
  } }
end
local BUY = "You can skip ahead by buying the tier below on the Grand Exchange and upgrading that. Only making a piece yourself counts."

G[3357] = smithy("The tier 10 robes come from Sostratus at Buried Bargains, one set free.", "Complete the Kili Row quest, which teaches tier 20.",
  "a tier 10 set, 2 lesser ensouled bars and 7 lesser ensouled cloth, with 15 Smithing and Crafting", LESSER)
G[3357].steps[1].quests = { "NECROMANCY_CITY_SMITH" }
weapons(G[3357].steps, 20, "1 lesser ensouled bar")
robes(G[3357].steps, "", "Deathwarden", 20, 1, "%d lesser ensouled cloth")

G[3358] = smithy(BUY, "At 30 Necromancy, take Kili's tier 30 task: fill the soul urn with 25 troll souls or 3 lesser communion rituals.",
  "2 lesser ensouled bars and 7 lesser ensouled cloth, with 25 Smithing and Crafting", LESSER)
weapons(G[3358].steps, 30, "1 lesser ensouled bar")
robes(G[3358].steps, "", "Deathwarden", 30, 1, "%d lesser ensouled cloth")

G[3359] = smithy(BUY, "At 40 Necromancy, take Kili's tier 40 task: a meat pie, and 50 undead souls or 5 lesser communion rituals.",
  "4 lesser ensouled bars, 7 lesser ensouled cloth and 5 lesser ensouled thread, with 35 Smithing and Crafting", LESSER)
weapons(G[3359].steps, 40, "2 lesser ensouled bars")
robes(G[3359].steps, "", "Deathwarden", 40, 1, "%d lesser ensouled cloth and 1 lesser ensouled thread")

G[3360] = smithy(BUY, "At 50 Necromancy, take Kili's tier 50 task: an apple pie, necromancer's flippers from mogres, and 75 demon souls or 10 lesser communion rituals.",
  "6 lesser ensouled bars, 7 lesser ensouled cloth, 5 lesser ensouled thread and 100 spirit runes, with 45 Smithing and Crafting", LESSER)
weapons(G[3360].steps, 50, "3 lesser ensouled bars")
robes(G[3360].steps, "", "Deathwarden", 50, 1, "%d lesser ensouled cloth, 1 lesser ensouled thread and 20 spirit runes")

G[3361] = smithy("Make or buy a second tier 60 robe set: tier 70 Deathwarden and tier 70 Deathdealer robes each use one up.",
  "At 60 Necromancy, take Kili's tier 60 task: a garden pie, ankou residue from ankou, and 50 souls from level 70 or higher monsters or 10 greater communion rituals.",
  "6 ensouled bars, 7 ensouled cloth, 5 ensouled thread, 125 spirit runes and 50 bone runes, with 55 Smithing and Crafting", NORMAL)
weapons(G[3361].steps, 60, "3 ensouled bars and 25 bone runes")
robes(G[3361].steps, "", "Deathwarden", 60, 1, "%d ensouled cloth, 1 ensouled thread and 25 spirit runes")

local TANK = {
  [70] = "At 70 Necromancy, after The Spirit of War, take Kili's tier 70 tank task: a fish pie, united Barrows necroplasm from the Barrows Brothers, and 100 dragon souls or 20 greater communion rituals.",
  [80] = "At 80 Necromancy, take Kili's tier 80 tank task: a redberry pie, a spiritbound hammer charged at Graardor, Kree'arra, K'ril and Zilyana, and 150 Slayer assignment souls or 30 greater communion rituals.",
  [90] = "At 90 Necromancy, take Kili's tier 90 tank task: a blueberry pie, 10 powered necromantic seals from each Heart of Gielinor general, a pulsating onyx from TzTok-Jad, and 1 Soul Reaper soul or 50 powerful communion rituals.",
}
local POWER = {
  [70] = "At 70 Necromancy, after The Spirit of War, take Kili's tier 70 power task: 5 hideous moleskin from the Giant Mole and 5 royal chitin from the Kalphite Queen.",
  [80] = "At 80 Necromancy, take Kili's tier 80 power task: 5 Zaryte fragments from Nex and 5 tortured soul essence from the Queen Black Dragon.",
  [90] = "At 90 Necromancy, take Kili's tier 90 power task: a fragment of anima (Vorago, Telos or Solak), Ulthven necroplasm (the Ambassador) and venomous greater ensouled cloth (Araxxi).",
}
local EITHER = "Either of Kili's tasks for this tier, tank or power, teaches the weapons. " .. BUY

G[3362] = smithy(EITHER, POWER[70], "8 ensouled bars and 100 bone runes, with 65 Smithing", NORMAL)
weapons(G[3362].steps, 70, "4 ensouled bars and 50 bone runes")
G[3363] = smithy(EITHER, POWER[80], "6 greater ensouled bars and 50 miasma runes, with 75 Smithing", GREATER)
weapons(G[3363].steps, 80, "3 greater ensouled bars and 25 miasma runes")
G[3364] = smithy(EITHER, POWER[90], "10 greater ensouled bars and 100 each of spirit, bone, flesh and miasma runes, with 85 Smithing", GREATER)
weapons(G[3364].steps, 90, "5 greater ensouled bars and 50 each of spirit, bone, flesh and miasma runes")

G[3365] = smithy(BUY, TANK[70], "a tier 60 Deathwarden set, 12 ensouled cloth, 10 ensouled thread and 100 flesh runes, with 65 Crafting", NORMAL)
robes(G[3365].steps, "", "Deathwarden", 70, 2, "%d ensouled cloth, 2 ensouled thread and 20 flesh runes")
G[3366] = smithy(BUY, TANK[80], "7 greater ensouled cloth, 5 greater ensouled thread and 125 flesh runes, with 75 Crafting", GREATER)
robes(G[3366].steps, "", "Deathwarden", 80, 1, "%d greater ensouled cloth, 1 greater ensouled thread and 25 flesh runes")
G[3367] = smithy(BUY, TANK[90], "12 greater ensouled cloth, 10 greater ensouled thread and 100 each of spirit, bone, flesh and miasma runes, with 85 Crafting", GREATER)
robes(G[3367].steps, "", "Deathwarden", 90, 2, "%d greater ensouled cloth, 2 greater ensouled thread and 20 each of spirit, bone, flesh and miasma runes")

local PLATES = " Hermodic plates drop from Hermod, the Spirit of War."
G[3368] = smithy(BUY, POWER[70], "a tier 60 Deathwarden set (not Deathdealer), 5 hermodic plates, 12 ensouled cloth, 10 ensouled thread and 100 bone runes, with 65 Crafting", NORMAL .. PLATES)
robes(G[3368].steps, "POWER_", "Deathdealer", 70, 2, "1 hermodic plate, %d ensouled cloth, 2 ensouled thread and 20 bone runes")
G[3369] = smithy(BUY, POWER[80], "10 hermodic plates, 7 greater ensouled cloth, 5 greater ensouled thread and 125 miasma runes, with 75 Crafting", GREATER .. PLATES)
robes(G[3369].steps, "POWER_", "Deathdealer", 80, 1, "2 hermodic plates, %d greater ensouled cloth, 1 greater ensouled thread and 25 miasma runes")
G[3370] = smithy(BUY, POWER[90], "15 hermodic plates, 12 greater ensouled cloth, 10 greater ensouled thread and 125 each of spirit, bone, flesh and miasma runes, with 85 Crafting", GREATER .. PLATES)
robes(G[3370].steps, "POWER_", "Deathdealer", 90, 2, "3 hermodic plates, %d greater ensouled cloth, 2 greater ensouled thread and 25 each of spirit, bone, flesh and miasma runes")

-- Master Otto ---------------------------------------------------------------------------------

local OTTO = { 2501, 3487, 0 }
local WAY = "A games necklace to the Barbarian Outpost is the quickest way; Otto is just south-west of it."

G[307] = {
  tip = WAY .. " Do Fishing first: Herblore and Smithing need it.",
  steps = {
    { text = "Bring fishing bait or feathers and ask Otto about using a fishing rod.", at = OTTO, done = { { "BRUT_FISHING_R", 1 } } },
    { text = "Search the barbarian bed in his grotto for the barbarian rod." },
    { text = "Catch fish at the rod spots nearby, at least one a leaping trout or salmon. Gut one and keep the roe for Herblore.", done = { { "BRUT_FISHING_R", 2 } } },
    { text = "Ask Otto about fishing rods again.", at = OTTO, when = { "BRUT_FISHING_R", 3 } },
    { text = "Ask him about his cunning with harpoons.", at = OTTO, done = { { "BRUT_FISHING_S", 1 } } },
    { text = "At Catherby beach, use the harpoon option on a cage and harpoon spot and catch a fish bare-handed. This must be on under Settings, Gameplay, Skills & XP, Fishing.", done = { { "BRUT_FISHING_S", 2 } } },
    { text = "Return to Otto and talk about harpoons.", at = OTTO, when = { "BRUT_FISHING_S", 3 } },
  },
}

G[308] = {
  tip = WAY .. " The rod part of Barbarian Fishing comes first.",
  steps = {
    { text = "Ask Otto about the secret knowledge of Herblore.", at = OTTO, done = { { "BRUT_HERB_POTION", 1 } } },
    { text = "Use roe on a 2-dose attack potion to make an attack mix. A bought 4-dose one works after two sips.", done = { { "BRUT_HERB_POTION", 2 } } },
    { text = "Give the attack mix to Otto and talk about Herblore.", at = OTTO, when = { "BRUT_HERB_POTION", 3 } },
  },
}

G[306] = {
  tip = WAY .. " You have to kill a mithril dragon, so bring combat gear and antifire.",
  steps = {
    { text = "Ask Otto for his Firemaking wisdom. Bring an ordinary wooden bow, strung and not acadia, and oak logs.", at = OTTO, done = { { "BRUT_FIRE", 1 } } },
    { text = "Use the bow on the oak logs in your backpack. There is an oak tree to the north.", done = { { "BRUT_FIRE", 2 } } },
    { text = "Tell Otto, and ask what follows.", at = OTTO, when = { "BRUT_FIRE", 3 } },
    { text = "Dive into the whirlpool north-east of Otto. In the cavern, hop down the rough hewn steps and climb the stairs to the second level." },
    { text = "Kill a mithril dragon for chewed bones. The first kill during this training always drops them; mangled bones do not finish it." },
    { text = "With the bones and any logs, build a pyre ship on the small grey rocks on the northern shore, beside the whirlpool pier. Arctic pine logs also complete Pyre At Will.", done = { { "BRUT_CRAFT_SHIP", 2 } } },
    { text = "Talk to Otto about Firemaking once more.", at = OTTO, when = { "BRUT_CRAFT_SHIP", 3 } },
  },
}

G[309] = {
  tip = WAY .. " Needs Tai Bwo Wannai Trio with its rewards claimed, and Barbarian Fishing first.",
  steps = {
    { text = "Bring two of the same bar and two matching logs: bronze and normal, iron and oak, steel and willow, mithril and maple, or adamant and yew. The wiki says rune bars do not work." },
    { text = "Ask Otto about the use of spears.", at = OTTO, done = { { "BRUT_SMITH_SPEAR", 1 } } },
    { text = "Make exactly one spear on the barbarian anvil by the grotto. If a scroll of efficiency saves the bar, make another before going on.", done = { { "BRUT_SMITH_SPEAR", 2 } } },
    { text = "Talk to Otto about spears, then ask about the one-handed ones.", at = OTTO, when = { "BRUT_SMITH_SPEAR", 3 } },
    { text = "Make a hasta on the barbarian anvil.", done = { { "BRUT_SMITH_HASTA", 2 } } },
    { text = "Talk to Otto about one-handed spears.", at = OTTO, when = { "BRUT_SMITH_HASTA", 3 } },
  },
}

-- War. What Is It Good For? -------------------------------------------------------------------

local function campfire(n, name, logs, level)
  return { text = ("%s campfire: 1,000 %s logs, %d Firemaking."):format(name, logs, level), when = { "PVM_HUB_CAMPFIRE_STATE", n } }
end
G[1745] = {
  tip = "Bought from War in War's Retreat, in this order. The levels cannot be boosted.",
  steps = {
    campfire(1, "Oak", "oak", 15),
    campfire(2, "Willow", "willow", 30),
    campfire(3, "Maple", "maple", 45),
    campfire(4, "Yew", "yew", 60),
    campfire(5, "Magic", "magic", 75),
    campfire(6, "Elder", "elder", 90),
    campfire(7, "Eternal magic", "eternal magic", 100),
  },
}

return G
