-- Master Quest cape, L to R: everything on its list that is not itself a quest, written from the
-- RuneScape Wiki. The New Varrock ones are in guides_varrock.lua. Format: see src/guides.lua.
local Forms = require("src/data/guide_forms")
local walk, parts = Forms.walk, Forms.parts
local G = {}

-- L -------------------------------------------------------------------------------------------

G[3431] = walk(3431, {
  "Reclaim the lamps you never used from Diango's quest item storage in Draynor Village.",
  "Rub all forty lamps. Your list below shows which are left, with the level each one needs.",
})

G[2177] = walk(2177, {
  { "Go to the underground pig pens at the Falador farm and upgrade the pig machine to tier 2. 3 oak planks, 2 steel bars and 3 nails, with 44 Construction, Crafting and Summoning.", done = { { "QUEST_BACON_TUNNEL_STATE", 9 } } },
  { "Upgrade it to tier 3. 3 teak planks, 2 mithril bars and 3 nails, with 84 in the same skills.", done = { { "QUEST_BACON_TUNNEL_STATE", 12 } } },
  "If it does not complete, change the type of the machine.",
}, "Planks in a plank box do not count.")

G[2178] = walk(2178, { "After One of a Kind, claim the Divination lamp from Mr Mordaut and rub it." })

G[3331] = walk(3331, { "After Vessel of the Harbinger, talk to the old man on the shipwreck north of Alice's farm in Morytania." })

G[3237] = walk(3237, { "After Once Upon a Slime, claim the King Slime's top hat from Eva, in the house with the shrinking machine just south of the Varrock east bank." })

G[2088] = walk(2088, { "Kill camel warriors until The Ugthanatos drops, and read it." }, "You do not need them as a Slayer task, and a temporary boost to the level works.")

G[2089] = parts(2089, { "complete one Nex, Angel of Death encounter.", "complete one Nex, Angel of Death encounter." })

G[2179] = walk(2179, { "Talk to one of the Fremennik sitting in the long hall in Rellekka and watch the Epic of Bukalla to the end. It takes about five minutes and cannot be skipped." })

G[2180] = walk(2180, { "During or after The Golem, use a chisel on the throne in Thammaron's throne room and take the gems." })

G[5092] = walk(5092, {
  { "The ancient willow. From the north entrance of Moonsylvar Wood, go four rooms south.", t = 2 },
  { "Inanna's Den. From the willow, go two rooms west and two north, along wolf statues that get bigger.", t = 1 },
  { "The sanguine glade. From the willow, go four rooms west, then on until a room with 3 sanguine crawlers, and west from there.", t = 3 },
  { "The sanguine bear cave. From the willow, go four rooms east, then on until a room with 3 bear cubs, and east from there.", t = 4 },
  { "The southern marker. From the willow, go four rooms south.", t = 5 },
}, "After each find, leave the forest (teleport or change world) and start again from the willow. If the way you need is missing, go back through the same portal and return until it appears.")

G[2091] = parts(2091, {
  "drops from the skeletal horror, always.",
  "drops from unspeakable horrors.",
  "from the hooded pirate's miniquest.",
  { "in a jungle plant in the north-west of Mos Le'Harmless, by a tree under the western arm of the water north of the town gate.", at = { 3672, 3041, 0 } },
  "last of all, in the mound of soil north-east of the wheat field in Mos Le'Harmless. Read the other four first.",
}, "Read every journal.")

G[2181] = walk(2181, {
  "Talk to Lurgon in the Dorgesh-Kaan marketplace.",
  "Ask the council member Lurgon names for permission to sell food in the market.",
})

-- M -------------------------------------------------------------------------------------------

G[3156] = walk(3156, { "In the Zamorakian Undercity, attack the Berserk Archaeologist, pick up the journal that is thrown at you, and read it." }, "Story mode counts.")

G[3225] = walk(3225, { { "Defeat Kolodion at the Mage Arena.", done = { { "MAGEARENA", 6 } } }, "Collect a god staff." })

G[2182] = parts(2182, {
  "use a dose of Serum 208 on Razmire Keelgan in Mort'ton.",
  "use a dose of Serum 208 on Ulsquire Shauncy in Mort'ton.",
}, "Serum 208 is Serum 207 used on the flaming fire altar in the Shades of Mort'ton minigame.")

