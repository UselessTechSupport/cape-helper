-- Master Quest cape: the New Varrock task sets of Dimension of Disaster, written from the RuneScape Wiki.
-- All of it is instanced, so there are no arrows. Format: see src/guides.lua.
local Forms = require("src/data/guide_forms")
local walk, parts = Forms.walk, Forms.parts
local G = {}

-- Easy ----------------------------------------------------------------------------------------

G[2043] = walk(2043, { "Pickpocket one of the zombies in New Varrock." })
G[2044] = walk(2044, { "Kill a zombie cow in the pen by the east wall and take its hide.", "Have it tanned by the tanner near the west wall." })
G[2045] = walk(2045, { "Bring a lockpick and open any treasure chest in New Varrock. The guide for Pick All lists where they are." })
G[2046] = walk(2046, { "Cook meat from an undead cow or chicken." })
G[2047] = walk(2047, { "Sell something to any shop in New Varrock." })

-- Medium --------------------------------------------------------------------------------------

G[2049] = parts(2049, {
  "on the top floor of the church in the north-east. Bring curdled milk.",
  "in the east bank, by the Trial Announcer. Bring doogle leaves.",
  "in the Temple of Zamorak in the south-east corner. Bring Dimies the sardine.",
  "east of Gertrude's house. Bring the Necrofelinomicon.",
}, "When all four have left, they are at Fluffs' grave by the west wall, next to the west bank.")
G[2050] = walk(2050, {
  "Pick cadava berries near the entrance of the Apothecary's house and have them made into a cadava potion.",
  "Take the potion to Romeo's head, on a chain in Zemouregal's study in the north-west of the castle's ground floor. You need a vial of orange mist to get in.",
})
G[2051] = walk(2051, { "Open half of New Varrock's treasure chests with a lockpick. The guide for Pick All lists where they are." })
G[2052] = walk(2052, { "In the treasure room of Zemouregal's castle, use the scrying pool and click the first 6 options." })
G[2053] = walk(2053, { "Buy thread (4 zemomarks) and hardleather (1 zemomark) from the tanner's store and craft any piece of hardleather armour." }, "Any iron, imphide or hardleather helmet, body or legs will do.")

-- Hard ----------------------------------------------------------------------------------------

G[2055] = walk(2055, { "Search the footlocker in the north-east room upstairs in the castle for the vault key.", "Open the outer door of the vault on the same floor and deface the three paintings on the north wall." })
G[2056] = walk(2056, {
  "With an empty jug, get wine of Zemouregal from the south-west room on the castle's ground floor.",
  "Buy a doogle leaf from Xuan. Get a vial in the general store, fill it at the sink west of the church, add the leaf and then the wine.",
  "Give the Zemouregal brew to Tiny Zemouregal.",
})
G[2057] = parts(2057, {
  "New Varrock east bank, upstairs.",
  "house west of New Varrock Museum, upstairs.",
  "Blue Moon Inn, upstairs.",
  "Blue Moon Inn, upstairs.",
  "Blue Moon Inn, upstairs.",
  "Thessalia's Fine Clothes, upstairs.",
  "house south of Blue Moon Inn, upstairs.",
  "house south of Blue Moon Inn, upstairs.",
  "house adjacent to Phoenix Gang Hideout entrance.",
  "house adjacent to New Varrock southern church.",
  "house north of New Varrock Museum.",
  "Gertrude's Food, upstairs.",
  "range house west of Aubury's Rune Shop.",
  "range house west of Aubury's Rune Shop.",
  "house east of Blue Moon Inn.",
  "house west of New Varrock Museum, upstairs.",
  "Blue Moon Inn, upstairs.",
  "Blue Moon Inn, upstairs.",
  "Delrith's area (requires Dimension of Disaster: Demon Slayer to access).",
  "New Varrock northern church.",
  "New Varrock northern church.",
  "warehouses south of Apothecary.",
  "outside House adjacent to Black Arm Gang hideout.",
  "house east of Blue Moon Inn.",
  "Aubury's Rune Shop.",
  "New Varrock northern church, upstairs.",
  "New Varrock southern church.",
  "Horvik's Armour Shop.",
  "Zaff's Superior Spellcasting, upstairs.",
  "Black Arm Gang/Phoenix Gang Hideout, upstairs.",
  "Black Arm Gang/Phoenix Gang Hideout, upstairs.",
  "Black Arm Gang/Phoenix Gang Hideout, upstairs.",
  "Black Arm Gang/Phoenix Gang Hideout, upstairs.",
  "Black Arm Gang/Phoenix Gang Hideout, upstairs.",
  "Black Arm Gang/Phoenix Gang Hideout, upstairs.",
  "house adjacent to Black Arm Gang hideout.",
  "directly outside the door to the Black Arm Gang hideout.",
  "house south of New Varrock Sword Shop.",
  "house south of New Varrock Sword Shop.",
  "house south of New Varrock Sword Shop, upstairs.",
  "house south of New Varrock Sword Shop, upstairs.",
  "New Varrock Sword Shop.",
  "New Varrock Sword Shop.",
  "New Varrock General Store.",
  "New Varrock General Store.",
  "house by north gate.",
  "New Varrock west wall, upstairs.",
  "anvil house adjacent to Aubury's Rune Shop, upstairs.",
  "New Varrock west bank, upstairs.",
  "Tanner's shop.",
}, "Bring a lockpick. The six chests in a gang hideout can only be collected in one of the two, and that is enough.")
G[2058] = parts(2058, {
  "in your first playthrough or in Shield of Arrav.",
  "in the other of the two.",
}, "You can only join one gang at a time. Finish Dimension of Disaster once, then join the other gang in Dimension of Disaster - Shield of Arrav.")
G[2059] = walk(2059, { "Finish Cat's Bane.", { "Inspect Fluffs' grave by the west wall, next to the west bank.", done = { { "Q200_ACHIEVEMENT_HARD5", 1 } } }, "Inspect the grave a second time." })

-- Elite ---------------------------------------------------------------------------------------

G[2061] = walk(2061, { "In the museum, press the big red button south of Orlando Smith and use all four options." }, "Each needs the level of its Codex Ultimatus ability, but you do not need to have read the book.")
G[2062] = walk(2062, { "Defeat a New Varrock guard." })
G[2063] = walk(2063, {
  "Get a full level 20 set from the guards or from other players. That is a steel helm, body and legs, or a spider silk hood, top and bottom, or a studded leather coif, body and chaps.",
  "Wear it in New Varrock and use the Salute emote.",
}, "With the Sani & Zaff upgrade from Aris, you can buy seven spider silk from Zaff instead and craft the robes.")
G[2064] = walk(2064, {
  "In Curse of Arrav, fight Zemouregal until about 30% health, when the wave of exploding cows comes, and then stop attacking.",
  "Destroy all the protection portals. Until then the cows do no damage.",
  "Stay on the far side of Zemouregal from the cows until five have hit, then finish the fight.",
}, "Pick up healing orbs to stay alive.")
G[2065] = walk(2065, { "Bring a lockpick and a vial of orange mist to Zemouregal's study, in the north-west of the castle's ground floor, and open the lost property chest." }, "Boosts do not work.")

return G
