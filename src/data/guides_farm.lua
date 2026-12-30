-- The Manor Farm (E-I-E-I-O) and Anachronia farm (E-I-E-DI-NO) breeding log walkthroughs, parts of the
-- Trimmed comp cape, written from the RuneScape Wiki. Format: see src/guides.lua.
local G = {}

local GRANNY = { 2646, 3357, 0 }

---One line of the breeding log.
local function breed(var, name, how) return { text = name .. ": " .. how, when = { "POF_COLLECTION_BREED_" .. var, 1 } } end

local SHINY = "the shiny one, 1 in 1,000 from any pair. Get two parents with Sparkling (+2%), Glistening (+3%, slot 2 or 3) and Radiant (+5%, slot 3); all three on both make it 20%. Trait re-rollers help."

-- Manor Farm ----------------------------------------------------------------------------------

---@param level integer Farming level of the animal
---@param pen string the pen it grows in, and what that takes
---@param pair string where the first two come from
---@param time string average time in the breeding pen
local function manor(level, pen, pair, time, extra, steps)
  table.insert(steps, 1, { text = ("With %d Farming, get a male and a female: %s. Grow them to adult in %s, then move them to the breeding pen."):format(level, pair, pen), at = GRANNY })
  return { tip = "Only animals you breed yourself count, not bought or checked ones. The breeding pen takes " .. time .. " on average, if they are fed." .. (extra and " " .. extra or ""), steps = steps }
end
local SMALL = "a small pen (20 Construction)"
local MEDIUM = "a medium pen (40 Construction)"
local LARGE = "a large pen (60 Construction)"

G[2593] = manor(17, SMALL, "Granny Potterington gives you rabbits in the tutorial, and wild rabbits drop them", "12 minutes", nil, {
  breed("RABBIT_BROWN", "Common brown rabbit", "breed two brown rabbits. They never have any other breed, except a shiny."),
  breed("RABBIT_CREAM", "Rellekkan cream rabbit", "kill bunnies near the swaying tree in the Fremennik Province, or buy one unchecked on the Grand Exchange, and use it as a parent."),
  breed("RABBIT_WHITE", "Piscatorian cottontail rabbit", "breed a cream rabbit with another cream or a brown one. White rabbits in the Piscatoris Hunter area give them too, as parents."),
  breed("RABBIT_SHINY", "Jackalope", SHINY),
})

G[2592] = manor(28, SMALL, "chicken eggs are 25 beans at the Farmers' Market, and hatch as a hen or a rooster", "1h 46m", "Any pair can have any breed. Good Breeding on the parents helps with new ones.", {
  breed("CHICKEN_WHITE", "Common white chicken", "breed a hen with a rooster. A rooster chick counts as this one."),
  breed("CHICKEN_BROWN", "Bandosian bantam chicken", "breed any hen with a rooster."),
  breed("CHICKEN_RED", "Varrockian red chicken", "breed any hen with a rooster."),
  breed("CHICKEN_OOMLIE", "Oomlie bird", "breed any hen with a rooster."),
  breed("CHICKEN_SHINY", "Lizard chicken", SHINY),
})

G[2595] = manor(35, MEDIUM, "sheep are 30 beans at the Farmers' Market once you own the medium pen deed", "3h 32m", "The parents' breed does not matter, only the season and hour (UTC). A seasonaliser with its wheel (5,000 beans) changes the season.", {
  breed("SHEEP_WHITE", "White sheep", "breed any ewe and ram between 09:00 and 21:00."),
  breed("SHEEP_BLACK", "Black sheep", "breed any ewe and ram between 21:00 and 09:00."),
  breed("SHEEP_GREEN", "Springsheared sheep", "breed in spring, March to June."),
  breed("SHEEP_RED", "Summerdown sheep", "breed in summer, June to September."),
  breed("SHEEP_YELLOW", "Fallfaced sheep", "breed in autumn, September to December."),
  breed("SHEEP_BLUE", "Winterwold sheep", "breed in winter, December to March."),
  breed("SHEEP_SHINY", "Golden sheep", SHINY),
})

