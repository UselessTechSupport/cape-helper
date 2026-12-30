-- Hand-written walkthroughs, by achievement id. An achievement with none still gets its live checklist.
--   text   what to do
--   at     { x, z, level } where, drawn as an arrow
--   when   { var, value, bit = n } the step is done once the var, or that one bit of it, is at least value
--          or { var, value, any = { vars } } once any of those is
--   all    { { var, value, bit = n, name = what }, ... } the step is done only while every one of them holds
--   quests { quest, ... } done once all of those quests are; it can still be ticked by hand
--   tick   it can be ticked by hand as well, for things the var may only notice later
--   show   { { label, var }, ... } live numbers under the step
--   done   { { var, value, bit = n, most = m }, ... } the work is done, though the achievement itself only sees the claim
--          after it. All of them must hold, or one with any = true. It can still be ticked by hand.
-- A step with none of `when`, `all`, `quests` or `done` is only ticked by hand. Any step without `when` or `all` also counts
-- as done once a later step has ticked itself, except one with `done` that comes before a claim still open.
local State = require("src/state")
local G = require("src/data/guides_comp")
for achievement, guide in pairs(require("src/data/guides_trim")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_arch")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_salty_sandy")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_farm")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_sets")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_quest_a")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_quest_e")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_quest_l")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_quest_s")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_varrock")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_comp_rest")) do G[achievement] = guide end
for achievement, guide in pairs(require("src/data/guides_reaper")) do G[achievement] = guide end

G[393] = {
  tip = "Free to play and no combat needed: almost nothing inside is aggressive.",
  steps = {
    { text = "Go in through the jail entrance behind the Training Centre, between Barbarian Village and Edgeville.", at = { 3075, 3455, 0 } },
    { text = "Enter the second cell on the left, the empty one, and pull back the poster to reach the old jail." },
    { text = "Go down the stairs in the middle of the west half, then back up the stairs to the east and south through the corridor." },
    { text = "In the northernmost room of the east half, go up the stairs and pull the old lever on the west side." },
    {
      text = "Go back down, through the jail door that is now unlocked, and open the treasure chest in the middle.",
      when = { "SOPS_REWARD_GIVEN", 1 },
    },
  },
}

G[394] = {
  tip = "Nothing here is aggressive, so you can run past everything. Each floor's prize asks a security question.",
  steps = {
    { text = "Climb down the hole in the middle of Barbarian Village and claim the Gift of Peace on floor 1.", at = { 3082, 3421, 0 }, when = { "SOS_WAR_REWARD", 1 } },
    { text = "Take the way down beside it and claim the Grain of Plenty on floor 2.", when = { "SOS_FAM_REWARD", 1 } },
    { text = "Continue down and claim the Box of Health on floor 3.", when = { "SOS_PEST_REWARD", 1 } },
    { text = "Continue down and claim the Cradle of Life on floor 4.", when = { "SOS_DEATH_REWARD", 1 } },
  },
}

G[1842] = {
  tip = "Herby Werby gives at most 100 potent herbs a week (reset Wednesday 00:00). Both unlocks cost 400, so start early.",
  steps = {
    { text = "Climb down the tree roots in the north-east of Anachronia and play Herby Werby to 100 points each week. Knock the healthy herbs (white particles) off the zygomites." },
    { text = "Buy the herb bag from the Ancient Zygomite elder outside the cave.", when = { "DINO_HERB_BAG_UNLOCKED", 1 } },
    { text = "Buy the herb bag upgrade from the elder.", when = { "DINO_HERB_BAG_UPGRADED", 1 } },
  },
}

G[2767] = {
  steps = {
    { text = "Switch to the Lunar spellbook." },
    {
      text = "On Lunar Isle, talk to Baba Yaga in the chicken-legged house in the north of the town.",
      at = { 2083, 3931, 0 },
      when = { "RC_ZMI_LUNAR_SPELL", 1 },
    },
  },
}

