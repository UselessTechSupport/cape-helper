-- Master Quest cape, A to D: everything on its list that is not itself a quest, written from the
-- RuneScape Wiki. The New Varrock ones are in guides_varrock.lua. Format: see src/guides.lua.
local Forms = require("src/data/guide_forms")
local walk, parts = Forms.walk, Forms.parts
local G = {}

-- A -------------------------------------------------------------------------------------------

G[3612] = walk(3612, { "Search the papers on the table in the centre of the Scabarite Cavern, and read the scruffy note." })

G[3224] = walk(3224, {
  { "Talk to the Curator north of the Burthorpe lodestone.", at = { 2898, 3553, 0 }, done = { { "RUNEPASS_7_LORE_STATE", 1 } } },
  { "Find Johanhus next to the research notes in the Exam Centre, near the Archaeology Guild.", at = { 3360, 3357, 0 }, done = { { "RUNEPASS_7_LORE_STATE", 2 } } },
  { "Go back to the Curator and finish the talk twice. Do that after every place, or Johanhus will not be at the next one.", done = { { "RUNEPASS_7_LORE_STATE", 4 } } },
  { "Find Johanhus north of the hunting expert in the Feldip Hills (fairy ring AKS, or north from the Oo'glog lodestone).", at = { 2530, 2948, 0 }, done = { { "RUNEPASS_7_LORE_STATE", 5 } } },
  { "Find him in the cathedral in Senntisten. The Pontifex shadow ring teleports right next to him.", done = { { "RUNEPASS_7_LORE_STATE", 8 } } },
  { "Find him in the Nodon Front, east of K'ril Tsutsaroth. The dragonkin there attack unless you wear the Shard of Erebus.", done = { { "RUNEPASS_7_LORE_STATE", 11 } } },
  "Talk to the Curator one last time.",
}, "Finishing City of Senntisten first is recommended, but not needed.")

G[2111] = parts(2111, {
  { "use the broomstick on her, south-east Al Kharid, north-east of Shantay Pass. Needs Diamond in the Rough and a talk with Osman.", at = { 3321, 3139, 0 } },
  { "use it on her in Pollnivneach. 33 Magic.", at = { 3343, 2988, 0 } },
  { "use it on her, east of the Slayer Tower. 53 Magic.", at = { 3463, 3558, 0 } },
  { "use it on her in the chicken-legged house in the north of Lunar Isle. 73 Magic.", at = { 2083, 3931, 0 } },
  "use it on her in the Underground Pass, talking does nothing. 93 Magic. From the Death altar, take the tunnel directly west, then the cave stairs to the south-east. Without the whole Underground Pass quest, use the Witch's cat on her door first.",
}, "Boosts such as a magic potion count. The god banner boost does not.")

G[2112] = walk(2112, { "Talk to Father Aereck and claim the ancient bones. Finishing The Restless Ghost now gives them by itself." })

G[3091] = walk(3091, {
  "Go to Death's office and into Closure's study, and talk to Closure until he teleports away.",
  "Go through the door at the back of the study.",
  "Search the drawers on the south wall for a clue scroll.",
  { "Talk to Relomia in Draynor Village about Once Upon a Time in Gielinor for the next clue.", at = { 3093, 3263, 0 } },
  "Stand next to her and use the clue's dig option for a reward casket.",
  "Open the casket and unlock the override on the ghostly undergarment.",
})

G[3530] = walk(3530, { "Get After the Flood as a drop from the Gate of Elidinis, and read it." })

G[4033] = walk(4033, { "Find and read the aged journal in Daemonheim." }, "The area needs 103 Archaeology and 95 Dungeoneering, without boosts. You can destroy the journal once it is read.")