G[2598] = manor(49, LARGE, "Kandarin cows and bulls are 100 beans each at the Farmers' Market", "7h 8m", "The scent traits are not required, but make the flavoured cows much easier.", {
  breed("COW_BASIC", "Kandarin cow", "breed a Kandarin cow with a bull."),
  breed("COW_CHOCOLATE", "Chocolate cow", "breed Kandarin parents, best with the Chocolatey Goodness trait."),
  breed("COW_STRAWBERRY", "Strawberry cow", "breed Kandarin parents, best with the Strawberry Scented trait."),
  breed("COW_VANILLA", "Vanilla cow", "breed Kandarin parents, best with the Touch of Vanilla trait."),
  breed("COW_SHINY", "Harlequin cow", SHINY),
})

---A chinchompa needs a parent of its own breed.
local function chin(var, name, wild) return breed("CHINCHOMPA_" .. var, name, "needs a parent of this breed. Hunt " .. wild .. " (1 in 250 per trap).") end
G[2594] = manor(54, SMALL, "hunt them, or buy them unchecked on the Grand Exchange", "4h 8m", "A baby always takes the breed of one of its parents, so you need all eight. Pairing two different breeds covers both.", {
  chin("GREY", "Grey chinchompa", "chinchompas"),
  chin("CARNIVOROUS", "Carnivorous chinchompa", "carnivorous chinchompas"),
  chin("VOLATILE", "Volatile chinchompa", "volatile chinchompas"),
  chin("COBALT", "Cobalt chinchompa", "cobalt skillchompas"),
  chin("VIRIDIAN", "Viridian chinchompa", "viridian skillchompas"),
  chin("AZURE", "Azure chinchompa", "azure skillchompas"),
  chin("CRIMSON", "Crimson chinchompa", "crimson skillchompas"),
  chin("CRYSTAL", "Crystal chinchompa", "crystal skillchompas"),
  breed("CHINCHOMPA_SHINY", "Golden chinchompa", SHINY),
})

G[2596] = manor(64, MEDIUM, "spiders drop spider eggs, which are also on the Grand Exchange", "5h 49m", "The parents' breed does not matter, only the season and hour (UTC). A seasonaliser with its wheel (5,000 beans) changes the season.", {
  breed("SPIDER_SPIRIT", "Spirit spider", "breed any two between 09:00 and 21:00."),
  breed("SPIDER_NIGHT", "Night spider", "breed any two between 21:00 and 09:00."),
  breed("SPIDER_FEVER", "Fever spider", "breed in spring, March to June."),
  breed("SPIDER_GIANT", "Giant spider", "breed in summer, June to September."),
  breed("SPIDER_CORPSE", "Zombie spider", "breed in autumn, September to December."),
  breed("SPIDER_ICE", "Ice spider", "breed in winter, December to March."),
  breed("SPIDER_SHINY", "Araxyte spider", SHINY .. " The araxyte egg from Araxxi does not count."),
})

G[2599] = manor(71, LARGE, "yaks on Neitiznot drop Fremennik yaks (1 in 300), which are also on the Grand Exchange", "11 hours", "Start with two Fremennik yaks: they can have both breeds. Two spirit yaks only have spirit yaks.", {
  breed("YAK_FREMENNIK", "Fremennik yak", "breed two Fremennik yaks."),
  breed("YAK_SPIRIT", "Spirit yak", "breed any two yaks. Making pack yak pouches rarely gives one, as a parent."),
  breed("YAK_SHINY", "Sacred yak", SHINY),
})

G[2597] = manor(81, MEDIUM, "harvesting morchella, bittercap, Arc mushrooms or Mort Myre fungus gives gloomshrooms, which are also on the Grand Exchange", "11h 53m", "Start with two gloomshrooms: they have every breed but daemoncap.", {
  breed("ZYGOMITE_MORT_MYRE", "Gloomshroom zygomite", "needs a gloomshroom parent, best two."),
  breed("ZYGOMITE_MORCHELLA", "Zanarian zygomite", "breed any two zygomites."),
  breed("ZYGOMITE_ARC", "Arcspore zygomite", "breed any two zygomites."),
  breed("ZYGOMITE_DUNG", "Daemoncap zygomite", "breed any two that are not gloomshrooms, such as your Zanarian and arcspore ones."),
  breed("ZYGOMITE_SHINY", "Magical zygomite", SHINY),
})

