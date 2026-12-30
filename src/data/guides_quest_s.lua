-- Master Quest cape, S to Z: everything on its list that is not itself a quest, written from the
-- RuneScape Wiki. Format: see src/guides.lua.
local Forms = require("src/data/guide_forms")
local walk, parts = Forms.walk, Forms.parts
local G = {}

-- S -------------------------------------------------------------------------------------------

G[2369] = walk(2369, { "Restore every Saradominist artefact from the Everlight dig site, 31 in all. They are the Saradominist I to IV collections." }, "Needs 117 Archaeology. The collection guides are under the Archaeology masteries.")

G[2101] = walk(2101, {
  { "Ask lead archaeologist Abigail at the Ullek ruins about the research. The notes only drop after that.", at = { 3409, 2812, 1 } },
  { "Collect all 19 scabarite notes, which are monster drops. Your list below shows which are still missing.", all = Forms.all(2101, { 2, 20 }) },
  { "Give the finished research to Abigail.", at = { 3409, 2812, 1 }, t = 1 },
}, "If Abigail refuses, talk to the High Priest of Scabaras. You may have missed the notes given out during the quest.")

G[3242] = walk(3242, { "After Observatory Quest, claim the jug of wine from the Observatory assistant." })

G[2206] = walk(2206, {
  "Enter the cave south of the Rimmington mine, not the Grotworm Lair east of it. Swim through the first acid pool. 50 Constitution.",
  "Go through the only door, then west, south, east and north.",
  { "Read the ancient writings on the north wall.", t = 1 },
  { "Swim through the second acid pool (80 Constitution, 45 damage in all) and read the writings on the south wall.", t = 2 },
})

G[2102] = walk(2102, { "In the edimmu resource dungeon, search the Dragonkin altar for Vicendithas' Scribblings." })

G[4935] = parts(4935, {
  { "in a crate in Geva's cabin.", at = { 4150, 3481, 0 } },
  { "in a crate in the goblin camp in the Deserted Mine.", at = { 4339, 3154, 0 } },
  { "in a crate in the ruins south of Raz's hut.", at = { 4290, 3383, 0 } },
  "in a crate north of Odds, inside Hollow Hill.",
  { "in a desk upstairs on Eastfold Farm.", at = { 4317, 3225, 1 } },
  { "in the outhouse near Geva's cabin.", at = { 4137, 3466, 0 } },
  { "in a bookcase in Raz's hut.", at = { 4282, 3432, 0 } },
  { "in a bookcase upstairs at the Shrine of Inanna.", at = { 4265, 3200, 1 } },
  { "in the gravestone south-west of the Deserted Mine.", at = { 4334, 3117, 0 } },
}, "Return the finished book to Raz in the hut.")

G[2103] = walk(2103, {
  { "Train at the skilling spots in the Empty Throne Room until you get a Senntisten scroll. Empowered resources are much better for it.", done = { { "FOTG2_DIGSITE_RELICS_COLLECTED", 4 } } },
  "Give each scroll to Celia Diggory at the top of the room to be translated. Four different ones in all.",
})

G[2208] = parts(2208, { "loot it in Ashdale.", "loot it in Ashdale.", "loot it in Ashdale." }, "During A Shadow over Ashdale. Afterwards, claim what you missed from Gudrik.")

G[3243] = walk(3243, { "Finish the Tortle Combat miniquest.", "Enter the Abyss with the Mage of Zamorak north of Edgeville, go to the centre near the dark mage, and talk to Edvard." })

G[265] = walk(265, {
  { "Bring the Odd Old Man, at the quarry west of Paterdomus, all 27 bones on the Rag and Bone Man wish list. Clean them with 27 pots of vinegar and 27 sets of logs. 40 Slayer.", t = 1 },
  { "Finish the Fur 'n Seek wish list, on the wall of the same shack. 78 Slayer.", t = 2 },
  { "Defeat the skeletal horror once.", done = { { "RAG2_FIGHT_COMPLETE", 1 } } },
  { "Have the Odd Old Man rebuild it.", t = 3 },
}, "The list on the shack shows the bones you still need. You can hand them in a few at a time.")

G[3244] = walk(3244, {
  { "Talk to Relomia in Draynor Village and choose to replay Sliske's Endgame.", at = { 3093, 3263, 0 } },
  "Tick \"Replace maze with interactions only\" and continue. Do not skip to the maze. Choose to keep the reward, or it will not count.",
  "Say you want to declare your allegiance now, then play the quest through. The invitations and all fights are needed. The interactions in the maze can be skipped.",
})

G[3435] = walk(3435, { "Put The Shadow Realm and Zorgoth's Journal in your backpack. Both can be reclaimed from your house bookcase.", "Go to Vorkath at the Reflection Pool in the City of Um." })

