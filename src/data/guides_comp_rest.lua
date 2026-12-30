-- The last of the Comp cape: Kili's Knowledge, Ancient Invention, Fort Forinthry, Treasure Trails, music
-- and the Necromancy talents, written from the RuneScape Wiki. Format: see src/guides.lua.
local Forms = require("src/data/guide_forms")
local walk, parts = Forms.walk, Forms.parts
local G = {}

-- Kili's Knowledge ----------------------------------------------------------------------------

G[3347] = walk(3347, {
  "With 30 Necromancy, get the task and a soul urn from Kili in the City of Um.",
  "Fill the urn by killing 25 trolls (there are low-level ones in the City of Um troll cave) or with 3 lesser communion rituals.",
  "Give the full urn to Kili.",
})
G[3348] = walk(3348, {
  "With 40 Necromancy, get the task and a soul urn from Kili.",
  "Fill the urn by killing 50 undead or with 5 lesser communion rituals.",
  "Give Kili the full urn and a meat pie.",
})
G[3349] = walk(3349, {
  "With 50 Necromancy, get the task and a soul urn from Kili.",
  "Fill the urn by killing 75 demons or with 10 lesser communion rituals. The imps in the Karamja Volcano resource dungeon are very fast.",
  "Kill mogres with Necromancy until one drops the necromancer's flippers. 32 Slayer, and the mogre lore activity must be done.",
  "Give Kili the full urn, the flippers and an apple pie.",
})
G[3350] = walk(3350, {
  "With 60 Necromancy, get the task, a soul urn and an ankou agitator from Kili.",
  "Fill the urn by killing 50 monsters of combat level 70 or more, or with 10 greater communion rituals. The Abyss monsters have little health, and nechryael count together with their death spawns.",
  "Use the agitator on ankou that are not fighting. After ten times a stronger one appears. Kill it, with any style, for the ankou residue.",
  "Give Kili the full urn, the residue and a garden pie.",
})
G[3351] = walk(3351, {
  "With 70 Necromancy and The Spirit of War done, get the task and a soul urn from Kili.",
  "Fill the urn by killing 100 dragons with Necromancy or with 20 greater communion rituals. The baby blue dragons in Taverley Dungeon are quick.",
  "At Barrows, kill each of the six original brothers and use 20 greater necroplasm on each one's sarcophagus.",
  "For the brother whose sarcophagus is the tunnel, kill him down there, go back up before you open the chest, and use the necroplasm then.",
  "With all six vials in your backpack, search the chest in the tunnels for the united Barrows necroplasm. Do not fail the puzzle door, or you will not get it.",
  "Give Kili the full urn, the united necroplasm and a fish pie.",
}, "This one unlocks the tank armour. The power armour is a task of its own.")
G[3352] = walk(3352, {
  "With 70 Necromancy and The Spirit of War done, get the task from Kili.",
  "Get 5 royal chitins from the Kalphite Queen. Her second form must be killed with Necromancy, the first can be killed with anything.",
  "Get 5 hideous moleskins from the Giant Mole, killed with Necromancy.",
  "Give both to Kili.",
})
G[3353] = walk(3353, {
  "With 80 Necromancy, get the task, a soul urn and a spiritbound hammer from Kili.",
  "Fill the urn by killing 150 monsters on Slayer assignments with Necromancy, or with 30 greater communion rituals.",
  { "Defeat each of the four generals in the God Wars Dungeon with Necromancy. As soon as the loot appears, use the hammer on the altar in the room. After a few seconds it is too late.", done = { { "NECRO_HUB_SMITH_UNDERWORLD_EQUIPMENT_UPGRADE_T80_TANK_ZAMORAK_CHARGED", 1 }, { "NECRO_HUB_SMITH_UNDERWORLD_EQUIPMENT_UPGRADE_T80_TANK_ARMADYL_CHARGED", 1 }, { "NECRO_HUB_SMITH_UNDERWORLD_EQUIPMENT_UPGRADE_T80_TANK_BANDOS_CHARGED", 1 }, { "NECRO_HUB_SMITH_UNDERWORLD_EQUIPMENT_UPGRADE_T80_TANK_SARADOMIN_CHARGED", 1 } } },
  "Give Kili the full urn, the charged hammer and a redberry pie.",
}, "A Totem of Intimidation skips the 40 kills needed to reach each general.")
G[3354] = walk(3354, {
  "With 80 Necromancy, get the task from Kili.",
  "Get 5 Zaryte fragments from Nex. Everyone who used Necromancy in the fight gets one per kill, so a group is easiest. A kill with Death Mark may not give it.",
  "Get 5 tortured soul essences from the Queen Black Dragon, killed with Necromancy.",
  "Give both to Kili.",
})
G[3355] = walk(3355, {
  "With 90 Necromancy, get the task, a soul urn and an inert necromantic crystal from Kili.",
  "Blueberries. Ask Lupe in Soul Supplies about them, then Kharen by the gondola just north-west, then ask Kili about blueberries, Evil Bob and ScapeRune.",
  "Buy a golden fleece for 1,000 coins from Lalli, near the Fremennik Slayer Dungeon entrance (fairy ring AJR). Spin it, give the ball to Evil Bob in ScapeRune (fairy ring CIS), and bake the blueberries into a pie.",
  "Seals. With 25 greater necroplasm in your backpack, kill the Twin Furies, Helwyr, Gregorovic and Vindicta until you have 10 unpowered seals of each. Any style works, and the necroplasm is not used up.",
  "Power the seals with free backpack space. Furies: restore 10 damaged artefacts from the Infernal Source. Cywir: open 10 crystal chests in Taverley or Prifddinas. Faceless: craft 50 miasma runes, 5 per seal. Dragon Riders: take 10 dragonfire attacks with Bone Shield up, for example from metal dragons, but not the King or Queen Black Dragon.",
  "Onyx. Kill TzTok-Jad in wave 63 of the TzHaar Fight Cave with the inert crystal in your backpack, then combine the crystal with an uncut onyx.",
  "Fill the urn by finishing a Soul Reaper task with Necromancy, with the urn on you, or with 50 powerful communion rituals. A boss that drops the seals does both at once.",
  "Give Kili the pie, all 40 powered seals, the pulsating onyx and the full urn.",
}, "The levels in the list below include those for the other activities.")
G[3356] = walk(3356, {
  "With 90 Necromancy, get the task from Kili.",
  "Kill Araxxor with any style and use a greater ensouled cloth on Araxxi's body for the venomous one.",
  "Kill Solak, Telos or Vorago with Necromancy for a fragment of anima. Telos at 0% enrage is enough. There it drops on the ground, not in the rewards window.",
  "Kill the Ambassador in The Shadow Reef in normal mode, doing most of your damage with Necromancy, for Ulthven necroplasm. Story mode does not work.",
  "Give all three to Kili.",
})

