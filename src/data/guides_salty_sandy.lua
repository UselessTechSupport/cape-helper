-- The Arc ("Salty") and Menaphos ("Sandy") walkthroughs, parts of the Trimmed comp cape, written from the RuneScape Wiki.
-- Format: see src/guides.lua. The full quests in these sets have none.
local all = require("src/data/guide_forms").all
local G = {}

-- The Arc -------------------------------------------------------------------------------------

---Where Sarim's Revenge docks at each island, with Gully and the crew beside it.
local DOCK = {
  waiko = { 3793, 1988, 0 },
  maw = { 3996, 2117, 0 },
  aminishi = { 4045, 1606, 0 },
  cyclosis = { 4235, 1518, 0 },
  turtles = { 4229, 1759, 0 },
  goshima = { 4432, 1929, 0 },
  tuaileit = { 3744, 2346, 0 },
}
local BONI, ROSIE = { 3811, 1952, 0 }, { 3796, 1945, 0 }

---One bird; bits 0 to 15 of the collection var.
local function bird(bit, name, how) return { text = name .. ": " .. how, when = { "ELRC_COLLECTION_VAR", 1, bit = bit } } end

G[1925] = {
  tip = "Birds do not show on the minimap. The day ones on named islands come every 30.5 minutes and stay for 10. The skilling ones are random, and count if somebody else draws them out.",
  steps = {
    bird(14, "Crested Sillago Snatcher", "Mondays, by the eastern docks on Whale's Maw."),
    bird(15, "Shrine Ibis", "Tuesdays, on Aminishi near the statue in the monks' cleansing ritual."),
    bird(4, "Dusky Wigglebill", "Tuesdays, on the west beach of Aminishi's spirit realm. Also on Uncharted Isles with a dusk sky."),
    bird(13, "Gongdung Peligorn", "Wednesdays, on the south-western beach of Goshima."),
    bird(0, "Cyclosis Cockatiel", "Thursdays, on the south-eastern beach of Cyclosis."),
    bird(5, "Titchy Tinamou", "Fridays, at the north end of the west beach on the first of The Islands That Once Were Turtles. Tuesdays and Thursdays on Uncharted Isles."),
    bird(9, "Tuai Leit Toucan", "Saturdays, west of the rumberry bushes on Tuai Leit."),
    bird(10, "Waiko Warbler", "Sundays, in the Waiko marketplace."),
    bird(11, "Fluffy Jublet", "on Uncharted Isles, any day but Tuesday and Thursday. Short voyages are the cheapest way to look."),
    bird(12, "Cocoa Macaw", "on Uncharted Isles, any day but Tuesday and Thursday."),
    bird(6, "Azure Parrot", "cook arc gumbo (1 in 40) or shark soup (1 in 10) in the Arc."),
    bird(3, "Tortleshell Plover", "hunt tortles (1 in 200)."),
    bird(7, "Awah Guan", "mine sea salt or alaea salt (1 in 200)."),
    bird(8, "Great Pecker", "cut bamboo (1 in 200)."),
    bird(2, "Cyansoul Kakapo", "siphon the springs at a divination colony (1 in 600)."),
    bird(1, "Pumpkin Limpkin", "forage mushrooms or berries (1 in 800)."),
  },
}

G[1936] = {
  steps = {
    { text = "Forage mushroom clusters on Goshima: wushroom, corpsebloom, immorel, buttercap and snufftruffle.", at = DOCK.goshima, all = all(1936, { 1, 3 }, 6, 9) },
    { text = "Forage on The Islands That Once Were Turtles: lactarius, paraspore, purple bellow and toastool.", at = DOCK.turtles, all = all(1936, 4, 5, 8, 12) },
    { text = "Forage on Uncharted Isles: blushroom, inky cap, sporcini, honeyfungus, arc puffball, russula and summertwirl.", all = all(1936, 7, 10, 11, { 13, 16 }) },
  },
}

---One berry; bits 0 to 15 of the second collection var.
local function berry(bit, name, how, at) return { text = name .. ": " .. how, at = at, when = { "ELRC_COLLECTION_VAR2", 1, bit = bit } } end