G[2600] = manor(92, LARGE, "dragons drop eggs of their own colour (1 in 1,200), which are also on the Grand Exchange", "20h 50m", "A pair has its own colour or the next one: green, blue, red, black. Two different colours also give those in between.", {
  breed("DRAGON_GREEN", "Green dragon", "breed two green dragons."),
  breed("DRAGON_BLUE", "Blue dragon", "breed two green or two blue dragons."),
  breed("DRAGON_RED", "Red dragon", "breed two blue or two red dragons."),
  breed("DRAGON_BLACK", "Black dragon", "breed two red or two black dragons. The Queen Black Dragon drops the egg at 1 in 200, for a parent."),
  breed("DRAGON_SHINY", "Royal dragon", "breed two black dragons with Frost Breath, Poisonous Breath and Shock Breath between them. That gives 5%; Sparkling, Glistening and Radiant in the free slots add to it."),
})

-- Anachronia ----------------------------------------------------------------------------------
-- No arrows here: the map positions on the island are not trusted.

---@param level integer Farming level of the animal
local function ranch(level, pen, pair, time, extra, steps)
  table.insert(steps, 1, { text = ("With %d Farming, get a male and a female: %s. Grow them to adult in %s, then move them to the breeding pen (55 Construction)."):format(level, pair, pen) })
  return { tip = "Only animals you breed yourself count, not bought or checked ones. Any pair of the species can have any of its breeds. The breeding pen takes " .. time .. " on average, if they are fed." .. (extra and " " .. extra or ""), steps = steps }
end
local RANCH_SMALL = "the small pen (45 Construction)"
local RANCH_MEDIUM = "the medium pen (80 Construction)"
local RANCH_LARGE = "a large pen (90 Construction)"

G[2643] = ranch(42, RANCH_SMALL, "common green frogs are 100 beans at the Farmers' Market on Anachronia", "5h 30m", nil, {
  breed("FROG_GREEN", "Common green frog", "breed any two frogs."),
  breed("FROG_RED", "Phantasmal poison frog", "breed any two frogs. Good Breeding on the parents helps."),
  breed("FROG_BLUE", "Sky-blue poison frog", "breed any two frogs. Good Breeding on the parents helps."),
  breed("FROG_YELLOW", "Golden poison frog", "breed any two frogs. Good Breeding on the parents helps."),
  breed("FROG_SHINY", "Cactoad", SHINY),
})

G[2644] = ranch(102, RANCH_SMALL, "green salamanders are 100 beans at the Farmers' Market on Anachronia", "16h 30m", "Skilling in the Dream of Iaia can give any of the four normal breeds, as parents.", {
  breed("SALAMANDER_COMMON", "Green salamander", "breed any two salamanders."),
  breed("SALAMANDER_ORANGE", "Orange salamander", "breed any two salamanders. Good Breeding on the parents helps."),
  breed("SALAMANDER_RED", "Red salamander", "breed any two salamanders. Good Breeding on the parents helps."),
  breed("SALAMANDER_BLACK", "Black salamander", "breed any two salamanders. Good Breeding on the parents helps."),
  breed("SALAMANDER_SHINY", "Wytchfire salamander", SHINY),
})

---A jadinko is likeliest from parents of its own breed.
local function jadinko(var, name) return breed("JADINKO_" .. var, name, "breed any two jadinkos, best with a parent of this breed.") end
G[2631] = ranch(76, RANCH_MEDIUM, "hunting jadinkos gives them rarely, and they are on the Grand Exchange", "16h 38m", "A baby is likelier to take a parent's breed, so it helps to get the ones you miss as parents.", {
  jadinko("AMPHIBIOUS", "Amphibious jadinko"),
  jadinko("AQUATIC", "Aquatic jadinko"),
  jadinko("CAMOUFLAGED", "Camouflaged jadinko"),
  jadinko("CANNIBAL", "Cannibal jadinko"),
  jadinko("CARRION", "Carrion jadinko"),
  jadinko("COMMON", "Common jadinko"),
  jadinko("DISEASED", "Diseased jadinko"),
  jadinko("IGNEOUS", "Igneous jadinko"),
  jadinko("SHADOW", "Shadow jadinko"),
  breed("JADINKO_DRACONIC", "Draconic jadinko", "rarer than the rest. Two draconic parents make it likelier, more so with the Strong Genes trait."),
  breed("JADINKO_SHINY", "Luminous jadinko", SHINY),
})