-- Ancient Invention ---------------------------------------------------------------------------

---@param study string what to do with the finished blueprint
local function blueprint(id, name, study)
  return walk(id, {
    ("Buy the '%s' blueprint from other players, or make it as below."):format(name),
    "With 95 Archaeology, finish the Howl's Floating Workshop mystery at the Stormguard Citadel.",
    "Collect torn blueprint fragments there by excavating any hotspot or material cache.",
    "With 70 Crafting, make the blueprint at the drafting bench in Howl's workshop. The tradeable one costs 300 fragments, a random one 250.",
    study,
  }, "A random untradeable blueprint is never a double, so those also lead to all three.")
end
G[2746] = blueprint(2746, "ancient gizmos", "Study it. 85 Invention, or 68 with an extreme invention potion.")
G[2747] = blueprint(2747, "ancient tools", "Study it. 93 Invention, or 76 with an extreme invention potion.")
G[2748] = walk(2748, {
  "With 95 Archaeology, finish the Howl's Floating Workshop mystery at the Stormguard Citadel.",
  "Collect torn blueprint fragments there by excavating any hotspot or material cache.",
  "With 70 Crafting, make the 'XP Capacitor' blueprint at the drafting bench in Howl's workshop. It costs 300 fragments, a random untradeable one 250.",
  "Study it. 106 Invention, or 89 with an extreme invention potion.",
}, "A random untradeable blueprint is never a double. The achievement also accepts a tradeable copy.")

