-- The player's choices, pins and reported steps, kept between sessions on this computer.
local OPTIONS, PINS, REPORTS = "options", "pins", "reports"

local Saved = {}

local DEFAULTS = { areaTasks = false, messages = true, type = "all" }

local cache = {} -- lists ask for every row, so the store is read once

local function read(key)
  if not cache[key] then
    local t = PersistentDB:GetStructuredData(key)
    cache[key] = type(t) == "table" and t or {}
  end
  return cache[key]
end

local function write(key, t)
  cache[key] = t
  PersistentDB:SetStructuredData(key, t)
end

---Reads everything anew, for when another account may be next.
function Saved.forget() cache = {} end

---@param name string
function Saved.option(name)
  local v = read(OPTIONS)[name]
  if type(v) ~= type(DEFAULTS[name]) then return DEFAULTS[name] end
  return v
end

function Saved.setOption(name, value)
  local t = read(OPTIONS)
  t[name] = value
  write(OPTIONS, t)
end

---@return integer[] in the order they were pinned
function Saved.pins() return read(PINS) end

---@param id integer
function Saved.pinned(id)
  for _, p in ipairs(read(PINS)) do if p == id then return true end end
  return false
end

---@param id integer
function Saved.togglePin(id)
  local out, had = {}, false
  for _, p in ipairs(read(PINS)) do if p == id then had = true else out[#out + 1] = p end end
  if not had then out[#out + 1] = id end
  write(PINS, out)
end

---@return table[] { id, step, at, text } at is where the player stood, as "x, z, level"; text is what the step said
function Saved.reports() return read(REPORTS) end

---@param id integer
---@param step integer
function Saved.reported(id, step)
  for _, r in ipairs(read(REPORTS)) do if r.id == id and r.step == step then return true end end
  return false
end

---Adds the step, or takes it off when it was reported before.
---@param at string?
---@param text string? kept, since a later version may say something else
---@return boolean on
function Saved.toggleReport(id, step, at, text)
  local out, had = {}, false
  for _, r in ipairs(read(REPORTS)) do
    if r.id == id and r.step == step then had = true else out[#out + 1] = r end
  end
  if not had then out[#out + 1] = { id = id, step = step, at = at or "", text = text } end
  write(REPORTS, out)
  return not had
end

function Saved.clearReports() write(REPORTS, {}) end

return Saved