G[1924] = {
  tip = "Plant two different seeds side by side in the planter on Tuai Leit. They grow in about 42 hours. Harvest one, plant its new seed, and only then harvest the other, so both give a new seed. At least 14 days in all.",
  steps = {
    berry(0, "Rumberry", "pick them on Tuai Leit (86 Farming for the seed, or catch foraging bakami).", { 3776, 2291, 0 }),
    berry(1, "Exuberry", "pick them on Uncharted Isles."),
    berry(2, "Fireberry", "rumberry with exuberry.", { 3776, 2291, 0 }),
    berry(3, "Blisterberry", "rumberry with fireberry.", { 3776, 2291, 0 }),
    berry(4, "Mournberry", "exuberry with fireberry.", { 3776, 2291, 0 }),
    berry(8, "Squiffberry", "rumberry with blisterberry.", { 3776, 2291, 0 }),
    berry(9, "Meloberry", "rumberry with mournberry.", { 3776, 2291, 0 }),
    berry(10, "Jitterberry", "exuberry with blisterberry.", { 3776, 2291, 0 }),
    berry(11, "Cocoaberry", "exuberry with mournberry.", { 3776, 2291, 0 }),
    berry(12, "Smoulderberry", "fireberry with blisterberry.", { 3776, 2291, 0 }),
    berry(13, "Sourberry", "fireberry with mournberry.", { 3776, 2291, 0 }),
    berry(14, "Gloomberry", "blisterberry with mournberry.", { 3776, 2291, 0 }),
    berry(5, "Stoneberry", "get the seed from treasure chests on Uncharted Isles, or rarely in the Temple of Aminishi (normal mode), and grow it."),
    berry(6, "Stormberry", "the seed comes from the same places."),
    berry(7, "Rosaberry", "rumberry with stoneberry.", { 3776, 2291, 0 }),
    berry(15, "Musaberry", "exuberry with stormberry.", { 3776, 2291, 0 }),
  },
}

G[1932] = {
  tip = "Catching them by hand counts too. The kind that are left are listed below.",
  steps = {
    { text = "Catch all eight bakami on the named Arc islands (90 Hunter).", all = all(1932, { 1, 8 }) },
    { text = "Catch all eight orokami on Uncharted Isles (95 Hunter). An island has one or two at most.", all = all(1932, { 9, 16 }) },
  },
}

---The nth castaway: a bottle on a beach, then a map to show Gully.
local function castaway(n, name, where, at)
  return { text = ("%s: %s%s"):format(name, where, n > 1 and (" (every %d days)."):format(n) or " (every day)."), at = at, when = { ("ELR1_LORE_BOTTLE_%02d"):format(n), 1 } }
end

G[1927] = {
  tip = "Take the map out of the bottle, travel with Quartermaster Gully while carrying it, and talk to the castaway. A bottle you have once been near while it was out stays there for you.",
  steps = {
    castaway(1, "Milky Joel", "the south-east end of the beach on Waiko", { 3859, 1889, 0 }),
    castaway(2, "One-Eyed Willy", "the southern beach of Whale's Maw, east of the dock", { 4026, 2125, 0 }),
    castaway(3, "Manti Claws", "the western beach in Aminishi's spirit realm, after Spiritual Enlightenment"),
    castaway(4, "Swabbie Steve", "the south-east beach of Aminishi, south of the campfire", { 4090, 1610, 0 }),
    castaway(5, "TzHaar-Ga'al-Knot", "the north-west beach of Waiko", { 3781, 1954, 0 }),
    castaway(6, "The Cannonballs", "the southern shore of Cyclosis", { 4300, 1477, 0 }),
    castaway(7, "Azalea Oakheart", "the northern shore of the first of The Islands That Once Were Turtles", { 4261, 1845, 0 }),
    castaway(8, "Harley", "the southern shore of the second turtle island, by the tortle portal (90 Divination)", { 4181, 1810, 0 }),
    castaway(9, "Squick", "the west side of the third turtle island, half hidden under the rocks (90 Divination, 50 ancestral energy for the portal)", { 4075, 1771, 0 }),
    castaway(10, "Salmon Ella", "next to the southern dock exit on Goshima", { 4433, 1902, 0 }),
  },
}