G[2092] = parts(2092, {
  "frozen floors 1-5.", "frozen floors 6-11.", "abandoned floors 12-14.", "abandoned floors 15-17.", "furnished floors 18-22.",
  "furnished floors 23-29.", "occult floors 36-40.", "occult floors 42-47.", "warped floors 48-53.", "warped floors 54-60.",
}, "Any monster there can drop it, 1/1,000 each. A perfect juju dungeoneering potion adds 25%, and the Dungeoneering master cape helps too.")

G[2184] = walk(2184, {
  { "Part 1, from the warped cockroaches in room 1 of the Lumbridge Catacombs.", t = 1 },
  { "Part 2, from the zombie spiders in room 2 or the warped flies in room 3.", t = 2 },
  { "Part 3, from the zombie torsos in room 4, the warped rats in room 5 or the skeletons in room 6.", t = 3 },
  { "Part 4, from the warped bats in room 7, the zombie archers in room 8, the skoblins in room 9 or the zombie mages in room 10.", t = 4 },
  { "Part 5, from Dragith Nurn in the last room.", t = 5 },
  { "Put the five parts together.", t = 7 },
})

G[2185] = walk(2185, { "Kill 30 chompy birds and claim the ogre bowman hat." })

G[4927] = walk(4927, {
  "Convince Maya in Trader Woes first, then talk to Maya at the Wendlewick fish farm.",
  "Put 10 raw lobsters in the lobster pool. You can catch them in the shadow of the waterfall to the east. Talk to Maya.",
  "Fill the food hatch next to the pool with 10 raw fish, rainbow fish or lower. Shrimp and anchovies are just to the east. Talk to Maya.",
  "Take 50 clams from the crate at the west end of the docks and operate the food dispenser controls in the centre.",
  "Add clams when the water is dirty and remove the algae until the green bar is full. If it fails, put in new lobsters and food. Talk to Maya.",
  "Fish the pool until it is empty, add a clam, and talk to Maya one last time.",
}, "Maya swaps fish for you when your backpack is full.")

G[2186] = parts(2186, {
  "by the submerged statue in the far north-west of Entrana. It looks like rocks before One of a Kind.",
  "on the surface, at the entrance to TzHaar City.",
  "by the archaeologists' camp on the plateau at the top of the stairs in Ullek.",
  "on Ice Mountain, near the Oracle.",
}, "After Fate of the Gods, place The Measure at each spot. Together they give 200,000 Divination experience.")

G[2093] = walk(2093, { "Clear the vines off an overgrown idol on Karamja (81 Woodcutting), and investigate it for The End of Gara-Dul." }, "The vines grow back after about two and a half minutes. It also works on an idol another player has cleared, and then you need no level.")

G[4064] = walk(4064, { "Defeat Amascut, the Devourer until Memoirs of the Devourer drops, and read it." })

G[3108] = walk(3108, { "Kill abyssal lords until Scions of Erebus drops, and read it." })

G[2187] = walk(2187, { "With 80 Strength, enter the secret tomb behind the statue in the centre of Het's Oasis." })

G[257] = walk(257, {
  "Bring a bucket of water, nettle tea and a hangover cure, and talk to Skippy.",
  { "Wait until Skippy stands still, then right-click and choose the option to sober Skippy up with the water.", t = 1 },
  { "Talk to Skippy with the nettle tea.", t = 2 },
  { "Talk to Skippy with the hangover cure.", t = 3 },
})

G[2188] = parts(2188, {
  "give it to the Tooth Fairy.", "give it to the Tooth Fairy.", "give it to the Tooth Fairy.", "give it to the Tooth Fairy.", "give it to the Tooth Fairy.",
}, "Give them, do not sell them. Sold teeth do not count. Claim the tooth creature at the end.")

G[3238] = walk(3238, { "After Desperate Measures, combine the cosmic focus and the cosmic pyramid into the cosmic accumulator." })

G[2094] = parts(2094, {
  "from Astea Frostweb.", "from Icy Bones.", "from the Luminescent icefiend.", "from the Skeletal Horde.", "from the Hobgoblin Geomancer.",
  "from the Unholy cursebearer.", "from Rammernaut.", "from Lexicus Runewright.", "from Sagittare.", "from the Skeletal trio.",
  "from the Necrolord.", "from the Gravecreeper.", "from Blink.", "from the Warped Gulega.", "from Dreadnaut.",
}, "Dungeoneering bosses. A perfect juju dungeoneering potion and the Dungeoneering master cape raise the chance.")

