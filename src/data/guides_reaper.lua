-- Reaper Crew: one kill of each boss, in the game's order. Written from the RuneScape Wiki.
-- Format: see src/guides.lua. Short on purpose: how to get in, what kills you, and the kill, which ticks itself.
local Forms = require("src/data/guide_forms")
local kill = Forms.kill
local G = {}

-- Shared places, all on the surface.
local GWD, HEART, ELDER = { 2915, 3741, 0 }, { 3378, 2881, 0 }, { 3332, 3452, 0 }
local LAB, REEF, UM_DOCKS = { 3368, 3890, 0 }, { 3511, 3693, 0 }, { 1083, 1820, 1 }

-- Havenhythe ----------------------------------------------------------------------------------

G[4894] = kill(4894, {
  { "After Visions of Havenhythe, go to Hollow Hill in the north-east of Havenhythe.", at = { 4335, 3441, 0 } },
  "Stay next to Ivar with Protect from Melee on. From further away he uses stronger magic that prayer does not reduce.",
  "When the bar over his head is full, step out of the marked squares. All three of his special attacks can be dodged that way.",
  "Kill Ivar.",
})
G[4904] = kill(4904, {
  { "After Hearts of Sanguine, go to the Blighted Cave in the east of Havenhythe.", at = { 4354, 3283, 0 } },
  "Fight from a distance and pray against ranged. Attacking next to her reflects some damage back at you.",
  "Walk away from the blood tumours she throws after every four attacks. They explode.",
  "At two thirds and one third of her health she cannot be hurt. Kill the Sanguine tumours, and switch to Protect from Magic for the Blood Hog.",
  "Kill Silverquill.",
})

-- The first bosses ----------------------------------------------------------------------------

G[1287] = kill(1287, {
  { "Enter the Falador Mole Lair in Falador Park and fight the mole in the central chamber.", at = { 2985, 3384, 0 } },
  "After losing some health she digs away to one of the four outer chambers. Follow the dust trail.",
  "Stay in melee range. If you do not, she brings the roof down on you.",
  "In the north-west chamber kill the small moles first, since they make her tougher. In the north-east one, stun her when the game says you can.",
  "Kill the Giant Mole.",
}, "Normal mode is enough, and others can help.")
G[1332] = kill(1332, {
  "Bring full dragonfire protection and food. Without it one breath can hit over 4,000.",
  { "Climb down the ladder in level 42 Wilderness, or use one of the two artefacts that lead to the lair. The lair itself is not Wilderness.", at = { 3017, 3849, 0 } },
  "Keep your dragonfire protection up the whole fight. The special breaths can freeze you, lower your stats or poison you.",
  "Kill the King Black Dragon.",
})
G[3027] = kill(3027, {
  { "Go to the Glacor Front in the Elder God Wars Dungeon under Senntisten.", at = ELDER },
  "In the panel before the fight, switch off all five optional mechanics. It then has only 65,000 health, and dying in normal mode is safe.",
  "Creeping Ice is always on. Stand in the strip that stays free in the middle, and keep out of the big icicles.",
  "Kill the Arch-Glacor.",
})
G[1252] = kill(1252, {
  { "Go to the Barrows in Morytania. Bring prayer restores, since the crypts drain prayer all the time.", at = { 3560, 3295, 0 } },
  "Go into each of the six mounds, search the sarcophagus and kill the brother.",
  "One sarcophagus leads to the tunnels. Leave that one for last.",
  "Find the way to the middle room of the tunnels and kill the last brother.",
  "Loot the chest. The kill counts with the chest.",
}, "All six original brothers. Akrisae and Linza are not needed.")
G[1307] = kill(1307, {
  "Enter the Fight Cave in TzHaar City on Karamja (fairy ring BLP). It is solo, and leaving means starting over.",
  "Clear 62 waves. Kill the small ones (level 22) first, then 90, 360, 180 and 45. The south-west corner under the jutting wall is a safespot.",
  "Before wave 63 turn on Protect from Ranged and stay at a distance, so Jad uses only ranged and magic.",
  "Watch each attack and switch prayer before it lands. The right prayer brings a hit of up to 8,000 down to almost nothing.",
  "Leave the four healers alone if you can. The wiki says the fight is easier without killing them.",
  "Kill TzTok-Jad.",
})

