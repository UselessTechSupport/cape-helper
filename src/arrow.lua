-- One arrow over the current step's tile.
local NAME = "capehelper:step"
local HEIGHT = 900

local Arrow = {}
local shown

---@param at integer[]? { x, z, level }
function Arrow.set(at)
  local key = at and table.concat(at, ",") or nil
  if key == shown then return end
  if shown then HintList.RemoveArrow(NAME) end
  shown = nil
  if not at then return end
  local fine = CoordGrid.new(at[3] << 28 | at[1] << 14 | at[2]):ToCoordFine(true)
  HintList.AddArrow({ name = NAME, coordFine = CoordFine.new(fine.level, fine.x, HEIGHT, fine.z), arrowID = 0 })
  shown = key
end

return Arrow
