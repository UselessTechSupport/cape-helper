-- Keeps every status current, a few reads a tick so no frame pays for all of them.
local Data = require("src/data/achievements")
local State = require("src/state")

local PER_TICK = 40
local IDLE_TICKS = 250 -- Event.Logic runs 50 times a second

---@class Scanner
local Scanner = { status = {}, fraction = {}, ready = false, version = 0 }

local ids = {}
for id in pairs(Data.achievements) do ids[#ids + 1] = id end
table.sort(ids)

local at, wait, changed = 1, 0, false

function Scanner.reset()
  Scanner.status, Scanner.fraction, Scanner.ready = {}, {}, false
  Scanner.version = Scanner.version + 1
  at, wait, changed = 1, 0, false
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
    local s, f = State.status(id)
    if s ~= Scanner.status[id] or f ~= Scanner.fraction[id] then
      Scanner.status[id], Scanner.fraction[id] = s, f
      changed = true
    end
    at = at + 1
  end
  if at <= #ids then return false end
  local news = changed or not Scanner.ready
  at, wait, changed, Scanner.ready = 1, IDLE_TICKS, false, true
  if news then Scanner.version = Scanner.version + 1 end
  return news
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
