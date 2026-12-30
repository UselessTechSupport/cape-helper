-- What is finished but for a talk, a hand-in or a claim.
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

local Claims = { ids = IDS }

local set = {}
for _, id in ipairs(IDS) do set[id] = true end

---@param id integer
---@param status string from State.status
function Claims.ready(id, status)
  if not set[id] then return false end
  local last = #Guides.get(id).steps
  if status == State.READY then
    local _, current = Guides.evaluate(id, Ticks.get(id), State.varValue)
    return current == last
  end
  if status ~= State.LOCKED or last == 1 then return false end
  -- a listed level may have been boosted: believe the work once the game itself has seen it
  local _, current = Guides.evaluate(id, {}, State.varValue)
  return current == last
end

return Claims