G[1937] = {
  steps = {
    { text = "After Birds of the Arc, talk to Odd Billy on Cyclosis for Iago.", at = { 4308, 1559, 0 }, when = { "ELRC_BIRD_PET_UNLOCKED", 1 } },
    { text = "After Berries of the Arc, talk to Ani on Tuai Leit.", at = { 3731, 2275, 0 }, when = { "ELRC_BERRY_REWARD_GIVEN", 1 } },
    { text = "After Kami Spirits of the Arc, talk to Sensei Seaworth on Tuai Leit, and choose double loot or triple XP.", at = { 3769, 2289, 0 }, when = { "ELR2_TUAILEIT_ONI_REWARD", 1 } },
  },
}

---A purchase at the Waiko reward shop.
local function buy(what, price, var, need) return { text = ("Buy %s (%s)."):format(what, price), at = BONI, when = var and { var, need or 1 } or nil } end

G[1947] = {
  tip = "192,600 chimes, 277 taijitu and 2 golden idols in all, from the Waiko reward shop.",
  steps = {
    buy("Sojobo contract guru", "100 chimes", "ELR1_REWARD_PGC_REROLL_UNLOCKED"),
    buy("Ancestral Divination I", "1,250 chimes, 1 taijitu", "ELR2_DIVINATION_GATHER_ANIM_1_UNLOCKED"),
    buy("Ancestral Divination II", "1,250 chimes, 1 taijitu", "ELR2_DIVINATION_GATHER_ANIM_2_UNLOCKED"),
    buy("Ancestral Conversion", "2,500 chimes, 1 taijitu", "ELR2_DIVINATION_HANDIN_ANIM_UNLOCKED"),
    buy("the idol crabletine pet", "2,500 chimes, 3 taijitu, 2 golden idols", "ELR2_IDOL_CRABLET_PET_UNLOCKED"),
    buy("the Gu Ronin outfit", "5,000 chimes, 2 taijitu", "ELR1_REWARD_GU_RONIN"),
    buy("the Death Lotus Rogue outfit", "5,000 chimes, 2 taijitu", "ELR1_REWARD_DEATH_LOTUS_ROGUE"),
    buy("the Seasinger Acolyte outfit", "5,000 chimes, 2 taijitu", "ELR1_REWARD_SEASINGER_ACOLYTE"),
    buy("the spirit dragon pet", "25,000 chimes, 15 taijitu", "ELR1_SPIRIT_DRAGON_PET_UNLOCKED"),
    buy("Thalassia's Revenge", "25,000 chimes, 50 taijitu", "TRH104_MELEE_UNLOCKED"),
    buy("Winds of Waiko", "25,000 chimes, 50 taijitu", "TRH104_RANGE_UNLOCKED"),
    buy("Rage of Hyu-Ji", "25,000 chimes, 50 taijitu", "TRH104_MAGIC_UNLOCKED"),
    { text = "Buy the hunter outfit (10,000 chimes, 10 taijitu) and the high armour of Hanto (60,000 chimes, 90 taijitu), every piece.", at = BONI, all = all(1947, 10, 11) },
  },
}

G[1945] = {
  tip = "52,000 chimes and 49 taijitu for every tier.",
  steps = {
    buy("both tiers of commodity sell per day", "3,000 chimes, 2 taijitu", "ELR1_SELL_PER_DAY_CAP_INCREASE", 2),
    buy("all four supplies cap tiers", "8,000 chimes, 8 taijitu", "ELR1_SUPPLIES_CAP_INCREASE", 4),
    buy("all four contracts per day tiers", "10,000 chimes, 8 taijitu", "PGC_PER_DAY_INCREASE", 4),
    buy("all five supplies cost tiers", "15,000 chimes, 15 taijitu", "ELR1_SUPPLIES_COST_REDUCTION", 5),
    buy("both commodity sell price tiers", "16,000 chimes, 16 taijitu", "ELR1_COMMODITY_SELLPRICE_INCREASE", 2),
  },
}

G[1930] = {
  tip = "Needs Impressing the Locals.",
  steps = {
    { text = "Catch or buy a raw seerfish, tarpon, sillago or wobbegong." },
    { text = "Give it to Flippers McGraw in the Port Sarim pub.", at = { 3049, 3259, 0 }, when = { "ELR1_FIXER", 1 } },
  },
}