G[2113] = walk(2113, {
  { "Talk to Ali Morrisane in Al Kharid. You can do the three parts in any order.", at = { 3303, 3211, 0 } },
  { "Runes. Talk to Aubury in Varrock about the rune deal and return to Ali.", done = { { "ROGUETRADER_RUNES", 3 } } },
  { "Open a large casket for Ali with Examine Lock. It is a sudoku with runes, and forcing or picking it always fails. A small casket can be forced or picked.", t = 1 },
  "Blackjacks. Bet the blackjack seller in Pollnivneach that he cannot knock you out in two hits, take both hits, and return to Ali.",
  { "Ask the seller again, choose the cunning plan, pay the Street Urchin 100 coins, talk to the seller after the cutscene, and return to Ali.", t = 2 },
  "Clothes. Give Siamun in Sophanem 3 dyes and return to Ali.",
  { "Give Siamun 3 pelts of one kind (cowhide, wool, snakeskin, grey wolf or bear fur, not noted), and return to Ali.", t = 3 },
})

G[316] = walk(316, {
  "Get court summons one at a time. Pickpocketing Al Kharid warriors is a fast way, at 25 Thieving.",
  { "Win each of the sixteen cases once at the Seers' Village courthouse. Destroy a summons for a case you already did to be able to get another.", at = { 2732, 3469, 0 }, all = Forms.all(316, { 1, 16 }) },
  { "Claim the gavel and 'the Detective' title from the clerk.", at = { 2732, 3469, 0 }, t = 17 },
}, "Some cases only drop once you have done their quest. Subjects set to fish in Managing Miscellania also bring caskets with summons.")

G[1564] = walk(1564, {
  "Start Curse of the Black Stone and play up to the Jade Spider on Goshima. No items needed.",
  "Go to Goshima and open its gate to the east. If the quest is unfinished, say no to searching for the Jade Spider while you sail.",
  "At the house furthest north-east, search the eastern trunk just outside to the north for an azure key.",
  "Go into the Temple of Aminishi (story mode is fine), kill the first monsters and unlock the azure door to the east.",
  "Go north and east through the next door. On the other side, go north-east over the bridge near the shore and dig the mound of sand for a trunk key.",
  "Go back over the bridge into the temple and open the trunk just to the west.",
})

G[1853] = walk(1853, {
  "Search the damaged backpack at the shipwreck on the west coast of Anachronia, next to the fire pit, for the broken compass.",
  "Show it to Irwinsson, who asks you to repair it.",
  "Play Big Game Hunter. The compass arrow turns up at random when you skin a creature.",
  "Use the arrow on the broken compass and give the engraved compass to Irwinsson.",
})

G[4879] = walk(4879, { "Use five bones, meat or fish on the stray dog near the chapel in Fort Forinthry.", "Search the kennel for a gift." })

G[4936] = parts(4936, {
  { "on the table north of the goblin bonfire in the Deserted Mine, in the south-east of Havenhythe.", at = { 4352, 3161, 0 } },
  { "in Geva's house in the north-west of Havenhythe.", at = { 4145, 3478, 0 } },
  { "in a crate upstairs in the house with a pumpkin patch in Amberfell.", at = { 4441, 3353, 1 } },
}, "Take the books by hand. Taken through area loot they do not count.")

G[2114] = walk(2114, {
  "Kill Crystal Shapeshifters for Tarddian Crystals until you can buy a piece of attuned crystal armour from Angof.",
  "Wear it and keep killing them until the ancient elven wedding ring drops.",
  "Use the ring on Angof.",
}, "The ring is 1/1,000 without attuned armour, 1/50 with one piece and 1/10 with the full set.")

G[3104] = parts(3104, {
  "add it to the cramulet. From Enakhra's Lament.",
  "add it to the cramulet. The plain amulet is from Icthlarin's Little Helper, and A Tail of Two Cats enchants it.",
  "add it to the cramulet. From Back to the Freezer.",
  "add it to the cramulet. From Gower Quest.",
  "add it to the cramulet. From Hermit Permits.",
}, "The cramulet itself is a ghostspeak and a monkeyspeak amulet joined during Do No Evil.")

G[3624] = walk(3624, {
  "Wield the primed keris (or its augmented form) and kill 200 elite Profane Scabarites.",
}, "Only the weapon you hold when it dies matters, so you can fight with anything and switch at the end. Bring antipoison. A cannon works, and there is a safespot near the east end of the bridge.")

G[2116] = walk(2116, { "Talk to Professor Oddenstein in Draynor Manor for the 10 eggs and 300 feathers. Finishing Ernest the Chicken now gives them by itself." })

