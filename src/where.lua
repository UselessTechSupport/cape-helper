-- Where the player stands, and which way a step's tile is from there.
local Where = {}

local FAR = 1500 -- further than this is another map, or an instance's own coordinates
local SURFACE = 6400 -- caves are drawn north of the surface, so the way there says nothing

---@return integer? x
---@return integer? z
---@return integer? level
function Where.player()
  local p = Player.IsAvailable() and Player.GetEntity() or nil
  local c = p and p.coordGrid
  if not c then return nil end
  return c.x, c.z, c.level
end

---@param dx integer east
---@param dz integer north
function Where.compass(dx, dz)
  local ax, az = math.abs(dx), math.abs(dz)
  local ns, ew = dz > 0 and "north" or "south", dx > 0 and "east" or "west"
  if ax > 2 * az then return ew end
  if az > 2 * ax then return ns end
  return ns .. "-" .. ew
end

---@param at integer[] { x, z, level }
---@return string? nil when the player's place cannot be read
function Where.text(at)
  local x, z, level = Where.player()
  if not x then return nil end
  local dx, dz = at[1] - x, at[2] - z
  local far = math.max(math.abs(dx), math.abs(dz))
  if far > FAR or (z >= SURFACE) ~= (at[2] >= SURFACE) then return "Not on this part of the map." end
  local floor = level ~= at[3] and ", on another floor" or ""
  if far <= 3 then return "You are there" .. floor .. "." end
  if far >= 30 then far = (far + 5) // 10 * 10 end
  return ("About %d tiles %s%s."):format(far, Where.compass(dx, dz), floor)
end

return Where