-- Tales of the Arc miniquests

G[289] = {
  steps = {
    { text = "Ask Boni at the Waiko market about claiming an island.", at = BONI },
    { text = "Get 5 supplies from the crate next to Rosie (free once a day), or buy them (25 chimes each).", at = ROSIE },
    { text = "Travel to Uncharted Isles with Gully on the shortest trip, and gather 5 driftwood. Not every island has some.", at = DOCK.waiko },
    { text = "Bring the driftwood to Boni.", at = BONI },
  },
}

G[290] = {
  tip = "Needs 91 Cooking, 90 Fishing and 90 Woodcutting. Bring 450 chimes, 5 bamboo and 15 fish oil. The fight matches your combat level, and dying there is not safe.",
  steps = {
    { text = "Talk to the moai on the hill in the north-east of Waiko, then to the one up the stairs at the north of Aminishi." },
    { text = "Pay Yuehanxun the Dealer, in the south-east of Waiko, 15 fish oil for a crew." },
    { text = "Talk to Rosie on Waiko, then to Sea Witch Kaula in the north-west of Whale's Maw, then to Rosie again.", at = ROSIE },
    { text = "Fill the soil bag on Aminishi (the dock works) and bring it to Rosie with 5 bamboo and 150 chimes.", at = ROSIE },
    { text = "Pay Cap'n Ekahi, on the beach east of Aminishi's docks, 300 chimes." },
    { text = "Talk to the Aminishi moai, then to Ekahi, and take the rowboat beside them. Defeat Ekahi and the two cyclopes; you can safespot behind the mast." },
    { text = "Talk to the Waiko moai." },
  },
}

G[291] = {
  tip = "Needs 90 Slayer. The monks are weak to air spells and can turn off your protection prayers.",
  steps = {
    { text = "Talk to Ling on the south beach of Aminishi, east of the ship.", at = { 4073, 1612, 0 } },
    { text = "Kill monks in the north of Aminishi for three books: The Path of the Monk, of the Elemental and of the Dragon (1 in 16, 32 and 64). Keep a few spirit dragon charms." },
    { text = "Talk to Ling again." },
    { text = "Use the dragon statue in the middle of the island to reach the spirit realm (one charm a minute), and talk to Yulong on the southern shore. Either choice works." },
    { text = "Leave by the statue and talk to Ling." },
  },
}

G[292] = {
  tip = "Needs 91 Crafting and 90 Hunter. Bring 10 driftwood, 5 sea shells, 2 tortle shell bowls, 1 taijitu and 200 or more chimes for supplies.",
  steps = {
    { text = "Talk to Lookout Ekahi at the northern dock on Waiko. The four crew jobs below can be done in any order.", at = DOCK.waiko },
    { text = "Ekahi: talk to Yuehanxun the Dealer on the south-eastern shore of Waiko." },
    { text = "Bosun Higgs: talk to Sojobo in the Waiko market, kill three Gu ronin on Uncharted Isles, then bring Sojobo's armour to Higgs. Hop worlds on an island to look again without new supplies." },
    { text = "Navigator Jemi: bring Sea Witch Kaula, in the north of Whale's Maw, two tortle shell bowls, then talk to Jemi at the ship." },
    { text = "Quartermaster Gully: bring Rosie 10 driftwood, 1 taijitu and 5 sea shells, then give Gully what she makes.", at = ROSIE },
    { text = "Talk to Ekahi to set sail, and again at the front of the ship when you are ready.", at = DOCK.waiko },
    { text = "Unlock the hold of Jed's ship." },
  },
}

G[293] = {
  tip = "Needs 90 Mining, Jed Hunter, and Cyclosis found in player-owned ports. Bring combat gear.",
  steps = {
    { text = "Talk to Ichi in the east of Cyclosis, then to Lookout Ekahi." },
    { text = "Kill the zyclopes: 6 by the huts north-west of Ekahi, then 9 at the southern huts, then 12 at the northern huts. Finish each group before moving on." },
    { text = "Talk to Ekahi, then to Ichi and Ekahi again." },
    { text = "Talk to See the Moon Priestess, near the divination spot in the south-west." },
    { text = "Mine 30 sea salt from the crabletines on the north-western coast. Take it to Sinuman, north-east of the bank, then to Daya the Sun Priest, west of the banker." },
    { text = "Talk to Ichi. At night, follow the beach from the crabletines to the far north-eastern shore and defeat Undead Jed. If he is missing, talk to Ichi again." },
    { text = "Talk to Ekahi at the dock.", at = DOCK.cyclosis },
  },
}