G[2117] = parts(2117, {
  "near fairy ring CLR, at the top of the mountain in the Ape Atoll Agility Course.",
  "at fairy ring ALP, clear the rocks to the north with a pickaxe. It comes out south of Jiggig.",
})

G[2118] = walk(2118, { "With 80 Agility, enter the Apmeken tomb." })

G[3227] = parts(3227, {
  "found in Edgeville Dungeon.",
  "in the Temple of Ikov, near the lesser demons. To get it again you need the Pendant of Lucien.",
  "kill the Mercenary Captain during The Tourist Trap.",
  "the reward for The Tourist Trap. Otherwise search Captain Siad's table in the Desert Mining Camp.",
  "from the explorer locked up in the Black Knight area of Taverley Dungeon, or bought from Siegfried Erkle.",
  "use a knife on the battered book (Elemental Workshop).",
  "from Oziach during Dragon Slayer, sold in the Legends' Guild, or ask the Champions' Guild master.",
  "from the boss of Haunted Mine.",
  "Telekinetic Grab it from the shrine in Nardah (Spirits of the Elid).",
  "from Safalaan, the reward for The Darkness of Hallowvale.",
  "from the Head Mourner at the start of Mourning's End Part II.",
}, "The steel key ring comes from One Small Favour. Right-click each key to add it to the ring.")

G[4996] = walk(4996, {
  "Bring Wolfbane, or a reforged Sunspear in its used state, to Amberfell.",
  "Use it on Ash by the south-eastern barricade, Heywood on patrol around the town, and Rosemary east of the farmer's house.",
  "Use it on Farmer Rowan in the vegetable patch south of the well, Sorrel near the well, and the female villager near the cornfield, outside Heather's Crafting Supplies.",
}, "It only unlocks once Secrets of Amberfell is finished.")

G[317] = walk(317, { "Kill the phoenix again after In Pyre Need." })

G[2331] = walk(2331, { "Restore every Armadylean artefact from the Stormguard Citadel dig site. They are the Armadylean I to III collections." }, "Needs 118 Archaeology. The collection guides are under the Archaeology masteries.")

G[2119] = walk(2119, {
  { "Fly to Taverley. The first trip costs 10 charges.", t = 1 },
  { "Fly from Entrana. It is unlocked by the quest.", t = 2 },
  { "Fly to the Crafting Guild. 20 charges.", t = 3 },
  { "Fly to Varrock. 30 charges.", t = 4 },
  { "Fly to Castle Wars. 40 charges.", t = 5 },
  { "Fly to the Grand Tree. 50 charges.", t = 6 },
}, "Any balloon pilot turns stored logs into charges. Later trips cost a tenth as much.")

G[2120] = walk(2120, { "Bring a charged crystal teleport seed to Eluned. After The Light Within, talk to Islwyn in the Ithell district of Prifddinas instead." })

G[4949] = walk(4949, {
  "Talk to Liat in her smithy at Wendlewick.",
  "Climb the ladder, search the bookcase for Metals: A musing, and read it for torn scroll pieces and an old key.",
  "Take the canoe to Wendlewick (Farm) and follow the river north to the end.",
  { "Unlock the chest behind the waterfall for a schematic.", done = { { "WENDLE_WATERFALL_HAVENSILVER_CHEST", 1 } } },
  "Take the schematic to Liat.",
})

G[2121] = walk(2121, { { "Offer to pay Vanligga Gastfrihet's taxes in Jatizso.", done = { { "FRISD_PUB_FAVOURS", 1 } } }, "After The Fremennik Isles, talk to her again." })

G[2122] = walk(2122, { "With 50 Magic and 50 Prayer, talk to the lesser demon upstairs in the Wizards' Tower and choose Magic or Prayer experience." })

G[2066] = parts(2066, {
  "81 Mining.", "83 Mining.", "85 Mining.", "87 Mining.", "89 Mining.", "91 Mining.", "92 Mining.", "93 Mining.", "94 Mining.", "95 Mining.",
}, "Mine the statues in the Ancient Keldagrim ruins, in the north-west of Keldagrim, north of the library. All ten give 250,000 Mining experience.")