G[2104] = parts(2104, {
  "search the boulder inside the house.",
  "search the crystal formation west of the stairs.",
  "search the northernmost bushes, next to the pile of 3 rocks.",
}, "All on Tarddiad, after The Light Within. High contrast mode shows what can be searched.")

G[2211] = walk(2211, {
  "Take the portal to Yu'biusk east of Goblin Village and run south-west to the northern tent of the goblin camp.",
  "Search Yelps's chest for the cash bag. If you spared Yelps in The Mighty Fall, the bag is in your bank. Open it.",
})

G[2105] = parts(2105, {
  "from Plane-freezer Lakhrahnaz, floors 6-11.",
  "from Night-gazer Khighorahk, floors 26-29.",
  "from Shadow-Forger Ihlakhizan, floors 30-35.",
  "from Flesh-Spoiler Haasghenahk, floors 42-47.",
  "from World-gorger Shukarhazh, floors 54-60.",
}, "The Dungeoneering tutor shows the notes you already have.")

G[2212] = walk(2212, { "With 99 Runecrafting, loot pure essence from Archmage Sedridor's chest until you have taken 24,750." }, "All 30,525 needs 110 Runecrafting, but the achievement does not.")

G[1845] = parts(1845, {
  "west of Cricket the ancient zygomite.",
  "north-west of the northern start of the Agility course, down the stairs north-west of the base camp.",
  "just south of Laniakea, in the ruins on the south-east peninsula.",
  "just south-west of Leonard the ancient zygomite, south-east of the canyon mine.",
  "just south of Penny the ancient zygomite, in the easternmost ruins.",
}, "The statue in the base camp does not count.")

G[2209] = parts(2209, {
  { "western ruins, level 22 Wilderness. 50 Farming.", at = { 2992, 3697, 0 } },
  { "the Forgotten Cemetery, level 30. 50 Prayer.", at = { 2981, 3757, 0 } },
  { "the magic axe hut, level 55. 38 Attack.", at = { 3191, 3956, 0 } },
  { "eastern ruins, level 28. 45 Farming.", at = { 3232, 3736, 0 } },
  { "the Chaos Temple, level 12.", at = { 3243, 3609, 0 } },
  { "Dark Warriors' Fortress, level 14. The portal is invisible. 80 Defence.", at = { 3030, 3631, 0 } },
  { "the Rogues' Castle, level 53. The portal is invisible. 60 Thieving.", at = { 3290, 3939, 0 } },
  { "the castle ruins by the entrance to the Dragonkin Laboratory. 45 Smithing.", at = { 3373, 3895, 0 } },
}, "Wear Jennica's ring, stand in or next to each portal and operate the ring. Boosts do not work. All of it is in the Wilderness.")

G[2210] = walk(2210, {
  "Take a crate of supplies from Commander Denulth in Burthorpe to the Ambush Commander, five times.",
}, "The trips need combat level 10, 12, 14, 16 and 18. Each gives 3 small lamps.")

-- T -------------------------------------------------------------------------------------------

G[2106] = walk(2106, { "In the Dragonkin Laboratory, find and inspect all 22 dragonkin research notes. Your list below shows which are still missing." }, "Story mode counts.")

G[3226] = walk(3226, {
  { "Get the knight's notes from the dying knight just outside the God Wars Dungeon.", at = { 2910, 3730, 0 } },
  "Take them to Sir Tiffy Cashien in Falador Park.",
})

G[2213] = walk(2213, { "At a bank, use the scan option of the disk of returning and go Behind the Scenes.", "Ask Tim or Crunchy, at a table near the bar, to see the world with you." })

G[2214] = walk(2214, { "After Cabin Fever, talk to Bill Teach in the Green Ghost Inn in Port Phasmatys about something else and claim 10,000 coins." }, "The completion message may not appear.")

G[2015] = walk(2015, { "Enter the Grand Library of Menaphos." })

G[2107] = walk(2107, {
  "In the Temple of Aminishi, take the 7 diary pages in the first room.",
  "Take the 4 in the second room. One is on an upper walkway and needs Telekinetic Grab.",
  "Take the 8 in the third room. One is below a staircase and needs Telekinetic Grab.",
  "Take the 3 in the fourth room.",
}, "Story mode counts. Use the standard spellbook.")

G[3086] = walk(3086, {
  "Upgrade the Pontifex shadow ring to tier 6 with 1,000 resonant anima each of Bik, Ful, Jas and Wen.",
  "Take another 5,000 of each to Wahisietel at the cathedral in Senntisten to overcharge the ring.",
}, "Tradeable anima counts as well. That is 6,000 of each in all.")

G[3245] = walk(3245, {
  "Enter the tunnel south of the Eagles' Peak lodestone. If you never finished Char's training, do it once.",
  "Take one of the four fire creatures floating along the edge of the cave.",
}, "If you already have one, dismiss it and take it again.")