G[294] = {
  steps = {
    { text = "Talk to Navigator Jemi at the docks of Cyclosis about Harbinger.", at = DOCK.cyclosis },
    { text = "Travel to Tuai Leit with Gully.", at = DOCK.cyclosis },
    { text = "Repair the holes in the ship as they appear, for about two minutes, then talk to your crew when you arrive." },
  },
}

G[295] = {
  tip = "Needs 90 Divination, 86 Farming and 90 Woodcutting. Bring 30 rumberries, 30 positive energy and a spirit dragon charm.",
  steps = {
    { text = "Talk to Navigator Jemi on Tuai Leit, then to Sensei Hakase in the south-eastern corner of the learning centre.", at = DOCK.tuaileit },
    { text = "Give Cheri, at the gnome colony on Tuai Leit, the 30 rumberries. Talk to Hakase, give Ekahi the drink, and talk to Hakase again." },
    { text = "Cut the bamboo on the west coast to reach the moai, and talk to it." },
    { text = "On Aminishi, enter the spirit realm by the dragon statue and give Yulong, on the south coast, 30 positive energy. Talk to them again." },
    { text = "Talk to Ekahi in the normal world, then to Hakase, then to Sensei Seaworth just west of there.", at = { 3769, 2289, 0 } },
    { text = "Talk to Sojobo at the Waiko market, then to Navigator Jemi.", at = DOCK.waiko },
  },
}

G[296] = {
  steps = {
    { text = "Talk to Quartermaster Gully on The Islands That Once Were Turtles. Go through every option, ending with 'Enough questions. Let's move on.'", at = DOCK.turtles },
    { text = "Talk to three skeletons: up the first watchtower inside the fort, up the second just north-east of it, and at the top of the observatory." },
    { text = "Talk to Gully.", at = DOCK.turtles },
  },
}

G[297] = {
  tip = "Bring 2,500 chimes and leave seven free spaces. The thing on Goshima drains run energy, then prayer, then life points, but dying to it is safe.",
  steps = {
    { text = "Talk to Bosun Higgs at the docks about Damage Control.", at = DOCK.turtles },
    { text = "Pay Rosie on Waiko 2,500 chimes for the repair kit, and give it to Higgs.", at = ROSIE },
    { text = "On Goshima, talk to Higgs first, or the parts cannot be found.", at = DOCK.goshima },
    { text = "Find the azure globe (by the dead moai in the north), the cart and the note (by the eastern gates), and the cannon barrel (by the southern shipwreck)." },
    { text = "Find the rope (southernmost druid tent), the broom (on the north-eastern druid tent) and the gunpowder (south-west of the skull and crossbones barrels)." },
    { text = "Talk to Higgs.", at = DOCK.goshima },
  },
}

G[298] = {
  tip = "Bring combat gear and food. The enemies match your level, and a salve amulet helps.",
  steps = {
    { text = "Talk to Lookout Ekahi at the docks on Goshima and choose to attack the Harbinger.", at = DOCK.goshima },
    { text = "Fire the cannon to board. Go up and kill the three cannoneers before they sink your ship, then up again for the six zombies." },
    { text = "At the ship's wheel, defeat the two skeletons and two zyclopes, then Captain Cora." },
    { text = "On Goshima, talk to Cora and take them to the ruined druid colony in the south and the gates east of the docks." },
    { text = "Bring Cora to the Jiangshi, between those two places, then talk to them." },
  },
}

-- Menaphos ------------------------------------------------------------------------------------

local SUBOTAI = "You need the Menaphos journal from Assistant Librarian Subotai, by Grand Vizier Ehsan's house, after The Jack of Spades. It does not have to be with you."

