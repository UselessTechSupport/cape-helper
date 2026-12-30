-- Guide steps ticked by hand, kept between sessions.
local KEY = "ticked"

local Ticks = {}

local function all()
  local t = PersistentDB:GetStructuredData(KEY)
  return type(t) == "table" and t or {}
end

---@param achievement integer
---@return table<integer, boolean>
function Ticks.get(achievement)
  local out = {}
  for _, i in ipairs(all()["a" .. achievement] or {}) do out[i] = true end
  return out
end

---@param achievement integer
---@param step integer
---@param on boolean
function Ticks.set(achievement, step, on)
  local t, set, steps = all(), Ticks.get(achievement), {}
  set[step] = on or nil
  for i in pairs(set) do steps[#steps + 1] = i end
  table.sort(steps)
  t["a" .. achievement] = steps
  PersistentDB:SetStructuredData(KEY, t)
end

return Ticks