G[2108] = walk(2108, {
  { "Collect 110 unique souls and put them in the chest at the centre of the sunken pyramid.", done = { { "SLAYER_POD_MURALS_VISIBLE", 6 } } },
  "Look at each mural when it is uncovered and finish the talk with Faiza. The next one only opens after that.",
}, "The Slayer Codex shows how many souls you have.")

G[4034] = walk(4034, { "Defeat the Arch-Glacor until the Journal of Fell Arnessen drops." })

G[4921] = walk(4921, {
  "Talk to Dalia at the farm west of the Shrine of Inanna.",
  "Ask Adam, north of the well in Wendlewick, about Dalia's lute, with a free backpack space for the blueprint.",
  "With the blueprint, 3 yew logs and 10 maple logs in your backpack, fletch the unstrung lute. 40 Fletching.",
  "Get 15 sinew by cooking raw beef on a range and choosing sinew. Do not spin it.",
  "String the lute and take it to Dalia.",
})

G[2109] = parts(2109, { "drops from the Sanctum Guardian.", "drops from Masuta the Ascended." }, "In the Temple of Aminishi. Story mode has the best chance, 10/100 plus 1/100 for each normal mode kill.")

G[4995] = walk(4995, { "In Amberfell, read The Tale of Hawthorn from the bookcase on the north side of the east wall in Fern's house, or from the one upstairs in the house just north of the bank." })

G[3155] = walk(3155, { "In the Zamorakian Undercity, find and inspect all 22 burnt pages. Your list below shows which are still missing." }, "Bring runes for Telekinetic Grab. Some pages cannot be reached without it.")

G[399] = walk(399, { "Bring a TokHaar-Kal-Ket, a TokHaar-Kal-Mej and a TokHaar-Kal-Xil to TzHaar-Mej-Jeh in the main plaza of TzHaar City and agree to destroy them." }, "The capes are lost for good. The TokHaar-Kal-Mor is not needed.")

G[3010] = walk(3010, { "Enter the Colosseum gateway at the west end of the Nodon Front in Senntisten for the first time and watch the cutscene." })

G[3112] = walk(3112, {
  { "Train at the stonemason (stone) until you remember its story.", t = 1 },
  { "Train at the tannery (hides).", t = 2 },
  { "Train at the fishery (clay).", t = 3 },
  { "Train at the fletcher's hut (wood).", t = 4 },
  { "Train at the apothecary (leaves).", t = 5 },
  { "Train at the hunting lodge (vines).", t = 6 },
}, "Inside the Dream of Iaia. Each experience drop has a 1/800 chance of progress, and each story takes three. Talk to the workers as you go. Putting in resources for one drop at a time uses far fewer of them.")

G[2215] = walk(2215, {
  "Take the Land of Snow portal on White Wolf Mountain, north-west of Taverley, to Yeti Town (the Violet is Blue version).",
  "Thaw the impling in the crate south-east of the bonfire. 20 in every non-elite skill.",
  "Thaw the one in the well south of Peggy's house, south of the bonfire. 40 in each.",
  "Thaw the one in the barrel at the docks in the south-west. 60 in each.",
  "Thaw the one in the cart north-west of the bonfire. 80 in each.",
}, "Boosts do not work.")

G[3514] = parts(3514, {
  "drops from Vermyx, Brood Mother.", "drops from Kezalam, the Wanderer.", "drops from Nakatra, Devourer Eternal.",
}, "In the Sanctum of Rebirth. The chance grows with every kill, and it is certain at 16.")

G[4926] = walk(4926, {
  "Talk to Banker Nathan at the bank in Wendlewick, then ask Adam about the trade venture.",
  { "Go far north and talk to Geva. Light the beacon on the peak north of there.", done = { { "WENDLE_EXPLORATION_BANK_LOOKOUT_SUBQUEST", 3 } } },
  { "Tell Adam.", t = 1 },
  { "Talk to Maya at the fish farm.", done = { { "WENDLE_EXPLORATION_BANK_BOAT_SUBQUEST", 1 } } },
  { "Push Maya's boat into the river, between Hollow Hill and the Wendlewick (Farm) canoe station.", at = { 4349, 3374, 0 }, done = { { "WENDLE_EXPLORATION_BANK_BOAT_SUBQUEST", 2 } } },
  { "Find it on the beach east of Maya and repair it with 30 iron nails. Better nails do not work.", at = { 4129, 3295, 0 }, done = { { "WENDLE_EXPLORATION_BANK_BOAT_SUBQUEST", 4 } } },
  { "Talk to Maya, and to Adam again.", t = 2 },
  { "Tell Nathan.", t = 3 },
})