G[2002] = {
  tip = "The game shows this counter as ten times your reputation, so 3,300,000 here is 330,000. Working on the four district reputations does this one as well.",
  steps = { { text = "Earn reputation in Menaphos to overall tier 10.", when = { "MENAPHOS_TOTAL_REPUTATION", 3300000 }, show = { { "Reputation", "MENAPHOS_TOTAL_REPUTATION" } } } },
}

---The nth insect, cat or gem of the journal.
local function found(kind, n, name, how, at) return { text = name .. ": " .. how, at = at, when = { "MENAPHOS_COLLECTIONS_" .. kind .. n, 1 } } end

G[1979] = {
  tip = SUBOTAI .. " All are rare finds; Pharaoh's Folly makes them more common.",
  steps = {
    found("INSECT", 1, "Honey bee in amber", "mine in the Worker district or VIP area."),
    found("INSECT", 2, "Pygmy giant scarab in amber", "mine in the Worker district or VIP area."),
    found("INSECT", 3, "Clicker kalphite in amber", "fish in the Port district or VIP area."),
    found("INSECT", 4, "Desert locust in amber", "fish in the Port district or VIP area."),
    found("INSECT", 5, "Kalphite wanderer in amber", "pickpocket the gullible tourist or Menaphite marketeers."),
    found("INSECT", 6, "Hornless unicornfly in amber", "pickpocket the gullible tourist or Menaphite marketeers."),
    found("INSECT", 7, "Fly dragon in amber", "steal from the silk or lamp stall in the Merchant district. The silk stall refills faster."),
    found("INSECT", 8, "Fruit fly in amber", "burn acadia logs (1 in 800)."),
    found("INSECT", 9, "Honey bee", "burn acadia logs, anywhere."),
    found("INSECT", 10, "Pygmy giant scarab", "hunt plover birds in Sophanem."),
    found("INSECT", 11, "Clicker kalphite", "hunt plover birds (1 in 200)."),
    found("INSECT", 12, "Desert locust", "cut acadia trees in the Imperial district or VIP area."),
    found("INSECT", 13, "Kalphite wanderer", "cut acadia trees in the Imperial district or VIP area."),
    found("INSECT", 14, "Hornless unicornfly", "cut trees in the VIP area only."),
    found("INSECT", 15, "Fly dragon", "harvest luminous memories."),
    found("INSECT", 16, "Fruit fly", "harvest luminous memories."),
  },
}

G[1981] = {
  tip = SUBOTAI .. " Cats you spot without it do not count. Four are in houses that need tier 5 reputation in that district.",
  steps = {
    found("CAT", 1, "Anukat", "inside the VIP area in the Imperial district.", { 3180, 2744, 0 }),
    found("CAT", 3, "Oedipuss", "in the house next to the Port district's bard (tier 5).", { 3149, 2647, 0 }),
    found("CAT", 8, "Shebit", "in the house next to Khamud, north-east in the Worker district (tier 5).", { 3172, 2803, 0 }),
    found("CAT", 10, "Catsanova", "in the house in the Merchant district's north-east corner (tier 5).", { 3246, 2800, 0 }),
    found("CAT", 16, "Qat", "in the house in the Imperial district's north-west corner (tier 5).", { 3095, 2724, 0 }),
    found("CAT", 13, "Tefimhet", "at the Soul Altar."),
    found("CAT", 11, "The Postcat", "walks from the Menaphos gates to Pollnivneach, Shantay Pass, the Mining Camp, the Bandit Camp and back.", { 3141, 2853, 0 }),
    found("CAT", 4, "Hetepheres", "wanders around Menaphos on Sundays."),
    found("CAT", 5, "Lucifurr", "wanders around Menaphos on Tuesdays."),
    found("CAT", 9, "Takhuit", "wanders around Menaphos on Wednesdays."),
    found("CAT", 12, "Fenekh", "wanders around Menaphos on Thursdays."),
    found("CAT", 14, "Nodjmet", "wanders around Menaphos on Fridays."),
    found("CAT", 15, "Blanchy", "wanders around Menaphos on Saturdays."),
    found("CAT", 2, "Bestopet", "smash pots in Shifting Tombs until the cat appears."),
    found("CAT", 6, "Jennifurr", "open sarcophagi in Pyramid Plunder."),
    found("CAT", 7, "Katarina", "kill monsters in the Sophanem Slayer Dungeon. No task needed."),
  },
}