-- God Wars Dungeon ----------------------------------------------------------------------------

local GWD_TIP = "Needs part of Troll Stronghold. A Totem of Intimidation or War's Blessing 2 skips the 40 kills. Wear an item of each god's followers, or they attack. Normal mode is enough."
G[1619] = kill(1619, {
  { "With 70 Strength, enter the God Wars Dungeon and go to Bandos's Stronghold.", at = GWD },
  "Kill 40 Bandos followers there, then go through the north-east door.",
  "Kill Graardor first, then Steelwill, then the other two bodyguards. His melee hits up to 3,000, and his slam hits everyone.",
  "Kill General Graardor.",
}, GWD_TIP)
G[1649] = kill(1649, {
  { "With 70 Constitution, enter the God Wars Dungeon and go to Zamorak's Fortress.", at = GWD },
  "Kill 40 Zamorak followers there (the imps are quick), then go through the south-east door.",
  "Focus on K'ril. When he shouts \"Yaarrgh!\" he hits for up to 6,600 and takes half your prayer points, so keep your health up and bring restores.",
  "Kill K'ril Tsutsaroth.",
}, GWD_TIP)
G[1634] = kill(1634, {
  { "With 70 Ranged, enter the God Wars Dungeon and go to Armadyl's Eyrie.", at = GWD },
  "Kill 40 Armadyl followers there, then go through the north-west door.",
  "Use ranged, magic or Necromancy. Melee cannot hit Kree'arra. Pray against ranged.",
  "Stand in a corner or on the square in front of the door, so the tornadoes cannot push you around.",
  "Kill Kree'arra.",
}, GWD_TIP)
G[1664] = kill(1664, {
  { "With 70 Agility, enter the God Wars Dungeon and go to Saradomin's Encampment.", at = GWD },
  "Kill 40 Saradomin followers there, then enter the boss chamber.",
  "Zilyana attacks very fast. When her sword glows blue, magic for up to 2,200 follows. Do not keep using blood spells, they enrage her.",
  "Kill Commander Zilyana.",
}, GWD_TIP)

-- Low and mid tier ----------------------------------------------------------------------------