-- B -------------------------------------------------------------------------------------------

G[2346] = walk(2346, { "Restore every Bandosian artefact from the Warforge dig site, 27 in all. They are the Bandosian I to III collections." }, "Needs 119 Archaeology. The collection guides are under the Archaeology masteries.")

G[2124] = walk(2124, {
  "Finish Making History and dig up the treasures its enchanted key leads to.",
  "Finish Meeting History and do the same with the upgraded key.",
  "Feel the key as you walk. It gets warmer as you come closer, and at \"The key is steaming\" you are within 4 squares, so dig there with a spade.",
}, "Both keys count, whatever the description says.")

G[2068] = parts(2068, {
  "from the Gluttonous behemoth, floors 1-11.",
  "from the Bulwark beast, floors 12-17 and 30-35.",
  "from Stomp, floors 18-29.",
  "from the Runebound behemoth, floors 36-47.",
  "from the Hope devourer, floors 51-60.",
}, "The Dungeoneering tutor shows the notes you already have.")

G[3114] = walk(3114, { "Ask Prehistoric Potterington at the Anachronia dinosaur farm about zygomites." })

G[3115] = walk(3115, {
  { "Ask Galgalar, near the incubator, about Seggregation.", t = 1 },
  "Incubate a good egg or compost a bad one until you have a sharp shell shard.",
  { "Show the sharp shell shard to Galgalar.", t = 2 },
}, "Talk to Prehistoric Potterington first (A Hatching Pair).")

G[3116] = walk(3116, {
  { "Ask Ben, near the mystical tree south of the dinosaur farm, about Carestyling.", t = 1 },
  { "Show him some tempered fungal shafts.", t = 2 },
}, "Talk to Prehistoric Potterington first (A Hatching Pair).")

G[3117] = walk(3117, {
  { "Ask Bill, near the mystical tree on the west coast of Anachronia, about Eggsperimentation.", t = 1 },
  "Play the activity until you get Potterington Blend fertiliser, and ignite it for dinosaur 'propellant'. You can also buy the propellant from other players.",
  { "Show the propellant to Bill.", t = 2 },
}, "Talk to Prehistoric Potterington first (A Hatching Pair).")

G[3118] = walk(3118, {
  { "With 95 Fletching (boosts work), ask Salusan about making Elder God arrows.", t = 1 },
  { "Show her any kind of Elder God arrow.", t = 2 },
}, "Talk to Prehistoric Potterington first (A Hatching Pair).")

G[3119] = walk(3119, { "Finish Fibbin' Archery Sequence and Mycomanagement.", "Show Prehistoric Potterington an Elder God arrow." }, "Showing it before the other two are done does nothing.")

G[3430] = parts(3430, {
  { "on the bench next to Kharen. 54 Necromancy.", at = { 1080, 1814, 1 } },
  { "on the deposit box outside the bank. 60 Necromancy.", at = { 1102, 1739, 1 } },
  { "on the rocks directly south of Selene's house. 65 Necromancy.", at = { 1147, 1723, 1 } },
  { "above the water trough on the south side of the owlery. 70 Necromancy.", at = { 1159, 1844, 1 } },
  { "on a gondola west of Ed. 75 Necromancy.", at = { 1104, 1835, 1 } },
  { "on the railing directly west of the smithy. 80 Necromancy.", at = { 1137, 1805, 1 } },
  { "on the gallows in the Hanging Gardens. 85 Necromancy.", at = { 1172, 1783, 1 } },
  { "on the stairs in the clock tower. 90 Necromancy.", at = { 1116, 1798, 1 } },
  { "on the window sill of Selene's house. 95 Necromancy.", at = { 1142, 1735, 1 } },
  { "on a cart at the southern docks, east of Sostratus. 100 Necromancy.", at = { 1079, 1729, 1 } },
  { "on the ledge of Austin's house, north of the smithy. 105 Necromancy.", at = { 1136, 1828, 1 } },
  { "on the edge of the bridge east of the bank. 110 Necromancy.", at = { 1130, 1747, 1 } },
  { "on the boat-shaped balcony of the building north of the clock tower. 115 Necromancy.", at = { 1117, 1813, 1 } },
  { "on the lower rung at the bottom of the stairs in the owlery. 120 Necromancy.", at = { 1153, 1848, 1 } },
}, "Deryn wants all 14. Boosts do not work. If an owl is missing, leave the City of Um and come back after Housing of Parliament.")

