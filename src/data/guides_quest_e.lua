-- Master Quest cape, E to K: everything on its list that is not itself a quest, written from the
-- RuneScape Wiki. Format: see src/guides.lua.
local Forms = require("src/data/guide_forms")
local walk, parts = Forms.walk, Forms.parts
local G = {}

-- E -------------------------------------------------------------------------------------------

---Player-owned port trios: each adventurer's own story first, then three voyages together.
local function trio(id, who, voyages)
  return walk(id, {
    ("Finish the story voyages of %s in your player-owned port."):format(who),
    "Keep at least two of the three in port. Their shared voyages then turn up one after the other.",
    "Finish " .. voyages .. ".",
  }, "You can work on several trios at once.")
end
G[4882] = trio(4882, "the Architect, the Chef and the Trapper", "Reinforcement (11,500 morale and combat), Once More Into the Breach (20,000 combat) and Recipe Number 132 (12,000 of each)")
G[4883] = trio(4883, "the Tengu, the Memory and the Exile", "Lament of the Sea (12,500 morale and seafaring), Gu (30,000 morale) and Guardians of the World (18,000 of each)")
G[4881] = trio(4881, "the Biologist, the Missionary and the Convict", "Hull Down On The Horizon (20,000 morale), A Concerted Effort (10,000 of each) and The Defiance of Hyu-Ji (12,000 of each)")
G[4880] = trio(4880, "the Whaler, the Assassin and the Occultist", "Meet the Partner - Again (11,500 morale and seafaring), In Memory of Kirau (20,000 morale) and Assault on Paradise (12,000 of each)")

G[2155] = walk(2155, {
  { "Finish Eagles' Peak, which opens the Eagles' Peak and Rellekka routes.", t = 1 },
  { "Go to the Feldip eyrie from the outside and use a teasing stick, garden cane or thatch spar to help a jungle vine grow. Come back in about 40 minutes.", t = 3 },
  { "Go to the desert eyrie from the outside, east of the Dominion Tower, and push away the boulder. 45 Strength.", t = 4 },
  { "Finish Back to my Roots for the Karamja route.", t = 5 },
}, "You do not need to build the rope racks.")

G[2079] = parts(2079, { "buy it from Commander Connad.", "buy it from Commander Connad." }, "The two cost 50 honour points together, in any Barbarian Assault role.")

G[2156] = walk(2156, { "Talk to Idria directly after While Guthix Sleeps, or to Silif in the White Knights' Castle in Falador later, and watch the cutscene." }, "Silif must be in the same room as Surok Magis, the one with the cell. Otherwise wait for Silif to walk back in.")

G[2157] = walk(2157, {
  "Talk to Azzanadra in the Senntisten Temple about Zaros's return.",
  { "Rub the survivor's lamp three times.", t = 1 },
  { "Talk to Ali the Wise in the northernmost house in Nardah (fairy ring DLQ, then south) about Zaros returning, and rub the prismatic lamp.", at = { 3421, 2938, 0 }, t = 2 },
})

G[2080] = walk(2080, { "Upstairs in the Keldagrim Library, north of the palace, search the only bookcase without a ladder on it." })

-- F -------------------------------------------------------------------------------------------

G[5097] = walk(5097, {
  "Get a memory stone from Aurriel at the Divine Fall, east of Heathervein.",
  "Carry it while you harvest the winged unicorn colossus nearby. Once it is charged it picks one of the seven murals.",
  "Take it there without teleporting, though canoes are fine. You get every mural once before the order starts again.",
  { "Bat, in the southern half of Shuruk-Ba.", at = { 4738, 3369, 0 }, t = 1 },
  { "Fox, west of Globin Village at the south edge of Fenmoor. Canoe to Linbog Village.", at = { 4608, 3167, 0 }, t = 2 },
  { "Millipede, south of the Shrine of Inanna. Canoe to Wendlewick (Grotto) and go west.", at = { 4222, 3165, 0 }, t = 3 },
  { "Spider, on the hilltop above Hollow Hill. Canoe to Wendlewick (Farm).", at = { 4334, 3471, 0 }, t = 4 },
  { "Tree, west of Berylbrook. Canoe to Amberfell, climb the barricade and go east.", at = { 4502, 3335, 0 }, t = 5 },
  { "Unicorn, south of the entrance to Shuruk-Ba, south from Divine Fall.", at = { 4672, 3350, 0 }, t = 6 },
  { "Wolf, outside the Exalted Quarry. From the Heathervein canoe go south-west, then west along the quarry wall.", at = { 4522, 3419, 0 }, t = 7 },
}, "Destroying a stone does not change which mural it wants.")

