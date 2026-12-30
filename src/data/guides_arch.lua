-- Archaeology mastery walkthroughs (part of the Trimmed comp cape), written from the RuneScape Wiki.
-- Format: see src/guides.lua.
local G = {}

local DESK = { 3362, 3355, 0 }
local STUDY = "Study each thing below to unlock its research, then send your team from the research notes at the Archaeology Campus. "

local SKALDRUN, VANESCULA, NABANIK = { 3429, 3701, 0 }, { 3696, 3209, 0 }, { 3352, 3195, 0 }
local GEEKA, ZANIK, JIMMY, UTU = { 2678, 3402, 0 }, { 2418, 2833, 0 }, { 1786, 1297, 0 }, { 4453, 3442, 0 }

---Several steps that all finish with one mystery; each can be ticked by hand on the way.
---@param steps table[] the list to add to
---@param name string
---@param when table
---@param parts table[] { text, at }
local function mystery(steps, name, when, parts)
  for i, p in ipairs(parts) do
    steps[#steps + 1] = { text = i == 1 and name .. ": " .. p[1] or p[1], at = p[2], when = when, tick = #parts > 1 or nil }
  end
end

---The first 31 mysteries share one var, a bit each.
local function bit(n) return { "ARCH_MYSTERY_COMPLETE_1", 1, bit = n } end
---Later ones have a var each.
local function solved(name) return { "ARCH_MYSTERY_" .. name .. "_COMPLETED", 1 } end

local BOOKS = { "BOOK_UNLOCK_1", "BOOK_UNLOCK_2", "BOOK_UNLOCK_3", "BOOK_UNLOCK_4", "BOOK_UNLOCK_5" }

---Journal pages found, by the game's own number for each, 32 to a var.
local function pages(first, last)
  local out = {}
  for n = first, last do out[#out + 1] = { BOOKS[n // 32 + 1], 1, bit = n % 32 } end
  return out
end

---A guide for one mystery with its own achievement.
local function single(var, tip, parts)
  local steps = {}
  for i, p in ipairs(parts) do steps[i] = { text = p[1], at = p[2], done = p.done, when = i == #parts and solved(var) or nil } end
  return { tip = tip, steps = steps }
end

---A site's special research: { name, level, what to study, var, at }.
local function research(site, tip, list)
  local steps = {}
  for i, r in ipairs(list) do
    steps[i] = { text = ("%s (%d): study %s."):format(r[1], r[2], r[3]), at = r[5], when = { ("ARCH_RESEARCH_%s_%s_COMPLETED"):format(site, r[4]), 1 } }
  end
  return { tip = STUDY .. "The number is the Archaeology level." .. (tip and " " .. tip or ""), steps = steps }
end

-- Daemonheim ----------------------------------------------------------------------------------

G[3448] = single("DAEMONHEIM_A_NEW_HOME", "Needs 87 Archaeology.", {
  { "Excavate Tokshak's ring and Balarak's ring from the castle hall rubble.", done = { { "MEMORY_UNLOCK_1", 1, bit = 0 }, { "MEMORY_UNLOCK_1", 1, bit = 9 } } },
  { "Excavate Halak's ring (tunnelling equipment repository), Yorga's pipe (botanical reserve) and the tarnished plaque (communal space).", done = { { "MEMORY_UNLOCK_1", 1, bit = 8 }, { "MEMORY_UNLOCK_1", 1, bit = 7 }, { "MEMORY_UNLOCK_1", 1, bit = 6 } } },
  { "Hand each one in to Skaldrun, then talk to them about A New Home.", SKALDRUN },
})

G[3449] = single("DAEMONHEIM_A_NEW_FORM", "Needs 113 Archaeology and 95 Dungeoneering.", {
  { "Excavate the polished stone and 'Charm plate' from the projection space.", done = { { "MEMORY_UNLOCK_1", 1, bit = 5 }, { "MEMORY_UNLOCK_1", 1, bit = 4 } } },
  { "Excavate the chunk of primal alloy (security booth), and the cracked totem and mangled trinket (traveller's station).", done = { { "MEMORY_UNLOCK_1", 1, bit = 3 }, { "MEMORY_UNLOCK_1", 1, bit = 2 }, { "MEMORY_UNLOCK_1", 1, bit = 1 } } },
  { "Hand each one in to Skaldrun, then talk to them about A New Form.", SKALDRUN },
})

G[3450] = single("DAEMONHEIM_A_NEW_AGE", "Needs 113 Archaeology, 95 Dungeoneering, A New Home, A New Form, the Thought Process research and Twilight of the Gods. The token does not appear without them.", {
  { "Excavate a strange token from the projection space, security booth or traveller's station, and inspect it." },
  { "Talk to Skaldrun about the mystery.", SKALDRUN, done = { { "ARCH_MYSTERY_DAEMONHEIM_A_NEW_AGE", 3 } } },
  { "Talk to Valluta, near Merethiel in the Lost Grove (fairy ring BJS).", done = { { "ARCH_MYSTERY_DAEMONHEIM_A_NEW_AGE", 4 } } },
  { "Talk to the Smuggler at the mysterious engine in the Daemonheim depths, then inspect the engine." },
  { "Talk to Skaldrun again.", SKALDRUN },
})

G[3451] = research("DAEMONHEIM", "The depths need 95 Dungeoneering and a restored 'friendship bracelet'.", {
  { "Imposing Stature", 75, "the statue of a dragonkin, one floor up in Daemonheim", "DRAGONKIN_STATUE", { 3449, 3740, 1 } },
  { "Rest at the New Frontier", 79, "the remnants of a meeting space in the northernmost room of the ground floor", "LOBBY_REMNANTS", { 3448, 3745, 0 } },
  { "On the Threshold of the Mind", 103, "the imposing door in the north-eastern room of the ground floor", "DEPTHS_DOOR", { 3461, 3751, 0 } },
  { "Making Sense of Sense", 109, "the research tables in the north-eastern corner of the depths", "RESEARCH_TABLE" },
  { "Thought Process", 113, "the mysterious engine in the depths", "PROJECTION_ENGINE" },
})

-- Everlight -----------------------------------------------------------------------------------

local everlight = {}
mystery(everlight, "Queen of the Icyene (42)", bit(8), {
  { "find the four Queen's journal pages in the prodromoi or monoceros remains.", { 3733, 3231, 0 } },
  { "Talk to Vanescula Drakan. Choose [more...] if she only offers Fallen Angels.", VANESCULA },
})
mystery(everlight, "Fallen Angels (42)", bit(12), {
  { "excavate the prodromoi or monoceros remains, or the keramos caches, until you find the icyene remains.", { 3733, 3231, 0 } },
  { "Talk to Vanescula.", VANESCULA },
  { "Excavate the prodromoi remains until you find the 'frying pan', and restore it.", { 3733, 3231, 0 } },
  { "With the remains and the restored pan in your backpack, go down the cliff south of the tent and rebury the empty grave.", { 3691, 3183, 0 } },
  { "Talk to Vanescula again.", VANESCULA },
})
mystery(everlight, "Fall and Rise (61)", bit(10), {
  { "find the five athlete's journal pages at the Dominion Games stadium: stadio debris, podium or icyene weapon rack.", { 3795, 3227, 0 } },
  { "Talk to Vanescula.", VANESCULA },
})
mystery(everlight, "The Dour of Bable (72)", bit(9), {
  { "find the four Archon's journal pages in the oikos studio debris (72) or oikos fishing hut remnants (84).", { 3739, 3176, 0 } },
  { "Talk to Vanescula.", VANESCULA },
})
mystery(everlight, "The Epic of Hebe (92)", bit(11), {
  { "find the five excerpts in the acropolis debris (92) or bibliotheke debris (109).", { 3749, 3140, 0 } },
  { "Talk to Vanescula.", VANESCULA },
})
mystery(everlight, "Hallowed Be... (105)", bit(13), {
  { "excavate 300 mosaic pieces from the stockpiled art (105) or optimatoi remains (117), and restore the 'Hallowed Be the Everlight' painting yourself." },
  { "With a restored Dominion torch, light the sconce at the door under the Acropolis and go into the cave.", { 3762, 3151, 0 } },
  { "Go west and north through the tunnel, over the rubble, and dive in the water east of the mosaics with both hands free." },
  { "Pick up the three cogs (north, west and south) and repair the mechanisms. Study the lighthouse mechanism while you are here, for the Like Clockwork research." },
  { "Surface, restore the mosaics with the 300 pieces while carrying the painting, and use the elevator." },
})
mystery(everlight, "The Everlight (105)", bit(14), {
  { "restore the statue of Padosan with 10 white marble and a restored Dominion torch (40 Construction), and open it for the gold Dominion medal.", { 3810, 3242, 0 } },
  { "Bring the medal to Padomenes in the White Knights' Castle courtyard.", { 2977, 3342, 0 } },
  { "Restore a kantharos cup (oikos studio debris) and the four bucklers: prodromoi (amphitheatre), psiloi (oikoi), hetairoi (acropolis) and optimatoi (stadium)." },
  { "Ride the lighthouse elevator and put the four bucklers on the brackets on the walls." },
  { "Use the controls in this order. North row: middle. South: west. East: south. West: middle. North: east. East: middle. West: north. South: east. East: middle. West: south. South: west. East: south. Leaving resets it." },
  { "Ride the elevator up again and dip the kantharos cup into the Everlight." },
})
G[2355] = { tip = "The number is the Archaeology level. Vanescula Drakan becomes a research consultant when all seven are done.", steps = everlight }

G[2363] = research("EVERLIGHT", nil, {
  { "Lions and Unicorns and Centaurs, Oh My!", 42, "the mound of earth north-east of the scaffolding you arrive by", "MAIN_ISLAND", { 3719, 3217, 0 } },
  { "Ode to a Midsummer Morning", 51, "the amphitheatre stage", "AMPHITHEATRE", { 3770, 3303, 0 } },
  { "Stadio Ga Ga", 69, "the fallen column at the Dominion Games stadium", "DOMINION_GAMES", { 3806, 3187, 0 } },
  { "Home, Sweet Home", 72, "the partial statue of a woman, west of the statue of Hebe", "OIKOS", { 3746, 3178, 0 } },
  { "Like Clockwork", 84, "the lighthouse mechanism: dive at the northern end of the underwater cave", "LIGHTHOUSE" },
  { "Ground of the Polis", 92, "the stone tablet on the northern platform of the Acropolis", "ACROPOLIS", { 3752, 3157, 0 } },
  { "Battle of Optimatoi", 105, "the icyene skeletons in the underwater cave", "UNDERWATER_CAVE" },
})

---A statue to rebuild and open.
local function statue(name, item, level, x, z)
  return {
    text = ("Restore the statue of %s, give it a restored %s (%d Archaeology), and open it."):format(name, item, level),
    at = { x, z, 0 },
    when = { "ARCH_EVERLIGHT_EXPLORATION_STATUE_" .. name:upper(), 3 },
  }
end

G[2364] = {
  tip = "Each statue takes 10 unnoted white marble and 40 Construction. The one of Padosan is part of The Everlight mystery too.",
  steps = {
    statue("Hebe", "hallowed lantern", 42, 3768, 3179),
    statue("Mesomedes", "Everlight harp", 51, 3768, 3277),
    statue("Padosan", "Dominion torch", 69, 3810, 3242),
    statue("Tromple", "Rod of Asclepius", 92, 3702, 3160),
  },
}

G[2365] = {
  tip = "Golden butterflies appear at random, so look out for one while you excavate here.",
  steps = { { text = "Catch a golden butterfly at Everlight. One place they appear is near the Dominion Games podium.", at = { 3795, 3227, 0 }, when = { "CHEEVO_ARCHAEOLOGY_EVERLIGHT_SEEKERS_JOB", 1 } } },
}

-- Infernal Source -----------------------------------------------------------------------------

local infernal = {}
mystery(infernal, "Eyes in Their Stars (24)", bit(15), {
  { "interact with the gutted fireplace in the Star Lodge cellar." },
  { "Excavate the lodge bar storage or lodge art storage for the four founder's journal pages." },
  { "Take two crests of Dagon from the chests in the cellar, and excavate a third from the lodge art storage. Restore the damaged ones (14 goldrune and 18 orthenglass each)." },
  { "Put all three crests on the fireplace, then climb down." },
})
mystery(infernal, "Embrace the Chaos (29)", bit(16), {
  { "find the four cultist's diary pages in the Dungeon of Disorder (footlocker, sacrificial altar or debris), and read or transcribe each." },
  { "In the north-east chamber, take chalk and three red candles from the boxes. Repair the circle, then replace and light each candle." },
  { "Chant over the candles. East: Et Daemonium Renascitur. North: Ceterum Aperuerit Ianuam. West: Ordo Animam Capit." },
  { "Go through the portal." },
})
mystery(infernal, "Contract Claws (29, 35 Prayer, part of Land of the Goblins)", bit(17), {
  { "bring a dog as follower, red dye, bacon, frog spawn, dragon bones, a goblin potion, a fake beard, a way to lose life points, and either a harlequin cow or a checked vanilla, chocolate and strawberry cow." },
  { "Talk to Ophiuchus, by the portal in the Vestibule of Futility. The portals here often send you astray until you have a restored chaos star (68 Archaeology)." },
  { "Vestibule: Aries with the dog following; Pisces with the bones; Virgo, feed it the bacon; Scorpio, give it the frog spawn; Libra, do the Raspberry emote before and after the portal." },
  { "The Harrowing: Gemini with the cows; Cancer, use the red dye on it; Leo while below full life points; Taurus, do the Angry emote before and after the portal." },
  { "Dagon Overlook: Sagittarius with a protection prayer or deflect curse on; Capricorn wearing the beard." },
  { "Dagon Overlook, Aquarius: take everything off, drink the goblin potion, go through the portal, put an item on to turn back, then talk." },
})
mystery(infernal, "Dagon Bye (68, Assistant qualification)", bit(18), {
  { "restore a chaos star, from the Shakroth remains or the Who Dis? research, and carry it or add it to your tool belt." },
  { "Go down through the Dagon and chaos portals to the hydra portal at the bottom, and talk to Dagon the Gatekeeper." },
  { "Press the signs on the floor (not the portals): Libra, Virgo, Scorpio, Aquarius, Libra, Pisces, Virgo, Aries, Sagittarius, Pisces, Capricorn, Aquarius, Aquarius." },
})
G[2372] = { tip = "Do them in this order: each one opens the way to the next. The number is the Archaeology level.", steps = infernal }

G[2377] = research("INFERNALSOURCE", nil, {
  { "Starry Eyed", 40, "the Star Lodge sign in the north-west corner of the cellar", "STAR_LODGE" },
  { "The Dark Underbelly", 40, "the sacrificial altar in the Dungeon of Disorder", "DUNGEON_OF_DISORDER" },
  { "Abandon All Hope", 40, "the portal chamber in the Vestibule of Futility", "VESTIBULE_OF_FUTILITY" },
  { "Deeper and Down", 68, "the hellhound marker near the byzroth remains, south-west in the Harrowing", "HARROWING" },
  { "Who Dis?", 68, "the trapped demon, by clicking the Dagon portal from the Dagon Overlook to the hydra portal", "DAGON_OVERLOOK" },
  { "Hell Mouths", 98, "the hydra gate where Dagon the Gatekeeper stands, at the bottom", "HYDRA_GATE" },
})

G[2378] = {
  tip = "Needs 20 Archaeology.",
  steps = { { text = "Loot all six abandoned chests in the Star Lodge cellar: four on the west side and two on the east." } },
}

-- Kharid-et -----------------------------------------------------------------------------------

local kharidet = {}
mystery(kharidet, "Breaking the Seal (12)", bit(0), {
  { "talk to Dr Nabanik twice for the damaged centurion's seal.", NABANIK },
  { "Excavate the fort debris until the entrance is clear.", { 3373, 3178, 0 } },
  { "Restore the seal (6 Third Age iron and 2 Zarosian insignia) and go in with it in your backpack.", { 3373, 3178, 0 } },
})
mystery(kharidet, "Prison Break (12)", bit(1), {
  { "find custodian's log pages 1 and 2 in the legionary remains, castra debris or administratum debris." },
  { "Talk to Liam in the fortress for the prison dial, and fix the third dial on the wall right of the prison door." },
  { "Press the buttons left of the door: shadow, blood, smoke, ice." },
  { "Find pages 3 and 4 in the same places, or in the prison." },
})
mystery(kharidet, "Time Served (47)", bit(2), {
  { "excavate an ancient timepiece from the praesidio remains in the prison block, and restore it." },
  { "Inspect the ancient mechanism in the prison and insert the timepiece." },
})
mystery(kharidet, "The Cult of Orcus (74)", bit(4), {
  { "find the three pater's log pages in the chapel debris (74), pontifex remains (81) or Orcus altar (86)." },
  { "Talk to Dr Nabanik.", NABANIK },
})
mystery(kharidet, "Decimation (107)", bit(6), {
  { "find the six commander's log pages in the ancient magick munitions (107), praetorian remains (114) or war table debris (118)." },
  { "Talk to Dr Nabanik.", NABANIK },
})
mystery(kharidet, "Shadow Fall (107)", bit(5), {
  { "find the five praetorian's log pages in the same three places." },
  { "Talk to Dr Nabanik.", NABANIK },
})
mystery(kharidet, "The Forgotten Prisoner (107)", bit(3), {
  { "with the pontifex signet ring and legatus pendant, pass the maximum security barrier in solitary confinement and talk to the strange device." },
  { "Answer: Xil'gar Trog; a demon soul; you're in prison; you committed treason. Then agree to help." },
  { "Excavate a portable phylactery from the ancient magick munitions, restore it and bring it to the device." },
})
mystery(kharidet, "The Vault of Shadows (107)", bit(7), {
  { "power all eight shadow anchors (see Light and Shadow), and restore the four spell scrolls: 'Incite Fear' (58), 'Exsanguinate' (86), 'Smoke Cloud' (100) and 'Animate Dead' (107)." },
  { "Ice button, past the prison's eastern door: cast 'Incite Fear' beside the dial on the western wall, then press it. The puzzles come in a fixed order, whichever button you use." },
  { "Puzzle 1, facing north (+ forward, - back): NE+, E+, NE-, SW-, S+ twice, SE+ twice, centre+, N-, S-, W+, NW+. Leaving a room resets its puzzle." },
  { "Blood button: cast 'Exsanguinate' beside the dial on the chapel's northern wall, past the pontifex barrier." },
  { "Puzzle 2, facing north: SW-, C+, NW+ twice, SW-, C- twice, NE+, SE+, C-, NE- twice, C- twice, NE-, C-, SW-, SE+, C+, SE+, C+, SE+, SW+, C+, SW-, C+ twice." },
  { "Smoke button: cast 'Smoke Cloud' beside the dial next to the oven in the culinarum." },
  { "Puzzle 3. Number the side controls 1 to 4 from left to right, and the middle line 5 to 8 going away from the door: 5-, 2, 7-, 3, 3, 4-, 2, 7-, 2-, 1, 1, 8-, 1, 1, 3, 3, 8, 3, 3, 7-, 4, 8, 4-. No sign means forward." },
  { "Shadow button: cast 'Animate Dead' beside the dial in the westernmost room of the praetorium (enter by the war table)." },
  { "Puzzle 4. Number the V of controls 1 to 5 from left to right, 3 being furthest from the door: 3+ twice, 1-, 3- twice, 1-, 5-, 2+ twice, 4+, 1-, 3-, 1+, 5-, 3+ twice, 5+, 2-, 3-, 2-, 3+ twice, 4+ twice, 3+ twice." },
  { "Take the shadow engrammeter from the vault and fill it with 500 vibrant or better memories. Enriched ones count double; energy does not work." },
  { "Use it in the middle of the vault, then bring the memory to Dr Nabanik.", NABANIK },
  { "Go back to the vault with the memory and talk to Trindine." },
})
G[2387] = { tip = "The number is the Archaeology level. The Vault of Shadows quest is the same content: progress in one counts for both.", steps = kharidet }

G[2396] = research("KHARIDET", nil, {
  { "Demon Door", 40, "the outer wall debris just south-east of the entrance, inside the fortress", "BREACHED_WALL" },
  { "Proving Grounds", 40, "the barracks rubble in the doorway of the barracks' north-west building", "CASTRA" },
  { "Cell, a Door", 47, "a cell door in the prison block", "CARCEREM" },
  { "Lockdown", 58, "the central vault, found during The Vault of Shadows", "VAULT_OF_SHADOWS" },
  { "Requiescat in Pace", 86, "the Orcus stained glass window in the chapel", "SANCTUM" },
  { "Where There's Smoke...", 100, "the oven in the culinarum", "CULINARUM" },
  { "Shadow Play", 107, "the war table inside the praetorium", "PRAETORIUM" },
})
table.insert(G[2396].steps, 6, {
  text = "Nom-Nom-Nom-Nom (86): the Head of Research in the Exam Centre offers this during the Tomes of the Warlock quest. The quest can be finished without it.",
  when = { "ARCH_RESEARCH_KHARIDET_TOMES_OF_THE_WARLOCK_COMPLETED", 1 },
})

G[2397] = {
  tip = "All worlds share the charge, and anyone can add to it.",
  steps = { { text = "When the pylons reach 100% they are active for 30 minutes: excavate anything in the main fortress in that time.", at = { 3373, 3178, 0 }, when = { "CHEEVO_ARCHAEOLOGY_KHARIDET_PYLON", 1 } } },
}

G[2398] = {
  tip = "80 pylon batteries, 10 for each anchor. Repeating the Zarosian I collection for Soran in Varrock gives 20 each time. Two anchors need 58 Archaeology and the pontifex signet ring.",
  steps = {
    { text = "Get 80 pylon batteries." },
    { text = "Power the five you can walk to: south-west of the entrance, south-east of it near the ruined building, south-west of the chapel on the wall, and east of and behind the kitchen." },
    { text = "Power the one south of the barracks, over the crumbled wall." },
    { text = "Power the one on the chapel's south wall, past the barrier, and the one behind the chapel, over the crumbled wall." },
  },
}

-- Stormguard Citadel --------------------------------------------------------------------------

local stormguard = {}
mystery(stormguard, "Atonement (70)", bit(19), {
  { "excavate the exile's vow from the Ikovian memorial, then talk to Gee'ka.", GEEKA },
})
mystery(stormguard, "Leap of Faith (70)", bit(22), {
  { "try the portal to the citadel, then excavate an Ikovian gerege from the Ikovian memorial, restore it and add it to your tool belt.", GEEKA },
  { "Go through the portal and try to cross the gap, then excavate the Ikovian memorial until you find the Boots of Flight. Add them to your tool belt." },
  { "Cross two gaps to the north." },
})
mystery(stormguard, "The Spy Who Loved Metal (76)", bit(20), {
  { "find the three mission reports in the Keshik ger (76) or tailory debris (81)." },
  { "Talk to Gee'ka.", GEEKA },
})
mystery(stormguard, "Wing Out (76, 40 Smithing)", bit(23), {
  { "find the damaged wingsuit v1 in the northern building of the Keshik memorial site. Restore it and add it to your tool belt." },
  { "Leap from the bridge edge west of the site, fly south-west to the next bridge edge, and leap again to land." },
  { "Climb down the rope west of the building and take the lightning conductor north of the central pillar." },
  { "Climb up, leap from the same edge, and fly south-east to the south-east Research and Development island. Climb down the rope at its south-west edge and take the second conductor." },
  { "Climb up, leap from the bridge edge and fly past the lightning posts." },
})
mystery(stormguard, "A Study in Aether (85)", bit(21), {
  { "find the five project pages. Any of these has them: weapons (85), gravitron (91) or flight (111) research debris, Keshik tower debris (95), destroyed golem (98), Keshik weapon rack (103), aetherium forge (112) or Howl's workshop debris (118)." },
  { "Talk to Gee'ka.", GEEKA },
})
mystery(stormguard, "Howl's Floating Workshop (95)", bit(24), {
  { "with the wingsuit v3 and a Stormguard gerege on your tool belt, use the gravitational core in the middle of the site." },
  { "Study the drafting bench in the workshop, and complete the Back to the Drawing Board research (95, no boosts).", DESK },
  { "Go back and investigate the drafting bench." },
})
G[2320] = { tip = "The number is the Archaeology level.", steps = stormguard }

G[2327] = research("STORMGUARD", "Some need the wingsuit v2, from Wing Out; Howl's workshop needs a Stormguard gerege on your tool belt.", {
  { "Ikovian Tragedy", 70, "the northern or southern archway of the Ikovian temple", "TEMPLE_OF_IKOV", GEEKA },
  { "Deer-ly Departed", 81, "the memorial megalith at the Keshik memorial site", "KESHIK_MEMORIAL" },
  { "Night and Day", 95, "the Keshik coat of arms at the Nightguard tower (wingsuit)", "GUARD_TOWERS" },
  { "Back to the Drawing Board", 95, "the drafting bench in Howl's workshop, and search it", "HOWLS_DRAFTING_TABLE" },
  { "The Aetherium Giant", 98, "the war golem arm in the middle of the south-western islands (wingsuit, while flying)", "RESEARCH_AND_DEVELOPMENT" },
  { "Howling Man", 118, "the theoretical blueprints in Howl's workshop", "HOWLS_LABORATORY" },
})

---A citadel portal to power.
local function portal(n, where) return { text = ("Activate the %s portal with 20 quintessence."):format(where), when = { "ARCH_STORMGUARD_PORTAL_" .. n, 1 } } end

G[2328] = {
  tip = "Needs 76 Archaeology, 70 Divination, the wingsuit v2 from Wing Out, and 80 quintessence, not noted.",
  steps = { portal(1, "north-east"), portal(2, "north-west"), portal(3, "south-west"), portal(4, "south-east") },
}

G[2329] = {
  tip = "Armadyl is not at the tower during parts of Sliske's Endgame: finish the quest or its replay first. Burthorpe Castle does not work.",
  steps = {
    { text = "Excavate an aviansie dreamcoat from the tailory debris (81 Archaeology) and restore it." },
    { text = "Give it to Armadyl at the top of Armadyl's Tower for the Ring of Solomon relic.", when = { "ARCH_RELIC_ACQUIRED_1", 1, bit = 16 } },
  },
}

-- Warforge ------------------------------------------------------------------------------------

local warforge = {}
mystery(warforge, "Out of the Crucible (83)", bit(28), {
  { "study the huge barricade in the crucible and excavate it until it is gone, then go into the tunnels." },
})
mystery(warforge, "The First Commander (76)", bit(25), {
  { "find the five pages. Any of these has them: gladiatorial goblin remains (76), crucible stands debris (81), goblin dorm debris (83), Yu'biusk animal pen (94), Kyzaj champion's boudoir (100) or Bandos's sanctum debris (115)." },
  { "Talk to Zanik.", ZANIK },
})
mystery(warforge, "Into the Forge (83, 35 Dungeoneering, 28 Fishing)", bit(29), {
  { "investigate the northern door of Thalmund's Forge. You need 11 keys; the twelfth is already in it." },
  { "Excavate for three: one in the crucible arena, one by the goblin dorm debris (south tunnels) and one by the Big High War God shrine (north tunnels)." },
  { "Run the south-east, south, west and north-west tunnels for four. Let the messages in each finish, or you leave without the key." },
  { "From the top level's tunnel entrance, choose both left and right for one, and try the southern forge door for another." },
  { "Mine the copper, tin or necrite in the south for one, and fish the eels from the bridge in the middle for one (bring 100 bait). Each is certain by 50 catches: stay with one kind." },
  { "Use all the keys on the northern forge door and pull the lever in the middle of the room." },
})
mystery(warforge, "Forge War! (89)", bit(27), {
  { "find the Forge War! page in the Big High War God shrine (89), goblin trainee remains (97) or Warforge scrap pile (104)." },
  { "Talk to Zanik.", ZANIK },
})
mystery(warforge, "You Have Chosen... (100)", bit(30), {
  { "complete the Power Behind the Throne research.", DESK },
  { "Get a 'Forged in War' sculpture and a Dorgeshuun spear from the Kyzaj champion's boudoir, or from the Too Many Bones and Power Behind the Throne research. Restore both." },
  { "In the crucible arena with both, insert the sculpture into Bandos's throne, and press the hidden switch on the broken wall to the east." },
  { "With the Hob-da-Gob and First Chosen pages found, talk to Zanik about this mystery until they have taken the spear and a cutscene plays.", ZANIK },
})
mystery(warforge, "Heart of the Forge (110)", bit(26), {
  { "find the five pages in the Warforge weapon rack (110) or makeshift pie oven (119)." },
  { "Talk to Zanik.", ZANIK },
})
G[2338] = { tip = "The number is the Archaeology level. All but The First Commander need Out of the Crucible.", steps = warforge }

G[2345] = research("WARFORGE", nil, {
  { "Melting Point", 83, "the grille in the middle of the crucible arena", "CRUCIBLE" },
  { "Northside", 97, "the Big High War God shrine in the north goblin tunnels", "NORTH_TUNNELS" },
  { "Dwarven Forge", 97, "the hallmark on the western wall of the small room inside Thalmund's Forge", "THALMUNDS_FORGE" },
  { "Too Many Bones", 100, "the animal skull in the animal pens, south-west of the forge's southern door", "SOUTH_TUNNELS" },
  { "Power Behind the Throne", 100, "Bandos's throne, after riding the lift down", "BANDOS_THRONE" },
  { "Big High War Chest", 119, "the weapons cache behind Bandos's sanctum, after You Have Chosen...", "BANDOS_SANCTUM" },
})

-- Orthen --------------------------------------------------------------------------------------

G[2405] = single("ORTHEN_HUNTER", "Needs 90 Archaeology.", {
  { "Find Foothold, On Varanusaurs, Rumours of the Raksha and The Greatest Hunt in the varanusaur remains (90), dragonkin reliquary (96) or dragonkin coffin (99).", done = pages(82, 85) },
  { "Talk to Mr Mordaut at the Anachronia base camp." },
})

G[2406] = single("ORTHEN_PORTALS", "Needs 90 Archaeology, and 70 Runecrafting, Crafting and Divination. Bring 20 ancient vis, 20 orthenglass and 20 quintessence, not noted. The order matters: each device unlocks the research for the next.", {
  { "Talk to Mr Mordaut at the Anachronia base camp about this mystery, and activate the device east of the lodestone." },
  { "Activate the device outside the Crypt of Varanus." },
  { "Complete the Incomplete Portal Network I research and read its report, then activate the device outside the observation outpost with 20 ancient vis." },
  { "Complete Incomplete Portal Network II and read its report, then activate the device in the Moksha ritual site with 20 orthenglass. Know Thy Measure opens the site." },
  { "Complete Incomplete Portal Network III and read its report, then activate the device north of Laniakea, by the stairs, with 20 quintessence." },
})

G[2407] = single("ORTHEN_CLERIC", "Needs 101 Archaeology.", {
  { "Find Dinosaurs 101, Next of Kin, Cosmic Ordering and Pain! It! Black! at the autopsy tables (101) or experiment workbenches (102).", done = pages(86, 89) },
  { "Talk to Mr Mordaut at the Anachronia base camp." },
})

G[2408] = single("ORTHEN_OUTPOST_PYLON", "Needs 90 Archaeology and the Associate qualification. Hover over a symbol to see its number. Desperate Measures is not needed.", {
  { "Talk to Mr Mordaut about the dig site, then go in by the north door of the observation outpost." },
  { "Interact with the dragonkin pylon and set the symbols to 3, 1, 5, then 4, 1, 4, then 1, 6, 7." },
  { "Inspect the strange device in your backpack and peer into it." },
  { "At the entrance to the Moksha ritual site, use the dragonkin statue and give the pass phrase: Sha, Cra, Lith, Kab." },
  { "Set the symbols to 5, 1, 6, then 4, 1, 8, then 5, 1, 4, and go down the stairs." },
})

G[2409] = single("ORTHEN_MYSTIC", "Needs 106 Archaeology.", {
  { "Find Ethical Concerns, Higher States, Moksha and Raksha in the Aughra remains (106) or Moksha device (108).", done = pages(90, 93) },
  { "Talk to Mr Mordaut at the Anachronia base camp." },
})

G[2410] = single("ORTHEN_MOKSHA_MEMORIES", "Needs 108 Archaeology, 86 Hunter and Know Thy Measure. Bring a rope and a small fishing net.", {
  { "Study the Moksha device in the middle of the Moksha ritual site." },
  { "Excavate a master control from the Moksha device, or get one from the Mind Your Head research. Excavate a singing bowl from the Aughra remains. Restore both." },
  { "Use the master control on the central platform and solve the signal puzzle three times. The Fragmented Memories page on the wiki has pictures of the three solutions." },
  { "Inspect the platform again, then catch a yellow salamander south-west of the site: set a trap on a young tree, and check it with the singing bowl in your backpack." },
  { "Bring the tranquil salamander to the platform and inspect it." },
})

G[2411] = single("ORTHEN_SCIENTIST", "Needs 113 Archaeology and Fragmented Memories.", {
  { "Find The One Above All, Father of Dragons, Raksha Observations and One... Voice... in the xolo mine (113), xolo remains (119) or Saurthen debris (120).", done = pages(94, 97) },
  { "Talk to Mr Mordaut at the Anachronia base camp." },
})

G[2412] = single("ORTHEN_XOLO_POWER", "Needs 120 Archaeology and Fragmented Memories. It adds 150 power at the mysterious monolith.", {
  { "Excavate a lingam stone from the Moksha device and restore it." },
  { "Try the door to Xolo City once, then again with the stone in your backpack." },
  { "Excavate a 'Raksha' idol and a gold dish from the Saurthen debris, and restore both." },
  { "Put the dish on the xolo temple pyramid in the south, and the idol on the building just west of it." },
  { "Interact with the mysterious monolith at the Archaeology Campus.", { 3360, 3380, 0 } },
})

G[2413] = research("ORTHEN", nil, {
  { "Let Sleeping Kin Lie", 70, "the pods in the Nodon Hibernatorium, reached during or after Desperate Measures", "HIBERNATORIUM" },
  { "Breath of Fire", 99, "the funeral pyre in the middle of the Crypt of Varanus", "CRYPT_OF_VARANUS" },
  { "Necropsy", 101, "the autopsy table inside the observation outpost", "OBSERVATION_OUTPOST" },
  { "Mind Your Head", 108, "the Moksha device in the Moksha ritual site", "MOKSHA_LABORATORY" },
  { "Xolo Dorado", 120, "the xolo temple pyramid in Xolo City", "XOLO_CITY" },
})

-- Senntisten ----------------------------------------------------------------------------------

G[3021] = single("SENNTISTEN_EMPTY_CHILDREN", "Needs 66 Archaeology.", {
  { "Find a warning letter in the marketplace debris (63) and a scrawled note in the gladiator remains (66).", done = pages(107, 108) },
  { "Study the table in the house at the far south of the Nodon Front.", { 1707, 1218, 0 } },
  { "Complete the research it unlocks: Complete the Pattern, Solve the Puzzle.", DESK },
  { "Talk to Jimmy.", JIMMY },
  { "Find a bloodstained note in the marketplace debris.", done = pages(111, 111) },
  { "Squeeze through the scaffolding in the south-west corner of Senntisten, and investigate the notes under the chair in the house.", { 1671, 1235, 0 } },
})

G[3022] = single("SENNTISTEN_NIGHT_THEATRE", "Needs 67 Archaeology and the Crossing that Bridge research, which comes from Secrets of the Inquisition.", {
  { "Find A critic's review, articles 1 and 2 in the cathedral debris (62), 3 in the Inquisitor remains (64), 4 in the marketplace debris (63) and 5 in the citizen remains (67).", done = pages(113, 117) },
  { "Talk to Jimmy.", JIMMY },
})

G[3023] = single("SENNTISTEN_INQUISITION_SECRETS", "Needs 67 Archaeology.", {
  { "Find the Inquisitor's memoirs: page 1 in the ministry remains (60), 2 in the cathedral debris outside its north-east wall (62), and 3 and 4 in the Inquisitor remains (64). Nothing works before page 2.", done = pages(98, 101) },
  { "Excavate and restore the four funerary urns: smoke, shadow, blood and ice." },
  { "Activate any of the statues, such as this one in the cathedral. It uses up the urns.", { 1749, 1256, 0 } },
  { "Go upstairs in the Inquisition Headquarters, just east of the Inquisitor remains, and open only these drawers: BC, E, M, R, T, UV and WX. Page 5 is inside.", done = pages(102, 102) },
  { "Study the scaffolding north of Jimmy, and complete the Crossing that Bridge research. If you cannot see the scaffolding, log out and in.", { 1792, 1310, 0 } },
  { "Squeeze through the scaffolding and find pages 6 and 7 in the citizen remains (67).", { 1792, 1310, 0 }, done = pages(103, 104) },
  { "Find page 8 in the ministry remains in the cathedral. It needs all the earlier pages.", done = pages(105, 105) },
  { "Tell the cathedral's north-west statue: Vincit qui se vincit.", { 1749, 1256, 0 } },
  { "Tell its south-east statue: Oderint dum metuant.", { 1767, 1238, 0 } },
  { "Go into the secret chamber and talk to Aurelius." },
})

G[3024] = research("SENNTISTEN", nil, {
  { "The Hidden Chamber", 60, "the bookcase in the north-western corner of the cathedral", "CATHEDRAL", { 1744, 1257, 0 } },
  { "Prime Real Estate", 63, "the market stall outside the colosseum gateway", "MARKETPLACE", { 1682, 1322, 0 } },
  { "Complete the Pattern, Solve the Puzzle", 63, "the table in the small house at the far south of the Nodon Front", "PUZZLE_BOX", { 1707, 1218, 0 } },
  { "Are You Not Entertained?", 66, "the gladiator bones in the middle of the Colosseum", "COLOSSEUM" },
  { "Crossing that Bridge", 67, "the scaffolding north of Jimmy, after page 5 of Secrets of the Inquisition", "BRIDGE", { 1792, 1310, 0 } },
})

---One cathedral window.
local function window(name, x, z)
  local var = "ARCH_SENNTISTEN_STAINED_GLASS_WINDOW_" .. name:upper()
  return { text = ("Repair the %s window with 100 ancient glass shards."):format(name:lower()), at = { x, z, 0 }, when = { var, 100 }, show = { { "Shards", var } } }
end

G[3025] = {
  tip = "Needs 80 Crafting and 400 ancient glass shards, which you find while excavating in Senntisten.",
  steps = { window("Smoke", 1740, 1255), window("Shadow", 1752, 1267), window("Ice", 1766, 1229), window("Blood", 1778, 1241) },
}

-- Moonrise ------------------------------------------------------------------------------------

G[5003] = single("MOONRISE_SHADOWS", "Needs 52 Archaeology and Secrets of Amberfell.", {
  { "Find ancient tablets I to IV in the lunar wheel debris (52), arbour rubble (59), weaver's hut debris (66) or shrine debris (75).", done = pages(123, 126) },
  { "Talk to Utu.", UTU },
})

G[5004] = single("MOONRISE_INITIATE", "Needs 75 Archaeology and Secrets of Amberfell. Bring cooked meat, a lit white or black candle and a jug of wine.", {
  { "Talk to the ??? south-east of the temple doors, who turns out to be Utu.", UTU },
  { "Inspect an offering bowl west of the temple doors.", { 4442, 3446, 0 } },
  { "Restore two offering bowls and use one on each damaged bowl.", { 4442, 3446, 0 }, done = { { "ARCH_MYSTERY_MOONRISE_INITIATE_BOWL_1_STATE", 1 }, { "ARCH_MYSTERY_MOONRISE_INITIATE_BOWL_2_STATE", 1 } } },
  { "Use the cooked meat on the western bowl, the lit candle on the middle one and the jug of wine on the eastern one. Left-clicking the meat eats it." , { 4442, 3446, 0 }, done = { { "ARCH_MYSTERY_MOONRISE_INITIATE_BOWL_1_STATE", 2 }, { "ARCH_MYSTERY_MOONRISE_INITIATE_BOWL_2_STATE", 2 }, { "ARCH_MYSTERY_MOONRISE_INITIATE_BOWL_3_STATE", 1 } } },
  { "Talk to Utu.", UTU },
})

G[5005] = single("MOONRISE_CULT", "Needs 82 Archaeology and Path of the Initiate.", {
  { "Find ancient tablets V to VIII in the cauldron debris (82) or blood altars (88).", done = pages(127, 130) },
  { "Talk to Utu.", UTU },
})

G[5006] = single("MOONRISE_WOLVES", "Needs 88 Archaeology and Secrets of Amberfell. Slabs are uncommon, but certain once you are ten levels above the spot.", {
  { "Find one lunar slab at each kind of spot: lunar wheel debris (52), arbour rubble (59), weaver's hut debris (66), shrine debris (75), cauldron debris (82) and blood altar (88)." },
  { "Fill the lunar wheel by Utu clockwise from the full moon: waxing gibbous, first quarter, waxing crescent, new moon, (waning crescent is fixed), last quarter, waning gibbous.", UTU },
  { "Talk to Utu once the wheel hums.", UTU },
})

G[5007] = single("MOONRISE_REVOLUTION", "Needs the other four Moonrise mysteries.", {
  { "Go into the Moonrise Temple and out again, or log out and in.", { 4442, 3446, 0 } },
  { "Reflect at the memorial that now stands in Utu's place.", UTU },
})

G[5008] = research("MOONRISE", nil, {
  { "The Beast Within", 75, "the human remains outside the Moonrise Temple", "REMAINS", { 4442, 3446, 0 } },
  { "Bloodwine, Sweat and Tears", 82, "the broken cauldron inside the temple", "CAULDRON" },
  { "An Unceremonious End", 88, "the dead colossus inside the temple", "KAYAZU" },
})

return G