G[2189] = walk(2189, { "Bring 5 bittercap mushrooms to the Ancient Cavern and plant them in the broken fairy ring." })

G[2190] = walk(2190, { "Wield the inferno adze and talk to King Roald in Varrock Palace." })

G[2678] = walk(2678, { "Give Gregg 'Groggy' Herring the lost ring back." })

G[2259] = parts(2259, { "solve the mystery.", "solve the mystery." }, "Needs 99 Archaeology. Both have their own guide under the Archaeology masteries.")

G[2192] = walk(2192, {
  "Get an Animate Rock scroll. If yours is gone, go to the library under Unferth's house in Burthorpe, take iron oxide from the weapon rack near the stairs and use an emerald on it.",
  { "Next to the statue east of the Seers' Village bank, read the scroll, talk to the statue and turn it.", at = { 2739, 3489, 0 } },
  { "Do the same south of the Fishing Guild.", at = { 2617, 3369, 0 } },
  { "Then north of the Tower of Life.", at = { 2647, 3232, 0 } },
  { "Then west of the Brimhaven house portal.", at = { 2743, 3171, 0 } },
}, "You must have talked to Hannibus during One of a Kind.")

-- N and O -------------------------------------------------------------------------------------

G[2193] = walk(2193, { "After Heart of Stone, talk to Ariane at the Wizards' Tower, or just east of it, and claim Kipple Nano." })

G[2194] = walk(2194, { "Answer the questions of the natural historian north-east of the Rellekka Hunter area, after The Tale of the Muspah." })

G[3239] = walk(3239, {
  "With 71 Summoning, ask Bill Teach in the Port Phasmatys pub about Rocking Out for a magical cage.",
  "Get an ex-parrot from 50 Ships Mufassah, upstairs in the northern pub in Mos Le'Harmless, and use it on the cage.",
  { "Go east to the slab between the four diseased trees, west of the Mos Le'Harmless Caves, and use the cage on it.", at = { 3732, 2972, 0 } },
})

G[2095] = walk(2095, { "Kill monsters in the Monastery of Ascension and add the 22 journal pages they drop to the History of the Order." })

G[2096] = parts(2096, { "drops from the Crassian Leviathan.", "drops from Taraket the Necromancer." }, "In The Shadow Reef. Story mode counts.")

G[258] = parts(258, {
  "from your emissary.", "from your emissary.", "from your emissary.", "claim the relic helm from your emissary.",
}, "Pick one god and stay with it. Emissaries stand in Falador Park (Saradomin), Goblin Village (Bandos), north of Edgeville bank (Zamorak), south of Varrock west bank (Zaros), Draynor Village (Sliske), south of the Port Sarim jail (Seren) and by the Rusty Anchor (Godless), among others.")

G[2097] = walk(2097, { "Kill the King Black Dragon until the Last Riders book drops, and read it." }, "1/250, and better with every kill after 250. It is certain on a solo kill at 499.")

G[2195] = walk(2195, {
  "Weigh at least 1 kg. Climb over the crumbled wall and into the trapdoor of Movario's base, north of the Khazard Battlefield.",
  "Open the first door, run north past the guards and go down the stairs.",
  "Go through the old battered door, open the gate to the south, climb the spiral staircase and take the tunnel in the south wall.",
  { "Take all 100 fire runes.", t = 3 },
  { "Take all 100 death runes.", t = 4 },
  { "Take all 100 coal, in several trips or with an ore box.", t = 1 },
  { "Take all 100 magic logs, in several trips or with a wood box.", t = 2 },
}, "Magic notepaper does not work here. A portable bank deposit box also helps.")

G[2196] = walk(2196, {
  "Ask Juna about making another bowl. Without that you cannot mine more rock.",
  "With a sapphire lantern, travel by light creature to the magic stone mine and mine the rocks.",
  "Use a chisel on a larger rock to make the ornate bowl, and give it to Juna.",
})

G[2098] = walk(2098, {
  "Rummage the skeletons in the Ancient Cavern for ancient pages. In an hour that gives ten or more, against 2-3 from mithril dragons.",
  "Copy each page into your logbook as soon as you get it. Monsters drop the next page you have not copied, so otherwise you get doubles.",
  "Collect all 26. Your list below shows which are still missing.",
}, "Bring food. The skeletons can hurt you.")