G[3330] = parts(3330, {
  { "talk to the ferryman at the ritual site.", at = { 1040, 1751, 1 } },
  { "talk to the ferryman by the boat tours.", at = { 1091, 1830, 1 } },
  { "talk to the ferryman by Soul Supplies.", at = { 1085, 1783, 1 } },
  { "talk to the ferryman by the bank.", at = { 1095, 1723, 1 } },
  { "talk to the ferryman by the dark portal.", at = { 1166, 1849, 1 } },
})

G[4920] = walk(4920, {
  "Talk to Reuben at the tannery north of Marigold Farm.",
  { "Talk to Tali at the watchtower excavation site in Hollow Hill and say that Reuben is looking for her.", at = { 4325, 3469, 0 }, done = { { "WENDLE_TANNER_TALIA_FOUND", 1 } } },
  "Go south to the giant camp excavation site. Take Tali's mattock in the ruins, the brush east of the campfire, and the journal just west inside the giant cave.",
  "Bring them to Tali, then talk to either of them back at the tannery.",
})

G[2158] = parts(2158, {
  "search the mushroom patch in the south-east of Shredflesh's cave (fairy ring ALP). 85 Herblore and 24 free backpack spaces.",
  "use 8 willow logs on the spent campfire on the island at fairy ring DIP. 85 Firemaking.",
}, "Boosts do not work for either.")

G[3231] = walk(3231, { "In Taverley Dungeon, kill the jailer for the jail key.", "Open the cell and tell Velrak the explorer to escape." })

G[331] = walk(331, {
  "Take part in the Effigy Incubator encounter 12 times. You do not have to make an effigy.",
  "Ask Vicendithas about the research, and what was learned from it.",
}, "After Extinction, 50,000 of each Anachronia resource (300,000 in all) buys a chapter instead of an encounter.")

G[2159] = parts(2159, {
  "give Mabel the ring back.",
  "chop down the tree with a guard, for 5,000 coins.",
}, "Both done and still not complete? Watch the Wizards' Tower cutscene through the Wise Old Man's telescope.")

G[2081] = walk(2081, { "Kill adamant and rune dragons, and add the ten pages they drop to Forcae's journal." })

G[2160] = walk(2160, { "After the Sheep Shearer miniquest, talk to Fred the Farmer for another 1,940 coins." })

G[3232] = walk(3232, { "At The Asp & Snake Bar in Pollnivneach, ask Faisal the Barman to tell Traitorous Hesham that someone has poisoned the drink." })

G[3428] = walk(3428, {
  "Every Wednesday, talk to Thalmund just south of the smithy in the City of Um. You do not have to finish the conversation.",
  "Do it in seven different weeks.",
})

-- G -------------------------------------------------------------------------------------------

G[2161] = parts(2161, {
  "enter the throne room of the Empyrean Citadel, walk to the middle and then walk away. Sliske appears on the stage and gives you the sight of the ring of visibility for good.",
  "take the Sixth-Age circuit to the Guthixian High Druid, who adds the teleport to the World Gate.",
}, "Sliske only appears after The General's Shadow, Ritual of the Mahjarrat, The World Wakes and Fate of the Gods.")

G[5089] = walk(5089, {
  "Get buggy mush, animal feed that you take back out of a farm trough filled only with insects.",
  { "Use one on Aurora at the bottom of the Exalted Quarry.", at = { 4555, 3430, 0 } },
})

G[1617] = walk(1617, { { "Enter the God Wars Dungeon. The dying knight lies just outside the entrance.", at = { 2910, 3730, 0 } } })

G[2722] = parts(2722, {
  "55 Hunter.", "60 Hunter.", "65 Hunter.", "70 Hunter.",
}, "Catch one of each on Mazcab and give them to Arod the environmentalist in the south-east of Otot. All four together give a 15,000 experience Hunter lamp and 250 reputation.")

G[2082] = walk(2082, {
  "Find the five stone fragments scattered around Mazcab. Your list below shows which are still missing.",
  "Hand them in at the ancient statue in the southern part of the goebie graveyard.",
})

G[2162] = walk(2162, {
  "Wear the full Darkmeyer or House Drakan outfit in Darkmeyer, so the vyres do not attack you.",
  "Raise your reputation to 100%. Killing captured Meiyerditch citizens (level 1) is the fastest way, 2 reputation each.",
  { "If the bar stops, talk to one of the guards about the next tier.", t = 1 },
})