G[2125] = walk(2125, { "Bring a redberry pie and a light source to the hole by the white tree at the top of Ice Mountain, and go in.", "Give Ramarno, by the Sacred Forge, the pie." }, "It can be done during Defender of Varrock as well.")

G[2126] = parts(2126, {
  "the broken rune case west of the stairs as you enter. Drakan's medallion teleports right next to it.",
  "the corpse next to the blood altar ruins.",
})

G[5096] = walk(5096, {
  "Talk to Bloodnose, the sang-witch in the shell at the centre of Globin Village.",
  { "Talk to Waterface, the bog witch in the shell at the centre of Linbog Village, for the recipe.", t = 1 },
  "Use a bogwart mushroom on a bowl of water, add a claret crab and a hogfish, and cook the stew.",
  { "Bring the stew to Bloodnose, who does not like it.", t = 2 },
  "Go back to Waterface. In Moonsylvar Wood, get sanguine bear meat from the bear in the Sanguine bear cave (not every kill) and sanguine bark from the creepers in the Sanguine glade.",
  "Give both to Waterface for a Reap 'n' Creep stew.",
  { "Bring it to Bloodnose.", t = 3 },
  { "She then lets you use the nightshade patch in Globin Village.", t = 4 },
  { "Tell Waterface that Bloodnose loved it, for the mushroom patch in Linbog Village.", t = 5 },
}, "Needs Heralds of Crimson finished. Ordinary raw bear meat has the same icon but does not work.")

G[2127] = parts(2127, {
  "at the Life altar. Level 10 in the skill you choose.",
  "at the Life altar. Level 30 in the skill you choose.",
  "at the Life altar. Level 50 in the skill you choose.",
}, "Claim the lamp of each brother. The disk of returning takes you there from any bank.")

G[2128] = walk(2128, {
  "If you make the Relicym's balm yourself, first ask Sithik Ints how to get rid of the disease.",
  "Give Uglug Nar the Relicym's balm.",
})

G[3623] = walk(3623, { "Kill Elite Profane Scabarites until Priest's Notes drops, and read it." })

G[2129] = walk(2129, {
  "Ask Darren Lightfinger in the Thieves' Guild to try the testing dummy again, and agree to teach him some tips.",
  "Pickpocket the dummy Mark 1 again and again, going through the talk after each one.",
})

G[2130] = walk(2130, { "Buy an ancient staff from Eblis for 80,000 coins." })

-- C -------------------------------------------------------------------------------------------

G[3228] = walk(3228, { "Give Lady Henryeta her necklace back, or open Sir Ceril's money pouch. Which of the two you have depends on your choice in Carnillean Rising." })

G[2131] = parts(2131, {
  "from the cave paintings in the Land of Snow.",
  "from the cave paintings in the Land of Snow.",
  "from the cave paintings in the Land of Snow.",
  "5,000 from Explorer Jack, in the Land of Snow or just north of Lumbridge Castle.",
}, "Wizard Isidor upstairs in the Wizards' Tower (fairy ring DIS) takes you to the Land of Snow.")

G[2132] = walk(2132, { "Find Sister Cecilia next to the choir in the Abbey of St. Elspeth Citharede, and tell her to leave or to stay." })

G[4039] = parts(4039, {
  "all at once, so bring part of it noted. Soft porcelain clay works too and is faster, two at a time from the rocks next to the stream.",
  "read the book she gives you.",
}, "Roberta is at the porcelain clay mine at Everlight. Needs 42 Archaeology and 102 Mining.")

G[2133] = walk(2133, {
  { "Replay Broken Home and open the nine temporal chests as you pass them. Each needs a level in every non-elite skill, up to 90.", all = Forms.all(2133, { 1, 9 }) },
  { "Finish a replay without dying. Look through foggy doors first and move fast in purple rooms.", t = 10 },
  { "Finish one without dying and with at most one healing item.", t = 11 },
  { "Finish one in under 37 minutes.", t = 12 },
}, "Did you do the challenges long ago? Ask Maria about replaying and challenges to have them counted.")