G[3111] = walk(3111, { "Give Pastkeeper Sharrigan the mentor's Pastkeeper amulet, inside the Dream of Iaia near the hibernation pod." }, "The Sharrigan in the Anachronia base camp does not take it.")

G[2197] = walk(2197, {
  "Talk to Wizard Myrtle outside the Wizards' Tower to go back to the sunken Tutorial Island.",
  "Harvest delicious seaweed from the patch north of the Giant Oyster, near the large jellyfish, and fish a sea cucumber west of the Oyster.",
  "Feed both to the Giant Oyster.",
})

-- P -------------------------------------------------------------------------------------------

G[2198] = walk(2198, {
  "After River of Blood, get Haemalchemy (Vol. 2) from Vanescula Drakan on top of Castle Drakan.",
  { "Read it.", t = 1 },
  { "Talk to Vanescula again and choose a free blood essence.", t = 2 },
})

G[2199] = walk(2199, {
  { "Agrith Naar shortcut. 1 silver penny.", t = 11 },
  { "Zemouregal shortcut. 1 penny.", t = 12 },
  { "Zombie outfit. 5 pennies.", t = 5 },
  { "Cultist outfit. 3 pennies.", t = 6 },
  { "Sani & Zaff upgrade. 2 pennies.", t = 2 },
  { "Shield of Arrav. 1 penny.", t = 4 },
  { "Arrav's sword. 1 penny.", t = 9 },
  { "Necrofelinomicon. 1 penny.", t = 10 },
  { "Darklight upgrade. 5 pennies.", t = 1 },
  { "Swords of Light pack. 3 pennies.", t = 3 },
  { "Arrav outfit. 2 pennies.", t = 8 },
  { "Tiny Zemouregal. 5 pennies.", t = 7 },
}, "All from Aris, 30 silver pennies in total. That is Dimension of Disaster once and four replays, about 30 minutes each with both shortcuts. The weekly lamp is not needed.")

G[3123] = walk(3123, {
  { "Ask Bill, next to the mystical tree on the west coast of Anachronia, about the magic pot.", t = 1 },
  { "Take the tree to Ben, ask about Bill's magic pot and suggest a flower pot.", t = 2 },
  { "Give Ben an empty plant pot. For a full one, talk a second time.", t = 3 },
  { "Take the tree back and give Bill the magic pot.", t = 4 },
}, "Bill only talks about it after Mycomanagement.")

G[2031] = walk(2031, { "With 89 Farming, talk to Glouron near the spirit tree in Prifddinas." }, "Needs Plague's End and The Prisoner of Glouphrie.")