G[3233] = walk(3233, {
  { "Bring bowls to Maggie's caravan north of Draynor Village. Use one on the cauldron and drink the goulash.", at = { 3082, 3297, 0 } },
  "Do it ten times.",
}, "The setting that destroys empty bowls after eating gets in the way. Turn it off first.")

G[3513] = walk(3513, {
  "In the Sanctum of Rebirth, take and inspect all eleven crumbling pages. Your list below shows which are still missing.",
}, "Bring runes for Telekinetic Grab. Some pages cannot be reached without it.")

G[2083] = walk(2083, { "Take Grondaban's stalker notes near the portal in the north of the stalker dungeon, on the west side of Zamorak's hideout." })

G[2163] = parts(2163, {
  "engrave the ruby bracelet. 42 Crafting.",
  "engrave the dragonstone necklace. 72 Crafting.",
  "engrave the onyx amulet. 90 Crafting.",
}, "Ask Dororan for each job, in the house south of the Grand Exchange. The jewellery is provided.")

G[2544] = walk(2544, {
  "In the Hall of Memories, fill the memory-storage bots with core memories.",
  "Right-click the Archivist, choose Archive, pick a bot and finish the whole dialogue. Do it for each of the five memories.",
}, "Or catch the core memory fragments that sometimes appear and put them on the six plinths. When all six are full, inspect the bud in the centre.")

G[5009] = walk(5009, { "Restore every Guthixian artefact from the Moonrise dig site, the Guthixian I and II collections." }, "Needs 88 Archaeology. The collection guides are under the Archaeology masteries.")

-- H -------------------------------------------------------------------------------------------

G[2164] = walk(2164, {
  "Ask Simon Templeton, outside the Agility Pyramid, about that little job.",
  "In Sophanem, search the anonymous looking door of Pyramid Plunder.",
  "Tell the guardian mummy you would rather talk about artefacts a bit more.",
})

G[3515] = parts(3515, {
  "mine either rock until you find the entry.",
  "mine either rock until you find the entry.",
  "mine either rock until you find the entry.",
  "mine either rock until you find the entry.",
  "mine either rock until you find the entry.",
  "mine it until you find the entry.",
  "mine either rock until you find the entry.",
  "mine any primal rock outside the Daemonheim dungeons.",
  "in Doric's cave, down the stairs in Doric's hut.",
}, "If the stairs in the hut are missing, turn textures off and on again.")

G[4950] = walk(4950, { "After Hermit Permits, talk to grocer Hannah and take the 1,000 coins." })

G[2084] = walk(2084, {
  "Take Herbi Flax's diary from the shelf in a ruined house in the south-west of Mort'ton, the first one with vials on the floor when you come from Burgh de Rott.",
  "After Shades of Mort'ton, give it to the Apothecary in Varrock.",
})

G[2165] = walk(2165, {
  "Climb down the well north-west of the Kalphite Hive entrance.",
  "Take the tunnel on the east side all the way through.",
  "In the last room, mine the crack and go down for the Scabaras mask and the Was.",
})

G[3061] = walk(3061, {
  "Train at any skilling spot in the Senntisten graveyard until you have The Great Beast, Kings and Queens, A Life in Colour and The Massacrer of Moles.",
  "Read all four.",
}, "Needs 88 in one of Fishing, Hunter, Mining or Woodcutting. Gorvek near the entrance gives back books you destroyed.")

G[2085] = walk(2085, {
  "Do Dungeoneering floors. A mysterious chronicle has a 1/4 chance to be there at the end of each.",
  "Pick up all thirty. Your list below shows which are still missing.",
}, "Small floors at low complexity are quickest. The Dungeoneering tutor shows the ones you have.")

-- I -------------------------------------------------------------------------------------------