G[247] = walk(247, { "In the lobby of the Borehole, talk to Vorago and ask what he is doing here, then \"Can I face you?\"." }, "You do not have to fight.")

G[2134] = walk(2134, {
  { "Take fairy ring DKQ to the Glacor Cave, run north to the exit and on north to Arrav's body, along the wall of the Ice Fortress. Talk to him.", at = { 2902, 3903, 0 }, t = 1 },
  { "Lay him to rest for 3,000 Prayer experience.", at = { 2902, 3903, 0 }, t = 2 },
})

G[2135] = walk(2135, {
  { "Ask Runvastr about his life as a miner.", t = 1 },
  { "Get the miner's diary from him.", t = 2 },
  { "Give the diary to the Wise Old Man in Draynor Village.", t = 3 },
})

G[2136] = parts(2136, {
  "kick it 30 times. 60 Strength.",
  "from the coffins in the Tomb of the Fallen. 40 Strength, and 40 in the combat skill you choose.",
  "from the coffins. 80 Strength and 65 Prayer, without boosts.",
  "just south of the portal as you enter the tomb, next to the tents.",
})

G[2137] = walk(2137, { "Bring 12 cabbage seeds to the cabbage patch on the north side of Edgeville Monastery, and use them on the scorch marks." })

G[2138] = walk(2138, {
  { "Search one of the coffins in the Tomb of the Fallen for all the Templar armour.", all = Forms.all(2138, { 1, 5 }) },
  "Search Dawn's corpse in the tomb for the Skull of Remembrance. Diango can give it back if you lost it.",
  { "Use the skull on Dawn and defeat her for the Dulcin armour.", all = Forms.all(2138, { 6, 10 }) },
})

G[321] = walk(321, {
  "Play any act at Balthazar Beauregard's Big Top Bonanza with 501 to 1,000 points. The acrobat costume comes first, if you do not have all of it.",
  { "Do it again for the tabard.", t = 1 },
  { "And again for the trousers or skirt.", t = 2 },
})

G[2140] = walk(2140, { "Talk to Azzanadra in the Senntisten Temple and tell him what you found out about the elder gods." })

G[2141] = walk(2141, { "Rub the Smithing lamp Squire Asrol gave you for The Knight's Sword. Diango gives it back if you lost it." })

G[2143] = walk(2143, {
  "Wield a regular monkey greegree and ask the monkey minder at Ardougne Zoo to put you in the cage.",
  "Wearing a monkeyspeak amulet, talk to an unattackable monkey until it gets into your backpack. Take off the greegree and talk to the minder to leave.",
  "Walk or take a boat with it. Teleporting makes it disappear, and it cannot be banked. Captain Barnaby at the Ardougne port sails to Brimhaven, near the banana plantation.",
  "Feed it bananas until it spits out a clue scroll, 1/256 each. Do not skip the dialogue, or the banana does not count.",
}, "You must have fewer than 25 medium clue scrolls, or the clue capacity removal.")

G[3221] = parts(3221, {
  "Black knights.",
  "Dagon'hai monks.",
  "Greater demons.",
  "Monks of Zamorak.",
  "Zamorakian mages.",
}, "1/25 from each. A note is picked up by itself.")

G[2144] = walk(2144, { "Wear a ghostspeak amulet and talk to Droalak behind the general store in Port Phasmatys until he is free." })

G[373] = parts(373, {
  "to level 99.", "to level 99.", "to level 99.", "to level 99.", "to level 99.", "to level 99.",
}, "They gain levels in Temple Trekking.")

G[2145] = walk(2145, { "Talk to the Cook in Lumbridge Castle for the 3 sardines and 500 coins. Finishing Cook's Assistant now gives them by itself." })

G[2909] = walk(2909, {
  { "Do From Tiny Acorns.", done = { { "THIGUI_QUEST", 20 } } },
  { "Do Lost Her Marbles.", done = { { "THIGUI_QUEST", 30 } } },
  "Do A Guild of Our Own.",
}, "These are the Thieves' Guild miniquests after Buyers and Cellars.")