G[1277] = kill(1277, {
  { "Go to the sixth level of the Waterbirth Island Dungeon. A Dagannoth Kings teleport puts you next to the arena.", at = { 2522, 3740, 0 } },
  "Each king can only be hurt by one style. Rex by magic, Supreme by melee, Prime by ranged. Necromancy does not work on any of them.",
  "Kill any one of the kings.",
}, "One king is enough, so one weapon will do.")
G[1260] = kill(1260, {
  "Opt out of player fights with Vala in Edgeville. Fill your backpack completely, so it cannot take your weapon off.",
  { "Go to the deep Wilderness, west of Rogues' Castle. Come from the east, since abyssal savages crowd the west side.", at = { 3261, 3927, 0 } },
  "Pray against magic. When it teleports you, find it again and go on.",
  "Kill the Chaos Elemental.",
}, "Others can help.")
G[1324] = kill(1324, {
  { "Bring two ropes on your first visit. Go down the tunnel west of Shantay Pass, then down again into the queen's room.", at = { 3228, 3107, 0 } },
  "First form. Use melee or Necromancy, she is immune to magic and ranged.",
  "Second form. Use magic, ranged or Necromancy, she is immune to melee.",
  "Kill the Kalphite Queen.",
}, "Necromancy works on both forms. Her ranged attack drains prayer.")
G[1268] = kill(1268, {
  "Finish Summer's End. Bring a spear or hasta, because everything else does half damage. Leave your familiar at home, the beast eats it to heal.",
  "Enter the cavern in level 33 Wilderness near the Graveyard of Shadows and go through to the last chamber.",
  "Pray against magic, although prayers block only a quarter of the damage here. Bring plenty of food, or better, a group.",
  "Kill the Corporeal Beast.",
})
G[1375] = kill(1375, {
  "With 60 Summoning, go to the bottom of the Grotworm Lair, north-west of the Port Sarim lodestone. The fight is solo. Bring super antifires.",
  "When she takes a huge breath, stand in the gap of the fire wall. Phase two has two walls and phase three has three.",
  "When tortured souls appear, run to the square right behind one, so the cloud hits it instead of you.",
  "End each phase at its artefact. First the northern one in the middle, then south-west, then south-east. Do not stay long on the magical platforms.",
  "Kill the Queen Black Dragon.",
}, "Four phases of 25,000 health.")
G[1300] = kill(1300, {
  "Finish The Elder Kiln and hand in a fire cape, once, to be let in. The Fight Kiln is in the east of TzHaar City (fairy ring BLP).",
  "Bring a pickaxe and a melee weapon for the TokHaar-Ket-Dills. Their shell must be broken first.",
  "Clear 36 waves with the right style for each enemy. Save a Constitution crystal for the end, and use the Invulnerability crystal on wave 36.",
  "On wave 37 look from the north. The head comes up in the east, south or west for a short time. Use your strongest abilities on it then.",
  "Between heads, deal with the tentacles. Only the head has to die.",
  "Kill Har-Aken.",
})
G[1341] = kill(1341, {
  { "With 95 Slayer, go to the Monastery of Ascension. A boost works, it is only needed to enter.", at = { 2500, 2887, 0 } },
  "Get an Ascension keystone. The Slayer monsters there drop it rarely. Each fight uses one, even if you fail.",
  "Open one of the six laboratories and stay within 3 squares of the boss. Each square of distance costs you 10% of your damage.",
  "Move out of each lightning strike as it spreads, and move again, since a second one lands on the first spot you clicked.",
  "Kill any one Legio.",
})
G[3299] = kill(3299, {
  "After The Spirit of War, take Kharen's gondola in the north-west of the City of Um to Rasial's Citadel.",
  "Use Necromancy, nothing else can hurt him.",
  "When he draws back his sword, move at least two squares away. The smash also turns off your prayers.",
  "When he calls two phantoms he cannot be hurt. Kill them, then go on.",
  "Kill Hermod.",
}, "The quest fights are an easier version. If this is still open after them, kill the normal one.")
G[1357] = kill(1357, {
  { "Enter the God Wars Dungeon. You need 70 Ranged, Strength, Agility and Constitution for the four camps.", at = GWD },
  "Kill followers in each of the four camps until you have all four parts of the frozen key. Putting it together also needs The Dig Site.",
  "Go through the Frozen Door to the Ancient Prison. A group makes this much easier.",
  "She goes through smoke, shadow, blood and ice, and in each phase one of her four mages must be killed. The last phase is Nex alone.",
  "Pray against her attacks the whole time. She uses melee and magic, with ranged only in the shadow phase.",
  "Kill Nex.",
})

-- Heart of Gielinor ---------------------------------------------------------------------------