G[2166] = walk(2166, {
  { "Blaze Sharpeye, south of Paterdomus.", t = 1 },
  { "Squire Fyre, north-west of the Silvarea quarry.", t = 2 },
  { "Orry, slightly south-east of the Fort Forinthry lodestone.", t = 3 },
  { "Ube, in level 1 Wilderness. Give a white tree fruit first.", t = 5 },
  { "Then the macaw pouch for Ube. The giant rats interrupt the talk, whatever your level.", t = 4 },
  { "Waldo, in level 2 Wilderness. Needs the Grand Exchange tutorial.", t = 6 },
  { "Gjalp, in Edgeville. Needs all four floors of the Stronghold of Security.", t = 7 },
  { "Brother Fintan, north-west of the Edgeville lodestone.", t = 8 },
  { "Stubthumb, in Goblin Village. Give a davy kebbit hat first.", t = 10 },
  { "Then the macaw pouch for Stubthumb.", t = 9 },
  { "Doronbol, reached from Burthorpe. Wear a catspeak amulet, and bring a hammer and 2 iron bars if you were never there. Needs A Tail of Two Cats.", t = 11 },
  { "Crate, in level 13 Wilderness. Give a raw or cooked lava eel first, also if you gave one before. Bring 2 planks and 4 nails if you were never there.", t = 13 },
  { "Then the macaw pouch for Crate.", t = 12 },
  { "Egg, reached from Trollheim. Needs Troll Romance and My Arm's Big Adventure.", t = 14 },
  { "Nanuq, by the entrance to the God Wars Dungeon.", t = 15 },
}, "Use a macaw pouch on each beacon keeper, 12 in all.")

G[2176] = walk(2176, {
  "Buy chimp ice for 100 coins from the chimp ice chimp at the monkey colony in the Kharidian Desert.",
  "Freeze it with the Freeze option or an Ice spell of the Ancient Magicks, so it does not melt.",
  "Deliver it to King Awowogei on Ape Atoll, 25 times.",
})

G[2167] = walk(2167, {
  "Bring a real pet cat or kitten to Klenter's Pyramid. Cats that only exist in the Pets window do not work.",
  "Walk diagonally between the wall crushers. Next to the last one, go three steps east, one south-east, then east to the chest.",
  "Loot the chest.",
})

G[2168] = walk(2168, { "Clean uncleaned finds in the Varrock Museum until you get a clean necklace.", "Talk to one of the archaeologists there." })

G[2169] = parts(2169, { "talk to Bruce in Edgeville.", "inspect the furnace in Edgeville." })

G[2171] = parts(2171, {
  "75 Constitution.",
  "75 in the skill you choose.",
  "75 Thieving.",
  "80 combat.",
}, "Talk to the statue of Death in the Empyrean Citadel, reached with the invitation box. You get every reward you have the level for at once.")

G[2170] = walk(2170, {
  "Enter the tunnel south of the Eagles' Peak lodestone, talk to Char to start a training session and pick up the pitch can.",
  "Light fires in the pattern of the Zaros symbol. On a grid of columns a to g and rows 1 to 7, that is d1, d2, c3, e3, a4, b4, d4, f4, g4, c5, e5, d6 and d7.",
})

G[3234] = walk(3234, { "Wear a catspeak amulet or cramulet, and give Bob the cat the collar from Ritual of the Mahjarrat." })

local BOOK = "restore the damaged book with that god's 4 pages, then copy it at the table."
G[3235] = parts(3235, { BOOK, BOOK, BOOK, BOOK, BOOK, BOOK }, "Jossik at the Lighthouse sells damaged books for 5,000 coins. Use a restored one on the book-making table in the Abbey of St. Elspeth Citharede and do each action from top to bottom. Each takes 200 prayer points, and the altar is nearby. Needs 60 Prayer and 60 Crafting.")

G[2172] = walk(2172, { "Kill vyres and burn 500 of their corpses in the Columbarium." }, "Kills with the Sunspear do not count.")

G[268] = walk(268, {
  { "Wearing a ring of visibility and a ghostspeak amulet, talk to Valdez near Glarial's tombstone, north-west of the Fishing Guild.", at = { 2555, 3444, 0 }, t = 1 },
  { "Rennard is at the wrecked ship in level 55 Wilderness, in the Wilderness Bandit Camp (you need a skull there), or in the bar of the desert Bandit Camp.", t = 2 },
  { "Kharrim is at the Chaos Temple hut in level 38 Wilderness, in the Graveyard of Shadows, or at the end of the Lava Maze (bring a knife).", t = 3 },
  { "Lennissa is in the Entrana church, at the Lady Lumbridge in Port Sarim, or by the gnomeball field.", t = 4 },
  { "Dhalak is on the east side of the Wizards' Tower ground floor, or upstairs on the east side of the Falador Party Room.", t = 5 },
  { "Viggora is upstairs in the Rogues' Castle, upstairs in the Slayer Tower by the south-east stairs, or in Edgeville Dungeon south of the earth warriors.", t = 6 },
}, "Each ghost's words tell which of the places the next one is at. Turn PvP off with Vala, except where you need the skull.")