G[2768] = {
  tip = "The Hard Desert achievements take 10% off the price, so do those first if they are close. Use the standard spellbook.",
  steps = {
    { text = "Get a progress hat from the Entrance Guardian in the Mage Training Arena, north-east of Het's Oasis.", at = { 3363, 3304, 0 } },
    {
      text = "Earn points in all four rooms. Check the price in the reward shop first, so you do not over-earn one kind.",
      show = {
        { "Telekinetic", "MAGICTRAINING_TELE_POINTS" },
        { "Alchemist", "MAGICTRAINING_ALCHEM_POINTS" },
        { "Enchantment", "MAGICTRAINING_ENCH_POINTS" },
        { "Graveyard", "MAGICTRAINING_GRAVE_POINTS" },
      },
    },
    { text = "Buy Bones to Peaches from the arena's reward shop.", when = { "MAGICTRAINING_BONESPEACHES", 1 } },
  },
}

G[2810] = {
  tip = "Prayer, familiars, stuns and binds do not work here. Necromancy ignores the stat drain, and an overload cancels it. Leaving or dying restarts the waves.",
  steps = {
    { text = "Bring food and restore potions (or use Necromancy), and climb the western ladder to the top floor of Camelot castle." },
    {
      text = "Talk to the squire outside the training room and beat all eight knights in a row.",
      show = { { "Waves", "KR_KNIGHTWAVES_STATE" } },
      when = { "KR_KNIGHTWAVES_STATE", 8 },
    },
  },
}

G[3109] = {
  steps = {
    { text = "Kill abyssal lords in the Senntisten Asylum until one drops a gate key. Bring a rope." },
    { text = "Use the key on the asylum gate near the abyssal savages on the upper level." },
    { text = "Attach the rope to the broken railing past the gate.", when = { "ABYSSALS_ROPE_ATTACHED_PLAYER", 1 } },
  },
}

G[4038] = {
  tip = "The wiki also lists 80 Crafting, which the game does not show as a requirement.",
  steps = {
    { text = "Bring a new pickpocketing bag and a new crystal binding rod." },
    {
      text = "Give both to Lea outside the Invention Guild, the bag first, and finish the conversation.",
      at = { 3002, 3437, 0 },
      when = { "INVENT_RC_THIEF_PROGRESS", 5 },
    },
  },
}

for _, p in ipairs(require("src/data/places")) do
  local step = G[p[1]].steps[p[2]]
  step.at = step.at or { p[4], p[5], p[6] or 0 }
end

local Guides = {}

---@param id integer
function Guides.get(id) return G[id] end
function Guides.all() return G end

local function holds(c, read)
  local v = read(c[1])
  if v and c.bit then v = (v >> c.bit) & 1 end
  return v ~= nil and v >= c[2] and (not c.most or v <= c.most)
end

local function questsDone(quests)
  for _, q in ipairs(quests) do if not State.questDone(q) then return false end end
  return true
end

local function workDone(checks, read)
  for _, c in ipairs(checks) do
    if holds(c, read) == (checks.any == true) then return checks.any == true end
  end
  return not checks.any
end

---Which steps are done, and the first that is not.
---@param id integer
---@param ticked table<integer, boolean> the ones ticked by hand
---@param read fun(name: string|integer): integer?
---@return boolean[] done
---@return integer? current
function Guides.evaluate(id, ticked, read)
  local steps, done, last = G[id].steps, {}, 0
  for i, s in ipairs(steps) do
    if s.when then
      done[i] = false
      for _, name in ipairs(s.when.any or { s.when[1] }) do
        if holds({ name, s.when[2], bit = s.when.bit }, read) then done[i] = true end
      end
      if done[i] then last = i end
      if s.tick and ticked[i] then done[i] = true end
    elseif s.all then
      done[i] = workDone(s.all, read)
      if done[i] then last = i end
    elseif s.done and workDone(s.done, read) or s.quests and questsDone(s.quests) then
      done[i], last = true, i
    else
      done[i] = ticked[i] == true
    end
  end
  -- a later step says the earlier ones are done; one with its own check only up to the next claim still open
  local open = true
  for i = last - 1, 1, -1 do
    local s = steps[i]
    if s.when or s.all then open = open and done[i]
    elseif not s.done or open then done[i] = true end
  end
  for i = 1, #steps do
    if not done[i] then return done, i end
  end
  return done, nil
end

---Which parts of a step with several are not done yet, by name.
---@param id integer
---@param step integer
---@param read fun(name: string|integer): integer?
---@return string[]
function Guides.left(id, step, read)
  local out = {}
  for _, c in ipairs(G[id].steps[step].all or {}) do
    if c.name and not holds(c, read) then out[#out + 1] = c.name end
  end
  return out
end

return Guides
