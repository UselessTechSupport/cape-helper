-- Which cape is selected in the game's Adventure Guide, on the Journey tab's last tier.
-- Only reads: the guide keeps both in one client var with no name, the tier in its low byte and the
-- selected step in the next (the scripts' varbits 14888 and 14890). Checked in game.
-- The var outlives the guide and the guide's parts cannot be looked up, so only a change means a click.
local STATE = 8555
local GIELINOR_COMPLETE = 11 -- tiers count from 0
local CAPES = { [0] = 1, [6] = 1783, [8] = 1784, [16] = 1785 } -- step -> its achievement

local Journey = {}

local function read()
  local state = var.VarClient.FromID(STATE).value
  return state & 0xFF == GIELINOR_COMPLETE and CAPES[state >> 8 & 0xFF] or nil
end

---The achievement id of the cape last selected there, nil when it is something else.
---@return integer?
function Journey.selected()
  local ok, cape = pcall(read)
  return ok and cape or nil
end

return Journey
