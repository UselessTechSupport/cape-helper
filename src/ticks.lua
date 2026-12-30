-- Guide steps ticked by hand, kept between sessions. A step is remembered by how its text starts, so a guide that gets
-- a step more or less in a new version keeps its ticks. Ticks from before 0.13.0 are step numbers, and still count.
local Guides = require("src/guides")

local KEY, LENGTH = "ticked", 40

local Ticks = {}

local cache -- the scanner asks for every guide, so the store is read once

local function all()
  if not cache then
    local t = PersistentDB:GetStructuredData(KEY)
    cache = type(t) == "table" and t or {}
  end
  return cache
end

---Reads everything anew, for when another account may be next.
function Ticks.forget() cache = nil end

---What each step that can be ticked by hand is remembered by.
---@param achievement integer
---@return table<integer, string>
function Ticks.names(achievement)
  local out, seen = {}, {}
  for i, s in ipairs(Guides.get(achievement).steps) do
    local name = s.text:sub(1, LENGTH)
    seen[name] = (seen[name] or 0) + 1
    if seen[name] > 1 then name = name .. "#" .. seen[name] end
    if s.tick or not (s.when or s.all) then out[i] = name end
  end
  return out
end

---@param achievement integer
---@return table<integer, boolean>
function Ticks.get(achievement)
  local out, saved = {}, all()["a" .. achievement]
  if type(saved) ~= "table" or #saved == 0 or not Guides.get(achievement) then return out end
  local on = {}
  for _, v in ipairs(saved) do on[v] = true end
  for i, name in pairs(Ticks.names(achievement)) do
    if on[name] or on[i] then out[i] = true end
  end
  return out
end

---@param achievement integer
---@param step integer
---@param on boolean
function Ticks.set(achievement, step, on)
  local t, set, names, steps = all(), Ticks.get(achievement), Ticks.names(achievement), {}
  set[step] = on or nil
  for i in pairs(set) do steps[#steps + 1] = names[i] end
  table.sort(steps)
  t["a" .. achievement] = steps
  PersistentDB:SetStructuredData(KEY, t)
end

return Ticks