-- One-offs ------------------------------------------------------------------------------------

G[3259] = parts(3259, {
  "48 yew frames, 75 Construction.",
  "50 elder frames, 90 Construction.",
  "60 magic frames, 80 Construction.",
  "80 elder frames, 99 Construction.",
  "50 magic frames, 85 Construction. Needs Murder on the Border.",
  "70 elder frames, 95 Construction. Needs Unwelcome Guests.",
  "48 mahogany frames, 60 Construction. Needs Unwelcome Guests, a talk with Oak and the eastern border wall.",
  "42 magic frames, 80 Construction. Needs Dead and Buried.",
  "12 elder frames, 92 Construction. Needs Ancient Awakening.",
}, "Start each one at the Fort Forinthry blueprints in the Workshop. Every tier 3 also takes 6 stone wall segments, and tiers 1 and 2 come first. Noted materials work.")

G[446] = walk(446, {
  "Visit the place, finish the quest or do the activity that unlocks each missing track. The list below names the first missing ones.",
  "The wiki's list of music tracks tells where each one unlocks.",
}, "Many come from quests, so leave this until those are done. Four are not needed: Monkey See, Monkey Do; Run, Escape!; We Menaphites, We Fight!; and Welcome To The Easter Fete.")

G[430] = walk(430, {
  "Do hard or elite clue scrolls until one gives you a puzzle box.",
  "Slide the tiles into the empty space until the picture is whole. The hint in the bottom left corner shows it.",
}, "On hard clues, talk to the person who gave you the box afterwards for the next clue.")

G[442] = walk(442, {
  "Do elite clue scrolls until one gives you a celtic knot.",
  "Turn the loops with the arrows until the runes match wherever two loops cross. A match gets a green circle. The flip button shows the runes hidden underneath.",
}, "There are interactive solvers online.")

G[3269] = parts(3269, {
  "finish one easy clue scroll.", "finish one medium clue scroll.", "finish one hard clue scroll.", "finish one elite clue scroll.", "finish one master clue scroll.",
}, "Clue scrolls drop from monsters, pickpocketing and gathering skills. Treasure Trail Points buy them too.")

G[3376] = parts(3376, {
  "tier 1, level 2.",
  "tier 2, level 20 and 50 souls.",
  "tier 3, level 40 and 400 souls.",
  "tier 4, level 60 and 2,000 souls.",
  "tier 3, level 40 and 400 souls.",
  "tier 4, level 60 and 2,000 souls.",
  "tier 5, level 70 and 4,500 souls.",
  "tier 6, level 80 and 8,500 souls.",
  "tier 7, level 99 and 35,000 souls.",
  "tier 4, level 62 and 2,000 souls.",
  "tier 5, level 70 and 4,500 souls.",
  "tier 6, level 80 and 8,500 souls.",
  "tier 5, level 73 and 4,500 souls.",
  "tier 5, level 76 and 4,500 souls.",
  "tier 3, level 44 and 400 souls.",
  "tier 6, level 80 and 8,500 souls.",
  "tier 6, level 86 and 8,500 souls.",
  "tier 7, level 92 and 35,000 souls.",
  "tier 4, level 60 and 2,000 souls.",
  "tier 5, level 70 and 4,500 souls.",
  "tier 6, level 80 and 8,500 souls.",
}, "Buy them at the Well of Souls in the City of Um, one talent point each. The 21 points come only from fighting with Necromancy, 5.74 million Necromancy and Defence experience in all. The souls come from rituals. Higher tiers also need a talent of the tier before, and some a quest.")

return G