local HEART_TIP = "40 kills of the faction are needed first. The level can be boosted. Normal mode is enough, and others can help. For Telos you need the most damage on each of the four generals."
G[1713] = kill(1713, {
  { "With 80 Ranged, enter the Heart of Gielinor west of Nardah and go to the north-west, Zamorak's part.", at = HEART },
  "Kill 40 of the faction there, then start the fight. Any style works, and the two share one health pool, so attacks that hit both count double.",
  "When Nymora is about to bring down the ceiling, stand under her.",
  "Use your strongest abilities during the channelled bomb attack. You deal double damage then.",
  "Kill the Twin Furies.",
}, HEART_TIP)
G[1728] = kill(1728, {
  { "With 80 Attack, enter the Heart of Gielinor west of Nardah and go to the south-west, Zaros's part.", at = HEART },
  "Kill 40 of the faction there, then start the fight. Pray against melee.",
  "Get off the line of purple fire at once. It hits up to 1,000 again and again.",
  "At half health Vindicta mounts Gorvek. After each flight a new fire line comes straight at you from the corner where they land.",
  "Kill Vindicta and Gorvek.",
}, HEART_TIP)
G[1698] = kill(1698, {
  { "With 80 Magic, enter the Heart of Gielinor west of Nardah and go to the south-east, Seren's part.", at = HEART },
  "Kill 40 of the faction there, then start the fight. Stay within two squares of him and pray against melee.",
  "When he calls on nature, leave the mushroom gas quickly, or you are held in it.",
  "When he stands up to claw, get out from in front of him. Each hit adds a bleed that gets worse.",
  "Kill Helwyr.",
}, HEART_TIP)
G[1684] = kill(1684, {
  { "With 80 Prayer, enter the Heart of Gielinor west of Nardah and go to the north-east, Sliske's part.", at = HEART },
  "Kill 40 of the faction there, then start the fight. The wiki calls this the hardest of the four generals.",
  "Stay out of melee range and pray against ranged. The melee attacks hit much harder.",
  "The trick knife hits three times and also bounces off spirits and shadows, so expect up to 2,300 a hit.",
  "Kill Gregorovic.",
}, HEART_TIP)

-- Mid and high tier ---------------------------------------------------------------------------

G[2972] = kill(2972, {
  "On Anachronia use the teleportation device in the Spirit Grove, east of the base camp, then run east to the lair door.",
  "Fight only one of them. Rathis is weak to melee, Orikalka to magic and Pthentraken to ranged.",
  "For Rathis stay next to her, pray against ranged, and leave the pools of acid she throws at you and around herself.",
  "Kill any one Rex Matriarch.",
}, "Osseous counts as well, but needs Osseous Rex.")
G[4870] = kill(4870, {
  "Opt out of player fights with Vala in Edgeville. You need 40 Dungeoneering.",
  { "Enter the mysterious entrance in the east of level 30 Wilderness.", at = { 3354, 3757, 0 } },
  "Pray against magic. After every fourth attack a special follows. Walk out of the marked squares.",
  "When it calls its minions it cannot be hurt. Kill them with attacks that hit several at once.",
  "Kill Mhekarnahz.",
})
G[3411] = kill(3411, {
  { "Finish Battle of Forinthry. Its fight is story mode, and this needs normal or hard mode.", quests = { "QUEST_FORT_EPILOGUE" } },
  { "Start the fight at the statue in Fort Forinthry, in normal mode. Bring dragonfire protection.", at = { 3310, 3564, 0 } },
  "In the siege before the fight, the western place of power must be disrupted. The other two are optional, but each takes away some of Zemouregal's attacks.",
  "Use the extra action button for the ballista. It hits every enemy for 10,000.",
  "Watch for the bone spikes, and keep away from others while Zemouregal's skulls bounce.",
  "Kill Zemouregal and Vorkath.",
}, "For 1 to 10 players. The health grows with the group.")

-- Elite dungeons ------------------------------------------------------------------------------

local ED_TIP = "For 1 to 3 players. Choose normal mode, story mode does not count. Magic barriers open once the enemies tied to them are dead."
local AMINISHI = "After Impressing the Locals, sail to Aminishi with Quartermaster Gully in Port Sarim. The temple gate is in the north."
G[1448] = kill(1448, {
  AMINISHI,
  "Fight through the first section to the pool in the second.",
  "Move out of the way of the purple bombs, and off the purple flames. The wiki advises against melee here.",
  "Kill the Sanctum Guardian.",
}, ED_TIP .. " A fishy treat skips this boss. It counts only if you attack her before you use it.")
G[1464] = kill(1464, {
  AMINISHI,
  "Get past the Sanctum Guardian (a fishy treat skips the fight) and through the caverns to the throne room.",
  "Phase one. Keep away while he spins, and get out of the way of the shadow wave that follows his clones.",
  "Phase two. He floats for about a minute and a half. Pray against magic and kill the waters he summons.",
  "Phase three. Pray against ranged.",
  "Kill Masuta.",
}, ED_TIP)
G[1481] = kill(1481, {
  AMINISHI,
  "Get through the temple and past Masuta, then down the hidden stairs.",
  "Past the platform, kill the six pylons with Protect from Magic on. The first four can be skipped.",
  "When Seiryu takes a huge breath, stand within 3 squares of the southern edge.",
  "Each time Seiryu collapses, jump on the collar and destroy the black crystals.",
  "Destroy the last crystal to free Seiryu.",
}, ED_TIP)