G[2146] = walk(2146, { "Talk to General Wartface or General Bentnoze and claim the goblin cower shield." })

G[2147] = walk(2147, { "In Elvarg's lair, open the secret wall from the Crandor side." })

G[3229] = walk(3229, { "Bring Longramble a serving of Tangled toads' legs that you made yourself. A premade ttl does not work." })

G[2808] = walk(2808, { "Finish The Temple at Senntisten, which unlocks the Ancient Curses." })

-- D -------------------------------------------------------------------------------------------

G[2070] = walk(2070, {
  { "Help defeat the boss of a Demon Flash Mob.", t = 1 },
  { "Talk to Brother Celerity in Edgeville Monastery and claim the Malleus daemoniorum.", t = 2 },
})

G[2148] = walk(2148, { "Talk to Daero after Monkey Madness and claim all 110,000 combat experience." })

G[3248] = parts(3248, {
  "search the abandoned chests in the Star Lodge cellar.",
  "search the abandoned chests in the Star Lodge cellar.",
  "search a bookshelf in the cultist footlocker area of the Dungeon of Disorder.",
  "search a bookshelf in the cultist footlocker area of the Dungeon of Disorder.",
  "search a bookshelf in the dungeon area of the Dungeon of Disorder.",
}, "All at the Infernal Source dig site. Read each book. That gives Archaeology experience and uses it up.")

G[2069] = parts(2069, {
  "just before the first lava rock ride, by the World Gate after the Lava Falls teleport.",
  "just before the second lava rock ride.",
  "at the end of the second lava rock ride.",
  "right outside Mah's ritual marker.",
}, "Inspect the four deathstones in Freneskae, during or after Children of Mah.")

G[2150] = walk(2150, { "Ask Brundt the Chieftain about the war against the Daggermouths, three times. Each time gives 150,000 combat experience." })

G[3230] = parts(3230, {
  { "slice open dung kalphites in the Kalphite Nursery, north-west of fairy ring BIQ.", at = { 3215, 3119, 0 } },
  "the same way.",
}, "You need a slash weapon. A bronze scimitar spawns in the south-east of the room. If you had both items already, wear them both instead.")

G[2072] = walk(2072, {
  "Kill the monsters in the Sophanem Slayer Dungeon, or the Magister, until journals drop.",
  { "Read all five of the Magister's journals.", t = 5 },
})

G[2073] = parts(2073, {
  "Commander Zilyana.", "K'ril Tsutsaroth.", "General Graardor.", "Nex.", "Kree'arra.",
}, "A book appears whenever a boss's unique drop is rolled. It lies on the floor as an object, not in the area loot window, so pick it up by hand.")

G[2151] = parts(2151, {
  "on the south side, along the east wall just before it turns diagonal.",
  "on the east side, in front of the northern lava pit.",
  "behind Zamorak's throne.",
}, "The communication device teleports to Zamorak's hideout. Moldark in Edgeville or Diango gives it back. The level is needed in every skill except Invention, Archaeology and Necromancy.")

G[2152] = parts(2152, {
  "next to the entrance to the stalker dungeon, on the west side of Zamorak's hideout. Use the communication device.",
  "in the ruins of Uzer, on the left in the central room.",
  "in the Black Knights' Base in Taverley Dungeon, north of Lord Daquarius's throne.",
  { "on the east side of the ground floor of Zemouregal's fort, reached from Trollweiss Mountain through the Ritual plateau tunnels.", at = { 2840, 3862, 0 } },
  { "south of Barrows, near the entrance to Sliske's lair.", at = { 3579, 3273, 0 } },
}, "The chest in Jerrod's cell does not count.")

G[2153] = walk(2153, {
  "Bring a fully charged engrammeter to Freneskae and operate it. The Elder Halls work, the ritual site does not.",
  "Claim the 25,000 Divination experience from the distorted engrammeter. Kharshai in Rellekka gives it back if you lost it.",
})

