-- What is finished but for a talk, a hand-in or a claim.
local Data = require("src/data/achievements")
local Guides = require("src/guides")
local State = require("src/state")
local Ticks = require("src/ticks")

-- Guides whose last step is only that. One-step ones need nothing but what the game lists as needed first.
local IDS = {
  -- after a quest or a level
  2031, 2112, 2116, 2122, 2140, 2141, 2145, 2146, 2148, 2150, 2156, 2160, 2178, 2191, 2193, 2205, 2214, 2216, 2219,
  2220, 2965, 3228, 3237, 3242, 3331, 4950,
  -- after the work in the steps before
  246, 256, 271, 306, 307, 308, 309, 316, 1853, 1930, 1937, 1990, 2019, 2021, 2023, 2028, 2037, 2040, 2050, 2056, 2070,
  2082, 2084, 2101, 2103, 2121, 2125, 2128, 2135, 2142, 2153, 2168, 2198, 2200, 2224, 2329, 3004, 3115, 3117, 3224,
  3225, 3226, 3332, 3429, 4038, 4920, 4926, 4949, 5090, 5096,
  -- archaeology mysteries
  2405, 2407, 2409, 2411, 3022, 3023, 3448, 3449, 3450, 5003, 5004, 5005, 5006,
  -- Kili's Knowledge
  3347, 3348, 3349, 3350, 3351, 3352, 3353, 3354, 3355, 3356,
}

-- Several rewards to pick up, in any order: from this step on, there is nothing else to do.
local FROM = {
  [258] = 4, [2126] = 1, [2131] = 1, [2134] = 1, [2136] = 2, [2157] = 1, [2161] = 1, [2169] = 1, [2171] = 1, [2209] = 1, [2218] = 1,
  [3236] = 1,
}

local first = {} -- the step the claims start at
for _, id in ipairs(IDS) do first[id] = #Guides.get(id).steps end
for id, step in pairs(FROM) do first[id] = step end

-- Rewards that come one by one along the way: claimable whenever one of them is waiting.

local UPGRADE = "DUEL_ARENA_REMOVAL_REWARD_SHOP_%s_UNLOCKED"
-- scarabs caught in all that each of Dundee's upgrades asks for
local SCARABS = {
  SUCCESS_CHANCE = 250, DOUBLE_LOOT = 500, FLOWER_SAVING = 1000, XP_INCREASE = 1500, LOOT_PICKUP = 2500, STACK_INCREASE = 3000,
  COSMETIC = 5000,
}

local function upgradeWaiting(cosmetic)
  local caught = State.varValue("DUEL_ARENA_REMOVAL_SCARABS_CAUGHT") or 0
  for name, need in pairs(SCARABS) do
    if caught >= need and (cosmetic or name ~= "COSMETIC") and State.varValue(UPGRADE:format(name)) == 0 then return true end
  end
  return false
end

local COMBAT = { Attack = true, Strength = true, Defence = true, Constitution = true, Ranged = true, Magic = true }

---Whether a lamp for this skill, or for one of several, can be used at this level.
local function lampUsable(level, kind)
  for i, skill in ipairs(Data.skills) do
    local fits = skill == kind or kind == "prismatic" or kind == "any skill" or (kind:lower() == "combat" and COMBAT[skill])
    if fits and Player.GetLevelUncapped(i - 1) >= level then return true end
  end
  return false
end

local lamps -- each quest lamp: var, need, quest, level, kind

---The achievement names each lamp "Quest (level skill)".
local function readLamps()
  local byName, out = {}, {}
  for quest, name in pairs(Data.quests) do byName[name:lower():gsub("[^%w]", "")] = quest end
  for _, t in ipairs(Data.achievements[3431].tests) do
    local name = t.text:gsub(" %(.*$", "")
    local level, kind = t.text:match("(%d+),? (%a[%a ]*)%)$")
    out[#out + 1] = {
      var = t.vars[1], need = t.need or 1, quest = byName[name:lower():gsub("[^%w]", "")], level = tonumber(level) or 1, kind = kind or "any skill",
    }
  end
  return out
end

local function lampWaiting()
  if not Player.IsAvailable() then return false end
  lamps = lamps or readLamps()
  for _, l in ipairs(lamps) do
    local used = State.varValue(l.var)
    if used and used < l.need and l.quest and State.questDone(l.quest) and lampUsable(l.level, l.kind) then return true end
  end
  return false
end

local WAITING = {
  [3099] = function() return upgradeWaiting(true) end,
  [3270] = function() return upgradeWaiting(false) end,
  [3431] = lampWaiting,
}

local Claims = { first = first, waiting = WAITING, readLamps = readLamps }

---@param id integer
---@param status string from State.status
function Claims.ready(id, status)
  if WAITING[id] then return status == State.READY and WAITING[id]() end
  local from = first[id]
  if not from then return false end
  if status == State.READY then
    local _, current = Guides.evaluate(id, Ticks.get(id), State.varValue)
    return current ~= nil and current >= from
  end
  if status ~= State.LOCKED or from == 1 then return false end
  -- a listed level may have been boosted: believe the work once the game itself has seen it
  local _, current = Guides.evaluate(id, {}, State.varValue)
  return current ~= nil and current >= from
end

return Claims