local LAB_IN = { "Go to the Dragonkin Laboratory in the deep Wilderness, east of the Demonic Ruins. A boss portal or a Dragonkin Laboratory teleport avoids the walk.", at = LAB }
G[1507] = kill(1507, {
  LAB_IN,
  "Go through the first section to Astellarn. She does not move. Stand north or west of her, where she uses only magic.",
  "Destroy each pulsar as soon as it appears.",
  "When a black wyrmhole opens under you, run out. Then lure the neutron star into it without touching the star, and the hole turns white.",
  "From 200,000 health on she takes full damage only while you stand in a white hole. Stay out of the star rain.",
  "Kill Astellarn.",
}, ED_TIP)
G[1522] = kill(1522, {
  LAB_IN,
  "Get past Astellarn and through the Molten Ruins. Run past the lava spiders at the start.",
  "Verak Lith uses melee within two squares of him and magic further away. Pick one distance and pray against that. Both hit up to 4,000.",
  "After every four attacks a special follows, and every second one is the Magma Spires.",
  "Kill Verak Lith.",
}, ED_TIP .. " The wiki suggests banking right after this one.")
G[1537] = kill(1537, {
  LAB_IN,
  "Get past Astellarn and Verak Lith, and through the last section. Kill only the dragons tied to the barriers.",
  "She uses all three styles. Do not stay next to her, the bite hits hardest.",
  "At 520,000 health she cannot be hurt. Destroy the four black hands, and keep off the lines of small hands.",
  "After that, walk between the lines of white fire while she draws them in.",
  "Kill the Black Stone Dragon.",
}, ED_TIP)

local SANCTUM_IN = { "After Soul Searching, take the gondola on the northern docks of the City of Um to the Sanctum of Rebirth.", at = UM_DOCKS }
local SANCTUM_TIP = "For 1 to 4 players. Normal mode is enough. The three bosses come one after the other."
G[3498] = kill(3498, {
  SANCTUM_IN,
  "Vermyx is weakest to melee. Stay near the middle and walk off every marked area. The moonstone shards stun and turn off prayers.",
  "Ignore the coilspawn, they come back quickly.",
  "When she goes into the tunnels, stand on the squares with the yellow arrows to catch three souls. First in the west, later in the east. Then leave that side quickly.",
  "Kill Vermyx.",
}, SANCTUM_TIP)
G[3472] = kill(3472, {
  SANCTUM_IN,
  "Defeat Vermyx first. Kezalam stays in the middle of the next arena. Walk off every marked area.",
  "When you are locked in moonstone, use Freedom, break a shard that is not in a corner, and get away before the bomb lands.",
  "Stun the two scarabs, then kill them. They cannot be hurt before the stun, and their explosion is close to certain death.",
  "When Kezalam cannot be hurt, destroy the two obelisks within 40 seconds.",
  "Kill Kezalam.",
}, SANCTUM_TIP)
G[3485] = kill(3485, {
  SANCTUM_IN,
  "Defeat Vermyx and Kezalam first. Nakatra stays in the middle. Get out of the waves of soulfire.",
  "At \"Prepare for death...\" pray against magic and use Resonance. The hit is over 14,400.",
  "Stun and kill the scarab furthest from her. The one closest to her only heals her a little.",
  "In phase two large squares of the floor explode one after the other. Keep moving to the unmarked ones.",
  "When the copies of Nefthys appear, stand next to each one while you kill it, so it cannot strengthen Nakatra.",
  "Kill Nakatra.",
}, SANCTUM_TIP)