G[252] = walk(252, {
  "Enter the cave just east of the Fishing Guild entrance, go north and west to the temple guards, drink a dose of goblin potion wearing nothing, and go in.",
  { "In the crypt to the north, put on a ring of visibility and ghostspeak amulet and accept Hopespear's favour. 40 Prayer.", t = 1 },
  "Take off everything, the amulet and ring too. Click each grave, say the prophet's name and kill the priest without weapons, armour, magic or familiars. Pick up every bone. Snothead is south-west, Snailfeet south-east, Mosschin north-west, Redeyes north-east, Strongbones far north.",
  { "Bury Snothead's bone in Yu'biusk.", t = 2 },
  { "Bury Snailfeet's bone.", t = 3 },
  { "Bury Mosschin's bone.", t = 4 },
  { "Bury Redeyes's bone.", t = 5 },
  { "Bury Strongbones's bone.", t = 6 },
}, "The strongest priest is level 36.")

G[248] = walk(248, {
  "Wear a slayer helmet, masked earmuffs or a facemask against the smoke. Go down the well in Pollnivneach, north to the mighty banshees, then east or west through a mystic barrier and down the stairs.",
  { "Kill the monstrous cave crawler. 10 Slayer, and bring antipoison.", t = 1 },
  { "Kill the basilisk boss. 40 Slayer and a mirror shield.", t = 2 },
  { "Kill the mightiest turoth, behind the south-west barrier. 55 Slayer and a leaf-bladed weapon or slayer dart.", t = 3 },
  { "Kill the kurask overlord. 70 Slayer and a leaf-bladed weapon or slayer dart.", t = 4 },
}, "The bosses can be done in any order.")

G[256] = parts(256, {
  "the final chamber of Enakhra's Temple. The camulet teleports there.",
  "the final chamber of the Jaldraocht Pyramid, through the passage at the back.",
  { "in the castle above Daemonheim, on the ground floor.", at = { 3450, 3730, 0 } },
  "Enakhra's Temple.",
  "the cultists' hideout in the Ardougne Sewers, through the cave east of the Clock Tower and then by raft.",
  "the cave from The Tale of the Muspah (fairy ring DKS), over the floating bridge on the centre island.",
  "Kharshai's own cave.",
  { "in Zemouregal's fort, or in the tunnel on top of Trollweiss Mountain.", at = { 2833, 3858, 0 } },
  { "Lucien's ruined house east of Edgeville, across the river.", at = { 3128, 3486, 0 } },
  "Senntisten Temple, by Azzanadra.",
  { "the Mahjarrat ritual site (fairy ring DKQ).", at = { 2882, 3865, 0 } },
  "the throne room of the Empyrean Citadel. Use the invitation box.",
  { "Ghorrock, north of the ritual site.", at = { 2914, 3936, 0 } },
  { "Ali the Wise's house in the north of Nardah (fairy ring DLQ).", at = { 3421, 2938, 0 } },
  "Chaos Temple Dungeon, south of the Heart room. Bring insulated boots and a macaw or ravenous locust pouch, and talk to Hartwin in Varrock Palace. In the last cavern, use the familiar's Remote view.",
  "finish the last talk under Skulgrimen's Battle Gear in Rellekka.",
}, "Start with Kharshai under Skulgrimen's Battle Gear in Rellekka. For each memory, charge the engrammeter with 500 vibrant or better memories (enriched count double), operate it at the place, and go back to Kharshai. Collecting them in the Elder Halls also works towards You're Not My Real Mah.")

G[246] = parts(246, {
  { "just north-west of the Varrock lodestone, near Charlie the Tramp.", at = { 3206, 3386, 0 } },
  "near the top bank of Lumbridge Castle, by the northernmost staircase.",
  "top floor of the west side of the White Knights' Castle in Falador.",
  "top floor of the Al Kharid palace, north-west side. Needs Stolen Hearts up to the palace roof.",
  "in front of the statue of Het at Het's Oasis. Cross the fallen palm tree in the north if you do not have 65 Agility.",
  "top floor of the north-west tower of Varrock Palace.",
  "on the starting island of the low-level Runespan, south-west of where you arrive.",
  "south of the Ashdale lodestone, near Magda.",
  "south part of Mudskipper Point (fairy ring AIQ).",
  "by the beacon south of Paterdomus.",
  "north end of the Castle Wars spectating wall, west of the portals.",
  "in the Anachronia base camp, east of the lodestone.",
  "inside the Polypore Dungeon (fairy ring BIP), east of the entrance.",
  "in the south of the Grand Tree, two floors up.",
  "on Mazcab, just north of the world window.",
  "on top of White Wolf Mountain, north of Captain Bleemadge.",
  "top floor of the Sorcerer's Tower (fairy ring BLR).",
  "go back to Benedict.",
}, "Every item has a loot beam and a red dot on the minimap, also when it is on another floor.")

