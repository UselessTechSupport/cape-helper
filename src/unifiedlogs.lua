-- Which achievement is open on Unified Logs' cape page (TheJoshJ's plugin, checked against 1.1.3).
-- It offers no API, so this only reads the running app it leaves in the shared _G. Nothing here
-- calls into it or writes to it, and any change in its insides just reads as "nothing open".
local RUNTIME_KEY = "__unifiedlogs_runtime"

local UnifiedLogs = {}

local function app()
  local a = rawget(_G, RUNTIME_KEY)
  return type(a) == "table" and a or nil
end

---Whether Unified Logs is running.
---@return boolean
function UnifiedLogs.running() return app() ~= nil end

local function read()
  local a = app()
  if not a or a.state.activeSection ~= "achievements" or a.window.root.hidden then return nil end
  return a.activeView.activeView.selectedKey
end

---The config id of the achievement open there, nil when none is.
---@return integer?
function UnifiedLogs.selected()
  local ok, key = pcall(read)
  if not ok or type(key) ~= "string" then return nil end
  return math.tointeger(tonumber(key:match("^achievement:(%d+)$")))
end

return UnifiedLogs
