-- Keeps every status current, a few reads a tick so no frame pays for all of them.
local Data = require("src/data/achievements")
local Claims = require("src/claims")
local State = require("src/state")

local PER_TICK = 40
local IDLE_TICKS = 250 -- Event.Logic runs 50 times a second

local SETTLE = 3 -- passes after a login before news is believed: the game fills its counters in late

---@class Scanner
local Scanner = { status = {}, fraction = {}, claim = {}, ready = false, version = 0 }

local passes, told, fresh = 0, {}, {}

local ids = {}
for id in pairs(Data.achievements) do ids[#ids + 1] = id end
table.sort(ids)

local at, wait, changed = 1, 0, false

function Scanner.reset()
  Scanner.status, Scanner.fraction, Scanner.claim, Scanner.ready = {}, {}, {}, false
  Scanner.version = Scanner.version + 1
  at, wait, changed = 1, 0, false
  passes, told, fresh = 0, {}, {}
end

---@param id integer
---@return boolean changed
local function check(id)
  local s, f = State.status(id)
  local c = Claims.ready(id, s)
  if s == Scanner.status[id] and f == Scanner.fraction[id] and c == Scanner.claim[id] then return false end
  Scanner.status[id], Scanner.fraction[id], Scanner.claim[id] = s, f, c
  return true
end

---Reads one now, for when a step was just ticked by hand.
---@param id integer
function Scanner.check(id)
  if check(id) then Scanner.version = Scanner.version + 1 end
  if Scanner.claim[id] then told[id] = true end
end

---@return boolean finished a pass ended that changed something
function Scanner.tick()
  if wait > 0 then
    wait = wait - 1
    return false
  end
  for _ = 1, PER_TICK do
    local id = ids[at]
    if not id then break end
    if check(id) then changed = true end
    if Scanner.claim[id] and not told[id] then
      told[id] = true
      if passes >= SETTLE then fresh[#fresh + 1] = id end
    end
    at = at + 1
  end
  if at <= #ids then return false end
  local news = changed or not Scanner.ready
  passes = passes + 1
  at, wait, changed, Scanner.ready = 1, IDLE_TICKS, false, true
  if news then Scanner.version = Scanner.version + 1 end
  return news
end

---What became claimable since this was last asked, each once a session. Empty until the login has settled.
---@return integer[]
function Scanner.takeFresh()
  if #fresh == 0 then return fresh end
  local out = fresh
  fresh = {}
  return out
end

---Done and total over a cape's direct requirements.
---@param cape integer
function Scanner.tally(cape)
  local done, total = 0, 0
  for _, id in ipairs(Data.achievements[cape].children) do
    local s = Scanner.status[id]
    if s ~= State.RETIRED then
      total = total + 1
      if s == State.DONE then done = done + 1 end
    end
  end
  return done, total
end

return Scanner