G[2003] = {
  tip = SUBOTAI .. " Check each gem to hand it in. Pharaoh's Folly makes them more common. The traders, tourist and riddler crab appear at random on some worlds, on the Port district's southern dock.",
  steps = {
    found("GEM", 11, "Hauyne", "complete any City Quest."),
    found("GEM", 14, "Idocrase", "complete any City Quest."),
    found("GEM", 10, "Aminishi miststone", "buy it from the Aminishi gem trader for one spice."),
    found("GEM", 13, "Tuai Leit sparkle", "buy it from the Tuai Leit gem trader for 5 bamboo."),
    found("GEM", 8, "Alaeite", "solve the riddler crab's riddle."),
    found("GEM", 3, "Waikonite", "pickpocket the gullible tourist."),
    found("GEM", 12, "Scabarite crystal", "in the locked house west of Grand Vizier Ehsan's. It opens on certain days: see Jewels of the Elid on the wiki."),
    found("GEM", 15, "Apmeken amethyst", "in the most north-western house of the Merchant district. It also opens on certain days."),
    found("GEM", 9, "Hetite stone", "in the Sophanem Slayer Dungeon, on a corrupted creatures or soul devourers task. Look by the crocodile akhs on both sides of the font, and south of the font east of the gorilla akhs."),
    found("GEM", 2, "Menaphyrite", "loot urns in Pyramid Plunder."),
    found("GEM", 4, "Corundum", "mine crystalline corruption (about 1 in 750) or open chests in Shifting Tombs."),
    found("GEM", 5, "Wavecrest opal", "fish in the Port district or VIP area."),
    found("GEM", 6, "Maw coral", "fish in the Port district or VIP area."),
    found("GEM", 16, "Umesco arpos", "mine mineral deposits in the Worker district or VIP area."),
    found("GEM", 7, "Crondite", "mine mineral deposits in the Worker district or VIP area (1 in 3,000)."),
    found("GEM", 1, "Phenakite", "mine mineral deposits in the VIP area only."),
  },
}

G[1990] = {
  tip = "Skilling in the VIP area does not count.",
  steps = {
    { text = "Mine in the Worker district, fish in the Port district and cut trees in the Imperial district." },
    { text = "Pickpocket a worker in the Merchant district, and hunt plover birds in Sophanem." },
    { text = "Complete a game of Shifting Tombs." },
    { text = "Enter the Sophanem Slayer Dungeon." },
    { text = "Align with one of the factions." },
    { text = "Claim the cape from Urluk, in the west of the Merchant district's market square.", at = { 3210, 2784, 0 }, when = { "MENAPHOS_PALAPA_CAPE_UNLOCKED", 1 } },
  },
}

G[1989] = {
  steps = {
    { text = "Fish in the Port district or VIP area for the slimy egg (beltfish 1 in 1,000, catfish 1 in 2,000, desert sole 1 in 3,000), and inspect it.", when = { "MENAPHOS_SQUID", 1 } },
    {
      text = "Find the corrupted egg, a rare spawn somewhere in Menaphos or Sophanem, and inspect it. Stand by a Shifting Tombs entrance, look for its red dot on the minimap, quick travel to the other districts, then hop worlds and repeat.",
      when = { "MENAPHOS_CORRUPTED_SCORPIAN", 1 },
    },
  },
}

---One code for the sundial.
local function code(n, word) return { text = ("Enter %s on the sundial."):format(word), when = { ("MENAPHOS_GOLDEN_PATH_CODE%d_COMPLETE"):format(n), 1 } } end

G[1983] = {
  tip = "The codes are entered in Menaphite script. The Follow the Gold-Brick Road page on the wiki shows each word in it.",
  steps = {
    { text = "Go into the Grand Library in the Imperial district, to the sundial in the middle of the lowest level.", at = { 3171, 2710, 0 } },
    code(1, "WADUD"),
    code(2, "BATAL"),
    code(3, "EHSAN"),
    code(4, "AKHOMET"),
  },
}

return G