G[2632] = ranch(97, RANCH_MEDIUM, "feral, venomous and ripper dinosaurs drop them, and they are on the Grand Exchange", "19 hours", nil, {
  breed("VENOMOUS_DINOSAUR_BASIC", "Feral dinosaur", "breed any two varanusaurs, best with a feral parent."),
  breed("VENOMOUS_DINOSAUR_SPRING", "Venomous dinosaur", "breed any two varanusaurs, best with a venomous parent."),
  breed("VENOMOUS_DINOSAUR_SUMMER", "Ripper dinosaur", "breed any two varanusaurs, best with a ripper parent."),
  breed("VENOMOUS_DINOSAUR_SHINY", "Hypnotic dinosaur", SHINY),
})

---A large dinosaur: one breed from the wild, two that only come from breeding, and the shiny.
local function dinosaur(level, var, plural, source, time, basic, second, third, shiny)
  return ranch(level, RANCH_LARGE, source .. ", and they are on the Grand Exchange", time, "Irwinsson sells a random dinosaur egg for 80 hunter marks.", {
    breed(var .. "_BASIC", basic, "breed any two " .. plural .. "."),
    breed(var .. "_SPRING", second, "breed any two " .. plural .. ". Good Breeding on the parents helps."),
    breed(var .. "_SUMMER", third, "breed any two " .. plural .. ". Good Breeding on the parents helps."),
    breed(var .. "_SHINY", shiny, SHINY),
  })
end
---Every large dinosaur but the brutish one is Big Game Hunter prey.
local function prey(plural, also) return "Big Game Hunter gives " .. plural .. " rarely" .. (also and ", as does killing " .. also or "") end

G[2634] = dinosaur(98, "ARCANE_APOTERRASAUR", "arcane apoterrasaurs", prey("arcane apoterrasaurs"), "22h 55m",
  "Arcane apoterrasaur", "Arcane apoterrasaur natura", "Arcane apoterrasaur iratum", "Arcane apoterrasaur lucidum")
G[2633] = dinosaur(100, "BRUTISH_DINOSAUR", "brutish dinosaurs", "wild brutish dinosaurs drop them", "22h 55m",
  "Brutish dinosaur", "Beach dinosaur", "Forest dinosaur", "Magnificent dinosaur")
G[2635] = dinosaur(104, "QUAD_SCIMITOPS", "scimitops", prey("scimitops"), "22h 55m",
  "Scimitops", "Scimitops palus", "Scimitops blavum", "Scimitops lucidum")
G[2636] = dinosaur(106, "BAGRADA_REX", "bagrada rexes", prey("bagrada rexes", "Orikalka"), "25 hours",
  "Bagrada rex", "Bagrada nemus", "Bagrada purpura", "Bagrada lucidum")
G[2637] = dinosaur(108, "SPICATI_APOTERRASAUR", "spicati apoterrasaurs", prey("spicati apoterrasaurs"), "25 hours",
  "Spicati apoterrasaur", "Spicati apoterrasaur tilia", "Spicati apoterrasaur purpura", "Spicati apoterrasaur lucidum")
G[2638] = dinosaur(110, "QUAD_ASCIATOPS", "asciatops", prey("asciatops"), "25 hours",
  "Asciatops", "Asciatops acta", "Asciatops aurum", "Asciatops lucidum")
G[2639] = dinosaur(112, "CORBICULA_REX", "corbicula rexes", prey("corbicula rexes", "Rathis"), "25 hours",
  "Corbicula rex", "Corbicula gelum", "Corbicula malum", "Corbicula lucidum")
G[2640] = dinosaur(115, "OCULI_APOTERRASAUR", "oculi apoterrasaurs", prey("oculi apoterrasaurs"), "27 hours",
  "Oculi apoterrasaur", "Oculi apoterrasaur oceanum", "Oculi apoterrasaur glacies", "Oculi apoterrasaur lucidum")
G[2641] = dinosaur(117, "QUAD_MALLETOPS", "malletops", prey("malletops"), "27 hours",
  "Malletops", "Malletops palus", "Malletops purpura", "Malletops lucidum")
G[2642] = dinosaur(118, "PAVOSAURUS_REX", "pavosaurus rexes", prey("pavosaurus rexes", "Pthentraken"), "29 hours",
  "Pavosaurus rex", "Pavosaurus nemus", "Pavosaurus desertum", "Pavosaurus lucidum")

return G