-- every memory fragment of the three chapters, a var each
local fragments = {}
for chapter, count in ipairs({ 21, 20, 20 }) do
  for i = 1, count do fragments[#fragments + 1] = { ("TNS_ROOM%d_%d"):format(chapter, i), 1 } end
end

G[2200] = walk(2200, {
  { "Give in the Shard of the Needle, then type keywords from The Needle Skips until every memory fragment of every chapter is found. The wiki's quest page lists words that work.", done = fragments },
  "Leave the quest area and claim the reward from Megan.",
}, "You do not need every keyword, only every fragment. The completion message often does not appear.")

G[3240] = walk(3240, { "After Beneath Cursed Tides, use Lev's old music box." })

-- Q and R -------------------------------------------------------------------------------------

G[2268] = walk(2268, { "Finish the Archaeology tutorial quest, Archaeology 101." })

G[2099] = parts(2099, {
  "kill the Queen Black Dragon and read it.", "kill the Queen Black Dragon and read it.", "kill the Queen Black Dragon and read it.", "kill the Queen Black Dragon and read it.",
})

G[2965] = walk(2965, { "After Heartstealer, claim the Thieving lamp from Caelyn Kadaan." })

G[3241] = walk(3241, {
  "After River of Blood, go through the gatehouse doors in the west of Darkmeyer to the roof of Castle Drakan.",
  "Get the bloodstone from Vanescula Drakan and shake it.",
}, "Wear the Darkmeyer or House Drakan outfit so the Vyrewatch do not attack. You can destroy the stone afterwards.")

G[2201] = walk(2201, {
  "Get the strange key teeth and strange key loop from Movario's base, during or after While Guthix Sleeps.",
  "In the upper level of the Ancient Cavern, hit a mithril dragon, then use both key pieces on it until they fuse. It may take a few tries, and it helps to turn auto-retaliate off.",
  { "Unlock the mithril door near the dragons.", t = 1 },
  { "Light the first hanging dragon head.", t = 2 },
  { "Light the second.", t = 3 },
  { "Light the third.", t = 4 },
}, "Bring dragonfire protection and some food.")

G[2202] = walk(2202, {
  "Use the standard spellbook and standard prayers, with full prayer points and 100% run energy. Bring no familiar and empty your backpack.",
  "Wear six pieces of Saradomin equipment and nothing of another god, plus a ring of visibility and a ghostspeak amulet unless you no longer need those.",
  "Search the holy reliquary in the basement of the Abbey of St. Elspeth Citharede until you get the Holy Cithara. It can take several tries.",
  "Play it for 50,000 Prayer experience.",
})

G[3247] = walk(3247, {
  { "Eduardo. Show a ceremonial unicorn ornament.", t = 1 },
  { "Katarina. Show a Zarosian training dummy.", t = 2 },
  { "Dorian. Show an opulent wine goblet.", t = 3 },
  { "Alpheus and Eliza. Show a totem.", t = 4 },
  { "Anna Jones. Get the Guildmaster qualification.", t = 5 },
  { "Elissa Giovanni. Show a golem instruction.", t = 6 },
  { "Asgarnia Smith. Show an Ourg megahitter.", t = 7 },
  "Dr Nabanik, Vanescula, Movario, Gee'ka, Zanik and Mr Mordaut. Solve all mysteries of Kharid-et, Everlight, Infernal Source, Stormguard Citadel, Warforge and Orthen, in that order.",
  "Tali. Finish Finding Tali.",
}, "Talk to each researcher with the item in your backpack.")

G[2273] = walk(2273, { "Send researchers on all nine general special research contracts. Your list below shows which are left." }, "Three are about the mysterious monolith, one is Philosophy, and five are the writings on the walls of the dig sites.")

G[2203] = walk(2203, {
  { "In Guthix's shrine, light the first of the four torches around the Guthixian High Druid.", t = 1 },
  { "Light the second.", t = 2 },
  { "Light the third.", t = 3 },
  { "Light the fourth.", t = 4 },
  { "Light the fifth, down the stairs below the monument.", t = 5 },
  { "Pay respects at the altar for 100,000 Prayer experience.", t = 6 },
}, "Each torch gives 10,000 Firemaking experience.")

G[3332] = walk(3332, {
  "Do the Nom-Nom-Nom-Nom special research, which comes up during Tomes of the Warlock.",
  { "With a spade, dig 1 tile north of the dead tree at the south-east corner of the Necromancer Tower (fairy ring DJP).", at = { 2677, 3234, 0 }, done = { { "QUEST_NECROMANCY_WARLOCK_RASIAL_STATE", 1 } } },
  "Talk to Rasial.",
}, "A tool leprechaun outside the monastery to the west has a spade.")

G[2100] = walk(2100, {
  { "Finish Pieces of Hate.", t = 1 },
  "Go south-west of the city walls of Mos Le'Harmless, row to Ulthven Kreath, and go north through the shimmering barrier.",
  { "On the west wall, decipher the southernmost mural. 85 Thieving.", t = 2 },
  { "The next one north. 85 Agility.", t = 3 },
  { "The next one. 85 Firemaking.", t = 4 },
  { "The last one. 85 Construction.", t = 5 },
}, "Each gives 50,000 experience in its skill.")

G[2204] = walk(2204, {
  { "Wear Jennica's ring, stand on the invisible portal in the courtyard of the Rogues' Castle (level 53 Wilderness) and operate the ring.", at = { 3290, 3939, 0 } },
  "In the Spirit Realm, go through the first prison door and close the second, then go back through the first and close that one too.",
  "Leave through the portal, go into the prison and tell the rogue you are there to free them.",
}, "This also gives one of the eight rewards for Summary Spirits.")

G[2205] = walk(2205, { { "After Rocking Out, ask the bartender of the Rusty Anchor in Port Sarim about 'rum'.", at = { 3049, 3257, 0 } } })

return G