local REEF_IN = { "Go to the Fremennik ship on the eastern shore of Daemonheim and enter the Shadow Reef.", at = REEF }
G[1566] = kill(1566, {
  REEF_IN,
  "Fight through the first section to the Leviathan.",
  "Stand beside its head, never in front. Its poison breath hits 6,000 again and again, and fills the far end of the arena.",
  "When it slams its head down, run to the far side ahead of the sweep. A second sweep comes back the other way.",
  "When it changes ends, use Freedom or Anticipation and run past the other heads.",
  "Kill the Crassian Leviathan.",
}, ED_TIP)
G[1583] = kill(1583, {
  REEF_IN,
  "Get past the Leviathan. In the temple kill the two necromancers at the side gates and use both black stone artefacts to open the bridge.",
  "Cross the bridge with Protect from Ranged on, then clear the groups in the west.",
  "Taraket and his minions are undead, so a salve amulet helps. Close the rifts of undeath before they explode, and stay clear of the ghost wall.",
  "Kill Taraket. At 200,000 health he is stopped twice and calls a giant, which you may ignore.",
}, ED_TIP)
G[1600] = kill(1600, {
  REEF_IN,
  "Get past the Leviathan and Taraket, and down through the abyss.",
  "Until 550,000 health, stun the black holes, place the shadow flames out of your way, and destroy the sinister fragments quickly.",
  "Then crassian ritual keepers join in. Keep attacking the Ambassador until Seiryu comes at 400,000 and heals you.",
  "In the last phase black hands around the edge send smoke to heal the Ambassador. Block it by standing in front of the hand.",
  "Kill the Ambassador.",
}, ED_TIP)

-- High tier -----------------------------------------------------------------------------------