G[5098] = parts(5098, {
  { "pickpocket Rhod at the entrance of the Exalted Quarry.", at = { 4576, 3425, 0 } },
  { "search the bookcase upstairs in Bane's Vein Exchange in Heathervein.", at = { 4551, 3476, 1 } },
  { "search a barrel in the north-easternmost ruin in Berylbrook.", at = { 4576, 3354, 0 } },
  { "prise open the giant clam next to Creekjoints, in the south-west of Linbog Village.", at = { 4584, 3252, 0 } },
  { "give Runnynose in Globin Village a bogolin telepearl.", at = { 4692, 3168, 0 } },
  { "on the ground under the snake tail, south-west of the Crimson Gate in Shuruk-Ba. Take the path south near the gate to reach the south side of the red river.", at = { 4725, 3394, 0 } },
  { "search Aurriel's backpack, a few tiles north-east of Aurriel at Divine Fall.", at = { 4647, 3462, 0 } },
}, "In any order. You need one bogolin telepearl.")

G[2074] = walk(2074, {
  "Play the Dominion Tower and collect the twenty different journal pages.",
  "Get the Dominion journal from the strange face while you have a page, and add all twenty.",
}, "If you destroy the journal before it is full, its pages are lost.")

G[2154] = walk(2154, { "Wear Ava's alerter. It points out crates with a bonus elite clue scroll. Search one and take the clue." }, "There are four places the clue can be. It works even with a full set of elite clues.")

G[2075] = walk(2075, {
  "Kill Ripper Demons for the five miner's journals. They come in order, and you must read each before the next can drop.",
  { "Last comes The Diary of Jebediah Omnis.", t = 6 },
}, "1/80 each, and certain at 200, 400, 600, 800, 1,000 and 1,200 kills.")

G[3004] = walk(3004, {
  "Kill any Nodon dragonkin at the Nodon Front in Senntisten until Naressa's journal drops. It is certain after 1,600 kills.",
  "Give it to Naressa south-west of the Cathedral in Senntisten. The Naressa in the Effigy Incubator does not take it.",
})

G[2414] = walk(2414, { "Restore every dragonkin artefact, the Dragonkin I to VII collections." }, "Needs 120 Archaeology. The collection guides are under the Archaeology masteries.")

G[2076] = parts(2076, { "drops from Astellarn.", "drops from Verak Lith." }, "In the Dragonkin Laboratory. Story mode counts and has a 1/10 chance. Otherwise 7/100 alone or 4/100 in a group, and 1/100 more for each kill you have.")

G[2077] = walk(2077, {
  "Kill adamant dragons in the Dragonkin Lair, or in the adamant dragon dungeon in Brimhaven Dungeon.",
  "Read all four journals.",
})

G[3329] = parts(3329, {
  "north from the entrance to the Kal'gerion resource dungeon.",
  "north-west of the camp.",
  "bottom layer, north-west. Reached from the area with the Fremennik ship (Shadow Reef).",
  "top layer, north-west.",
  "bottom layer, north. Reached from the area with the Fremennik ship.",
  "bottom layer, north-east. Reached from the area with the Fremennik ship.",
  "bottom layer, east. Reached from the area with the Fremennik ship.",
  "at the entrance to the Daemonheim peninsula.",
  "west of the entrance to the Daemonheim peninsula.",
  "south-east of where the ring of kinship lands you.",
  "south-east of where the ring of kinship lands you.",
  "south-east of where the ring of kinship lands you.",
  "north-east of the Wilderness entrance, south-west of the south-west excavation site.",
  "north-east of the Wilderness entrance, south-east of the south-west excavation site.",
}, "They have no dot on the minimap. High contrast mode makes them stand out.")

G[2078] = walk(2078, {
  "Take the Dragonkin Primer from the eastern bookcase, next to the locked chest, under Unferth's house in Burthorpe. Keep it in your backpack.",
  "In Brimhaven Dungeon, wield a dragonfire shield and let the iron or steel dragons breathe on you until it is fully charged.",
  { "Go down to the adamant dragons, cleanse the mural with the shield and translate it.", t = 1 },
  "Go back up and charge the shield fully again.",
  { "Take the World Gate to Kethsi, go south-east to the room with the forge, and cleanse and translate the mural there.", t = 2 },
})

return G