G[271] = parts(271, {
  { "two floors up in Paterdomus, in a bed behind the bars.", at = { 3415, 3488, 2 } },
  "under Paterdomus, down the trapdoor near Drezel, on the top shelf of a bookcase.",
  { "in the Hollows, in the mushrooms just south of the cave entrance.", at = { 3511, 3442, 0 } },
  "on a rock near Ivandis Seergaze's tomb. From the trapdoor behind Hair of the Dog in Canifis, search the south wall and take the first cave east.",
  { "in a swamp tree just west of the mausoleum in the Icyene graveyard. Take the south shortcut from the Everlight dig site.", at = { 3681, 3191, 0 } },
  { "at the very end of the top of the wall around Darkmeyer, north of the castle. Climb up from Meiyerditch and follow the wall from the ladder just south of the castle.", at = { 3572, 3388, 0 } },
  "in a broken minecart in the south-west of the Meiyerditch mine.",
  { "held by a skeleton in the Haunted Woods, south-west of fairy ring ALQ.", at = { 3591, 3486, 0 } },
  "on the east edge of the blood pool in Drakan's tomb, through the cave near Burgh de Rott.",
  "in the Araxyte Hive, near the way in to Araxxor.",
  "in a broken range in the bloodveld chamber of the Meiyerditch Laboratories.",
  "on a chair in the Myreque hideout, down the trapdoor in the Burgh de Rott bar.",
  "in a coffin just north-west of the bloodied stones that lead to the blood altar.",
  "return to Lex.",
}, "Start with Lex in the Hair of the Dog in Canifis. Squeeze each plushie, in any order.")

G[4037] = walk(4037, {
  "At the pond in Paddlington, fish the spot just under the outer ring of the first waterfall, south-south-west of the centre. It is easiest to see from the north.",
  "Fish the second spot just to the west, in the open part of the pond.",
  "Fish the third to the north-east, near the waterfall north of the moved turtle sculpture.",
}, "The spots are small bubbles. High contrast mode helps. Each gives ten peas.")

-- J and K -------------------------------------------------------------------------------------

G[3236] = walk(3236, { "After One of a Kind and Ritual of the Mahjarrat, go back to the submerged statue on Entrana for 25,000 bonus experience in a skill you choose." })

G[2086] = walk(2086, { "Kill airut until you have Kaigi's journal and its four pages, and add the pages to it." })

G[2087] = parts(2087, {
  "from To'Kash the Bloodchiller, floors 9-11.",
  "from Har'Lakk the Riftsplitter, floors 18-29.",
  "from Bal'lak the Pummeller, floors 33-35.",
  "from Yk'Lagor the Thunderous, floors 45-47.",
  "from Kal'Ger the Warmonger, floors 57-60.",
}, "The Dungeoneering tutor shows the notes you already have.")

G[2173] = walk(2173, {
  "Ask Sir Ceril Carnillean where Philipe is. After the first place this is optional.",
  { "50 quest points. In the Combat Training Camp west of Ardougne, near the entrance.", at = { 2514, 3361, 0 } },
  { "100 quest points. At the entrance to the Mountain Camp, south-east of the Fremennik Province lodestone.", at = { 2755, 3651, 0 } },
  { "150 quest points. Top floor of the Paramaya Inn in Shilo Village. Bring 35 coins.", at = { 2858, 2997, 2 } },
  { "200 quest points. In the Green Ghost Inn in Port Phasmatys.", at = { 3672, 3499, 0 } },
  "250 quest points. At the very bottom of the Polypore Dungeon, by the Skinweaver.",
  "300 quest points. Outside Oldak's house in the north-west of Dorgesh-Kaan.",
  { "350 quest points. In the machine room of the Piscatoris Fishing Colony, after Swan Song.", at = { 2339, 3676, 0 } },
  "400 quest points. At the TzHaar Fight Cave entrance in TzHaar City.",
}, "Philipe only moves on once you have used the lamp. The lamps also need a combat level, from 30 for the first to 110 for the seventh. The ninth lamp is not needed.")

G[2174] = parts(2174, {
  "talk to Koschei with it.", "talk to Koschei with it.", "talk to Koschei with it.",
}, "Finish the Koschei's Troubles miniquest first.")

return G