G[2216] = walk(2216, { { "With 300 quest points, talk to Xenia at the Lumbridge graveyard, or to Wizard Ilona after Heart of Stone, and claim the helmet of trials.", at = { 3244, 3198, 0 } } })

G[2217] = walk(2217, {
  { "Scan with the old necklace and dig for the first trinket near the entrance to Castle Drakan.", at = { 3588, 3362, 0 } },
  { "Dig for the second in the garden of Fenkenstrain's Castle.", at = { 3551, 3558, 0 } },
  { "Dig for the third near the beacon south of Paterdomus.", at = { 3406, 3467, 0 } },
  { "Dig for the fourth just north of Aggie's house in Draynor Village.", at = { 3085, 3265, 0 } },
  { "Dig for the fifth near the grapple tree on Catherby beach.", at = { 2838, 3441, 0 } },
  "Combine them with the old necklace.",
}, "Digging at the exact place works below 50 Dungeoneering too. Each trinket gives 10,000 Dungeoneering experience.")

G[2218] = parts(2218, {
  { "talk to Tamayu.", at = { 2800, 3057, 0 } },
  { "talk to Tinsay.", at = { 2790, 3054, 0 } },
  { "talk to Tiadeche.", at = { 2781, 3057, 0 } },
})

G[3246] = walk(3246, {
  "Start Icthlarin's Little Helper.",
  "Talk to Klenter just south of Pyramid Plunder with a ghostspeak amulet or cramulet on.",
  "Put the canopic jar back in its place during the quest.",
}, "The two can be done in either order.")

-- U to Z --------------------------------------------------------------------------------------

G[2220] = walk(2220, { "After The Dig Site, claim the Codex Ultimatus from Terry Balando at the Exam Centre and read it." }, "You need 75 Attack, Ranged or Magic, or 91 Constitution, to get it.")

G[2110] = walk(2110, { "In The Shadow Reef, collect all 22 waterlogged scraps. Your list below shows which are still missing." }, "Story mode counts. Bring runes for two casts of Telekinetic Grab.")

G[2221] = walk(2221, {
  "From the south-west docks of the Ports district in Menaphos, have Portmaster Kags take you to Crondis's pyramid.",
  "With 80 Constitution, go in and swim through the underwater tunnel in the water to the east.",
})

G[2219] = walk(2219, { { "After Observatory Quest, talk to the Spirit of Scorpius near the entrance to the Ourania altar, north of the Observatory.", at = { 2465, 3227, 0 } } })

G[2222] = walk(2222, {
  "Enter the Uzer Mastaba and choose to explore the temple.",
  "Go north and west through the imposing door, then down the stairs just south. If you end up near Senliten, cross the puzzle to the north.",
  "Follow the tunnel east past the small scarabs and enter the uninviting hole.",
  "In the second scarab cavern, enter the uninviting hole directly south.",
})

G[2223] = walk(2223, { "Kill 1,300 black knights. The very south of Taverley Dungeon is the best place, with a cannon and area attacks." }, "An Elite Black Knight counts as 12.")

G[2224] = walk(2224, {
  { "Take the jade statuette from room 3 of the Lumbridge Catacombs.", t = 1 },
  { "Take the topaz one from room 6.", t = 3 },
  { "Take the sapphire one from room 8.", t = 5 },
  { "Take the emerald one from room 9.", t = 7 },
  { "Take the ruby one from room 10.", t = 9 },
  { "Take the diamond one from room 11.", t = 11 },
  { "Give all six to Xenia, or to Wizard Ilona after Heart of Stone.", all = Forms.all(2224, 2, 4, 6, 8, 10, 12) },
})

G[2225] = walk(2225, {
  "With a light source, go down the trapdoor in the Lumbridge Castle kitchen and squeeze through the hole to the east.",
  "Pick up the brooch near Kazgar, and follow Kazgar to the Dorgeshuun Mines.",
  "Use the brooch on Mistag.",
})

G[2226] = walk(2226, {
  "Train Divination in the Elder Halls in Freneskae and catch elder chronicles.",
  "Hand in 100 of them at the monument in the Guthixian ruins, or offer them from your backpack. Putting them in the energy rift does not count.",
}, "Mahjarrat Memories can use the memories you collect here. A pontifex observation ring brings more chronicles, and the elder divination outfit can double them.")

G[2385] = walk(2385, { "Restore every Zamorakian artefact from the Infernal Source dig site, the Zamorakian I to IV collections." }, "Needs 116 Archaeology. The collection guides are under the Archaeology masteries.")

G[2402] = walk(2402, { "Restore all 52 Zarosian artefacts from the Kharid-et and Senntisten dig sites, the Zarosian I to VII collections." }, "Needs 118 Archaeology. The collection guides are under the Archaeology masteries.")

return G