G[1350] = kill(1350, {
  { "Enter the Sophanem Slayer Dungeon. Sophanem needs part of Icthlarin's Little Helper.", at = { 3291, 2709, 0 } },
  "Get a key to the crossing. The monsters in the dungeon drop it, or buy one on the Grand Exchange. Each fight uses one.",
  "With 95 Slayer, use the soul obelisk to call the Magister. A boost works, but must last the whole fight.",
  "Pray against magic and stay a little away, or you are stunned. Walk away from the vial that is thrown on the floor.",
  "Stop attacking while Resonance is up, since your next hit would heal.",
  "Kill the Magister.",
})
G[1315] = kill(1315, {
  "Go to the Exiled Kalphite Hive, south of the Jaldraocht Pyramid. Bring a keris, antipoison and strong defensive abilities. A group makes it much easier.",
  "Stand next to the king when it appears and use Anticipation against its opening attacks.",
  "It changes between melee, ranged and magic form. Change your prayer with it.",
  "At 195,000 and 65,000 health marauders appear. Kill them before going on.",
  "Kill the Kalphite King.",
})
G[2985] = kill(2985, {
  { "Go to the Nodon Front in the Elder God Wars Dungeon, the colosseum north-west of the cathedral in Senntisten.", at = ELDER },
  "Start it in normal mode, alone or with up to two others. Any style works.",
  "Run to the drain at the start. Kerapac leaps down to you. Pray against magic, or use Soul Split.",
  "Most of the special attacks cover part of the floor, so keep moving off the marked areas.",
  "Kill Kerapac.",
})
G[1385] = kill(1385, {
  { "Find up to three others, and enter the well just west of the Barrows.", at = { 3542, 3311, 0 } },
  "All six brothers fight at once, with 50,000 health each. They are undead, so a salve amulet helps.",
  "Use abilities that hit several at once. The wiki recommends Necromancy or ranged, and melee only for the experienced.",
  "Kill all six empowered brothers.",
})
G[1241] = kill(1241, {
  "Go to the Araxyte Hive in Morytania and open the webbed entrance at the end of the path. Making your own instance avoids waiting for others.",
  "For three phases you fight Araxxor. Do not use Soul Split while he attacks, or he heals too.",
  "Stop attacking when he puts up his web shield. Your damage comes back at you.",
  "After phase one, take one of the two open paths.",
  "In the last phase Araxxi eats Araxxor and stays in the middle. She uses all three styles, so switch prayers.",
  "Kill Araxxi.",
}, "For 1 or 2 players. The open paths change every four days.")
G[3306] = kill(3306, {
  { "Reach the end of Alpha vs Omega. That takes 95 Necromancy, 86 Archaeology and 77 Dungeoneering.", quests = { "QUEST_NECROMANCY_FINALE" } },
  "Only Necromancy hurts Rasial, and the fight is solo. Go to the far north of the arena, where the ghost wall cannot reach you.",
  "When he yells \"This is true power!\", pray against Necromancy at once. The volley can hit 11,000.",
  "Kill Rasial.",
}, "The kill in the quest counts, and there he has half the health.")
G[1418] = kill(1418, {
  { "Go into the Borehole just north of Falador with a team. The wiki suggests 5 or 6 for learning.", at = { 2972, 3433, 0 } },
  "Ask Vorago about his history once. Without that you cannot join a fight.",
  "Accept the challenge at full health. The opening hit takes 70% of your health.",
  "Move away from the blue bomb. The red one follows you, so agree with your team where it goes.",
  "Collect the three pieces of the maul of omens in phases one, two and four, and put them together for phase five.",
  "Push Vorago to the east end and finish the fight with the maul.",
}, "Normal mode is enough. Phases and special attacks change by week, so read up on the current one.")
G[2944] = kill(2944, {
  "Finish the quest Raksha, the Shadow Colossus. Then talk to Laniakea at the Orthen Oubliette in the south-east of Anachronia, near the Xolo City teleport.",
  "Alone, he has 800,000 health. Ranged works best.",
  "Switch prayer with each attack. An unprotected one can do well over 4,000.",
  "Do not stand on the pools of shadow, and clear them when you can, because he drains them to get stronger.",
  "Kill Raksha.",
}, "For 1 or 2 players.")
G[3063] = kill(3063, {
  { "Go to the TzekHaar Front in the Elder God Wars Dungeon and start in normal mode. It is solo.", at = ELDER },
  "Bring magic with area attacks. The wiki recommends tank armour for beginners.",
  "Clear 17 waves. Waves 1 to 4 are mostly melee, 6 to 9 ranged, 11 to 14 magic. Keep away from the geysers.",
  "There is a checkpoint after waves 5, 10 and 15, even if you fail the challenge.",
  "Waves 6, 11 and 16 bring one, two and three Jads. Wave 17 is TzekHaar-Aken.",
  "Kill TzKal-Zuk.",
})
G[1401] = kill(1401, {
  { "Kill all four generals of the Heart of Gielinor with the most damage on each, for the four parts of the ancient sigil.", at = HEART },
  "Use the sigil on the door in the middle of the dungeon. It opens for good.",
  "Fight at 0% enrage. It is solo and has four phases.",
  "Pray against melee up close and magic from afar. Stuns, binds and weapon poison all work on Telos.",
  "Kill Telos.",
}, "The enrage makes it harder, so leave it at 0%.")
G[1367] = kill(1367, {
  "Find an experienced team. This Nex has 3,000,000 health, and each player has a part to play.",
  { "You need the frozen key, and 40 Zaros followers killed or a set of ancient ceremonial robes. The hidden door is in the southern wall of the first Nex's lobby.", at = GWD },
  "In phase one the arena is split into four parts. Kill the blood reavers before they reach Nex.",
  "In phase two four amalgamations of smoke, shadow, blood and ice join in. Read the wiki's guide with your team for the later phases.",
  "Kill Nex, Angel of Death.",
}, "70 Agility, Constitution, Ranged and Strength, as for the first Nex.")
G[1754] = kill(1754, {
  "Join a team of up to 10 with the Grouping System for the Liberation of Mazcab, and agree on the roles first.",
  "Jump into the Pit of Trials and free the goebie. Then clear the 39 airut and chargers.",
  "Durzag comes with Krar and Tuz. The base tank holds Durzag, others open and kill the caged chargers.",
  "Kill Krar and Tuz. Until both are dead, Durzag cannot go below 750,000 health.",
  "Kill Beastmaster Durzag.",
})
G[1766] = kill(1766, {
  "Kill Beastmaster Durzag at least once, then solve the canal puzzle with your team and dive through the waterfall.",
  "Agree on the roles. The base tank keeps Yakamaru turned away from the team. The wiki recommends magic or ranged.",
  "Yakamaru moves between five pools and gets a different special attack in each. Follow the team's calls.",
  "Kill Yakamaru.",
}, "For a team of up to 10 on Mazcab.")
G[1394] = kill(1394, {
  "Go to the Lost Grove. Before the fairy ring there (BJS) is repaired, use the sandstone south of the Poison Waste, or ring BKP and run west.",
  "Talk to Merethiel in the middle of the grove to start. The wiki suggests four players for learning.",
  "Learn it with magic or ranged. The melee attack always hits, up to 4,000, and splashes on others near the target.",
  "In phases two and three nobody may die in a small team, or the kill fails. Keep defensive abilities for the purple blight damage.",
  "Kill Solak.",
}, "For 1 to 7 players.")
G[5100] = kill(5100, {
  { "Finish Heralds of Crimson. The fight in the quest does not count.", quests = { 533 } },
  "Go to the Crimson Gate in Shuruk-Ba and fight in normal mode, alone or with one other.",
  "Karmina uses melee and Vasily magic. Each does a special attack after four normal ones.",
  "Phase three. Destroy the tumours for time, then the heart on the platform above.",
  "Phase four. When the blue bar over you fills, drop the bomb on the red squares and leave them at once. They kill you when they fall.",
  "Phase five. Avoid every hit you can. At 100 stacks of Exsanguinated you die.",
  "Kill the Blood Knights.",
})
G[3128] = kill(3128, {
  { "Enter the Zamorakian Undercity under Senntisten, alone or with up to four others.", at = ELDER },
  "Clear the dungeon once. After that the chest at the start takes you straight to Zamorak.",
  "Choose the lowest enrage in normal mode. The wiki does not say whether story mode counts here.",
  "Kill the six witches around him. Then stand on a rune's pad and charge it, so that his shield stops coming back.",
  "When he sends a witch to Infernus, follow with the extra action button and kill her.",
  "Kill Zamorak.",
}, "Aftermath is not needed for this.")
G[4044] = kill(4044, {
  "Do Eclipse of the Heart. The fight in the quest counts, so this ticks itself there.",
  "Defeat Amascut in the quest.",
}, "The normal fight needs at least two players. You do not have to do it for this.")
G[3050] = kill(3050, {
  { "Go to the Croesus Front in the east of Senntisten. World 68 is the unofficial world for teams.", at = ELDER },
  "This is a skilling boss. 80 Fishing, Hunter, Mining and Woodcutting are recommended, not required. Failing is safe.",
  "Gather fungus from the carcasses and move away from the spore bombs, fairy rings and slime moulds.",
  "Join in when the core opens and damage it. Without that you get no kill.",
  "Put Croesus to sleep.",
})
G[3520] = kill(3520, {
  { "After Ode of the Devourer, take the gondola on the northern docks of the City of Um to the top of the Sanctum of Rebirth.", at = UM_DOCKS },
  "This is a skilling boss, and failing is safe. Click Icthlarin to start, and gather 25 to 30 moonstone fragments first to repair the barrier.",
  "Turn the corrupt shards into cleansed ones and mine them.",
  "Use the extra action button for the pillars, jump across them, and click the statue. Repeat until the corruption is gone.",
  "Cleanse the Gate of Elidinis.",
}, "For 1 to 10 players.")

return G
