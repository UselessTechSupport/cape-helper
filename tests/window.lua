-- Drives the window with the real prettyui on a stand-in client: lua tests/window.lua
-- It proves the calls between this plugin and prettyui work, not how the result looks.
local HOOK = setmetatable({}, { __index = function(_, k) return k end })
local live, nextID = 0, 0
local progress, vars, arrows, db, events = {}, {}, {}, {}, {}

local component = {}
component.__index = component
local taken = {}
local function slot(cat, dyn) return cat * 10000 + dyn end
-- the client's rule: a part with no ids given takes its parent's category and the next free id, 235 to a category
local function new(kind, parent, cat, dyn)
  if parent and not cat then
    cat = math.max(parent.categoryID, 0)
    dyn = parent.categoryID < 0 and 0 or parent.dynamicID + 1
    while taken[slot(cat, dyn)] do dyn = dyn + 1 end
    if dyn > (cat == 0 and 4095 or 234) then error("category " .. cat .. " is full", 2) end
  end
  if parent and taken[slot(cat, dyn)] then error("id already used", 2) end
  nextID, live = nextID + 1, live + 1
  local c = setmetatable({ kind = kind, parent = parent, parentStatic = parent and (parent.parentStatic or parent), interfaceID = 1, staticID = 1, dynamicID = dyn or -1, categoryID = cat or -1, x = 0, y = 0, width = 0, height = 0, hidden = false, hooks = {}, kids = {} }, component)
  for _, k in ipairs({ "cursorConfig", "opConfig", "text", "containerSprite" }) do c[k] = setmetatable({}, { __index = function() return function() end end }) end
  if parent then
    parent.kids[#parent.kids + 1] = c
    taken[slot(cat, dyn)] = c
  end
  return c
end
function component:SetPos(x, y) self.x, self.y = x, y end
function component:SetSize(w, h, wa, ha)
  local p = self.parent
  self.width = (wa or 0) > 0 and p and p.width * wa + w or w
  self.height = (ha or 0) > 0 and p and p.height * ha + h or h
end
function component:SetHeight(h) self.height = h end
function component:SetWidth(w) self.width = w end
function component:Subscribe(hook, a, b) self.hooks[hook] = b or a end
function component:Unsubscribe(hook) self.hooks[hook] = nil end
function component:Destroy()
  if self.dead then error("destroyed twice", 2) end
  self.dead, live = true, live - 1
  if self.categoryID >= 0 then taken[slot(self.categoryID, self.dynamicID)] = nil end
  local siblings = self.parent and self.parent.kids or {}
  for i, k in ipairs(siblings) do if k == self then table.remove(siblings, i) break end end
  while self.kids[1] do self.kids[1]:Destroy() end
end
for _, n in ipairs({ "MoveToFront", "MoveToBack", "SetScrollSize", "SetScrollPos", "Setup", "SetOpCursor", "IterateStaticComponents", "SetOp", "ClearOps", "Add", "Select", "SetEntries", "Clear" }) do component[n] = function() end end

function component:IterateDynamicComponents(fn) for _, k in ipairs({ table.unpack(self.kids) }) do if fn(k, true) then return end end end

local top = new("Layer")
top.width, top.height = 1600, 900

local unknown = {}
local function loose(name, base)
  return setmetatable(base or {}, { __index = function(t, k)
    if type(k) ~= "string" then return nil end
    local v = loose(name .. "." .. k)
    unknown[name .. "." .. k] = true
    rawset(t, k, v)
    return v
  end, __call = function() return nil end })
end

local journey = { 11, 16 } -- the Adventure Guide's tier and step, left over from before
ui = loose("ui", { Hook = HOOK, Interfaces = { GetComponent = function(_, _, static, cat, dyn)
  if static == nil or cat == nil then return top end
  return taken[slot(cat, dyn)]
end, GetInterface = function() return {} end } })
for _, k in ipairs({ "Layer", "Text", "Sprite", "Rectangle", "Line", "InputField", "ComboField", "Button", "Canvas", "Model" }) do
  ui[k] = { new = function(parent, cat, dyn) return new(k, parent, cat, dyn) end }
end
ui.Margin = { new = function() return {} end }
local font = { baseline = 18, GetStringWidth = function(_, s) return #s * 9 end, GetStringLineCount = function(_, s, w) return math.max(1, math.ceil(#s * 7 / w)) end }
local ids = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return 1 end }) end })
id = ids
config = loose("config", {
  Font = setmetatable({ FromID = function() return font end }, { __index = function() return font end }),
  Cursor = setmetatable({}, { __index = function() return { id = 1 } end }),
  Achievement = setmetatable({ FromID = function() return { progress = 0 } end }, { __index = function(_, k) return { progress = progress[k] or 0 } end }),
  Quest = setmetatable({ FromID = function() return { hasFinishedQuest = false } end }, { __index = function() return { hasFinishedQuest = false } end }),
})
var = { VarPlayer = setmetatable({}, { __index = function(_, k) if k == "FromID" then return function(i) return { value = vars[i] or 0 } end end return { value = vars[k] or 0 } end }), VarClient = setmetatable({ FromID = function(i) return { value = i == 8555 and journey[1] | journey[2] << 8 or 0 } end }, { __index = function() return { value = 0 } end }) }
Player = { IsAvailable = function() return true end, GetLevelUncapped = function() return 120 end }
Event = setmetatable({}, { __index = function(t, k)
  local e = { Subscribe = function(n, f) events[k .. ":" .. tostring(n)] = f or n end, Unsubscribe = function(n) events[k .. ":" .. tostring(n)] = nil end }
  rawset(t, k, e)
  return e
end })
PersistentDB = { GetStructuredData = function(_, k) return db[k] end, SetStructuredData = function(_, k, v) db[k] = v return true end }
HintList = { AddArrow = function(a) arrows[a.name] = a return true end, RemoveArrow = function(n) arrows[n] = nil end }
CoordFine = { new = function(level, x, y, z) return { level = level, x = x, y = y, z = z } end }
CoordGrid = { new = function(p) return { ToCoordFine = function() return { level = p >> 28, x = (p >> 14 & 0x3FFF) * 512 + 256, z = (p & 0x3FFF) * 512 + 256 } end } end }
Plugin = { resources = {} }
log = function() end
formatStr = function(f, ...) local a, i = { ... }, 0 return (f:gsub("{}", function() i = i + 1 return tostring(a[i]) end)) end

-- each plugin requires from its own folder
local function plugin(dir)
  local loaded, env = {}, setmetatable({}, { __index = _G })
  -- as measured in game: a fresh env each, over one shared _G
  function env.require(name)
    if loaded[name] == nil then loaded[name] = assert(loadfile(dir .. name .. ".lua", "t", env))() or true end
    return loaded[name]
  end
  return assert(loadfile(dir .. "main.lua", "t", env))(), env
end

local PRETTY = os.getenv("PRETTYUI") or "../prettyui/"
prettyui = plugin(PRETTY)
local baseline = live
local _, cape = plugin("./")
local Window, State = cape.require("src/window"), cape.require("src/state")

local function tick(n) for _ = 1, n do events["Logic:capehelper"]() end end
local function find(c, text, out)
  out = out or {}
  if not c.dead and not c.hidden then
    if type(c.content) == "string" and c.content:find(text, 1, true) then out[#out + 1] = c end
    for _, k in ipairs(c.kids) do find(k, text, out) end
  end
  return out
end
local function shows(text) return #find(top, text) > 0 end
local function click(text)
  local c = find(top, text)[1] or error("nothing shows " .. text, 2)
  while c and not c.hooks.ONCLICK do c = c.parent end
  if not c then error("cannot click " .. text, 2) end
  c.hooks.ONCLICK(c)
end
local function check(ok, what) if not ok then error(what, 2) end print("ok    " .. what) end

events["ContentLayerReady:capehelper"]({ component = new("Layer", top) })
Window.show()
check(shows("Reading your achievements"), "opens before the first scan")
tick(60)
check(shows("Completionist Cape: 0 of 102 done"), "the cape's tally is shown")
check(shows("[guide]"), "guided achievements are marked")

local field
local function walk(c) if c.kind == "InputField" and not c.dead then field = c end for _, k in ipairs(c.kids) do walk(k) end end
walk(top)
field.content = "stay sec"
field.hooks.ONCONTENTCHANGED(field, 0, "stay sec")
check(shows("1 shown"), "search narrows the list")
click("Stay Secure")
check(shows("1. > Climb down the hole"), "the guide shows its current step")
click("Show arrow")
check(arrows["capehelper:step"] and arrows["capehelper:step"].coordFine.x == 3082 * 512 + 256, "the arrow stands on the step's tile")
vars.SOS_WAR_REWARD = 1
tick(50)
check(shows("1. Done: Climb down") and shows("2. > Take the way down"), "the step ticks itself from the game's var")
check(next(arrows) == nil, "the arrow goes when the next step has no tile")
progress.CHEEVO_STAY_SECURE = -2
tick(400)
check(shows("1 of 102 done"), "a finished achievement moves the tally")
check(shows("Complete."), "the detail says it is complete")

field.content = ""
field.hooks.ONCONTENTCHANGED(field, 0, "")
click("Trim")
check(shows("Trimmed Completionist Cape: 0 of 89 done"), "another cape can be picked")
click("To do")
click("Reaper Crew")
click("Show parts")
check(shows(">  Reaper Crew"), "a container opens into its parts")
click("Back")
check(not shows(">  Reaper Crew"), "and back out")

Window.pick(1842)
click("Step done")
check(shows("1. Done: Climb down the tree roots"), "a step can be ticked by hand")
check(db.ticked.a1842[1] == 1, "and the tick is saved")
click("Reset steps")
check(shows("1. > Climb down the tree roots"), "and reset")
for _, c in ipairs({ 1, 1783, 1784, 1785 }) do
  for _, f in ipairs({ "next", "claim", "todo", "locked", "done" }) do Window.setCape(c) Window.setFilter(f) end
end
local claim = find(top, "Claimable")[1]
local doneButton = find(top, "Done")[1]
while doneButton.parent.parent ~= claim.parent.parent do doneButton = doneButton.parent end
check(doneButton.parent.x + doneButton.parent.width <= 720 - 24, "the filter buttons fit the window")
check(find(top, "Up next")[1].parent.x > find(top, "Trim")[1].parent.x + find(top, "Trim")[1].parent.width, "and keep clear of the cape buttons")
Window.setCape(1784)
click("Claimable")
vars.ELFCITY_ME3_LAMP_SMITHING = 101
tick(400)
check(shows("Uncorrupted Ore  [claim]  [guide]"), "finished work turns up under Claimable")
Window.setFilter("done")
Window.pick(446)
check(shows("...and 1361 more"), "a very long checklist is capped")
local before = live
for _ = 1, 20 do Window.pick(446) Window.pick(394) end
Window.pick(446)
check(live == before, "redrawing leaks no components")

-- Unified Logs: the real cape page when UNIFIEDLOGS names an unpacked copy, else a stand-in of its shape
local logs = { state = { activeSection = "achievements" }, window = { root = {} }, activeView = { activeView = {} } }
_G.__unifiedlogs_runtime = logs
local openInLogs
local UL = os.getenv("UNIFIEDLOGS")
if UL then
  local loaded, env = {}, setmetatable({}, { __index = _G })
  function env.require(name)
    if loaded[name] == nil then loaded[name] = assert(loadfile(UL .. "/" .. name .. ".lua", "t", env))() or true end
    return loaded[name]
  end
  local function achievement(i, needs) return { id = i, configName = "A" .. i, name = "Logs " .. i, progress = 0, requirements = { achievements = needs or {} } } end
  local all = { [394] = achievement(394), [446] = achievement(446), [3343] = achievement(3343), [1842] = achievement(1842), [99999] = achievement(99999) }
  all[1784] = achievement(1784, { all[394], all[446], all[3343], all[1842], all[99999] })
  config.Achievement = { FromID = function(i) return all[i] end, CHEEVO_COMP_CAPE_META = all[1784] }
  local parent = new("Layer", top)
  parent:SetSize(900, 600)
  local page = env.require("features/achievements/cape_requirements_view").new(parent, {
    width = 900, height = 600, cape = { achievementID = 1784, achievementConfig = "CHEEVO_COMP_CAPE_META", name = "Completionist Cape" },
    snapshot = env.require("features/achievements/cape_requirements").NewSnapshot(), orderView = "linear", filterMode = "all", search = "",
  })
  logs.activeView.activeView = page
  openInLogs = function(i)
    if not i then return page:CloseGuide() end
    local name = find(parent, "Logs " .. i)[1] or error("the logs do not list " .. i)
    for _, c in ipairs(name.parent.kids) do if c.hooks.ONCLICK then return c.hooks.ONCLICK(c) end end
  end
  print("      (using the real Unified Logs page)")
else
  openInLogs = function(i) logs.activeView.activeView.selectedKey = i and "achievement:" .. i or nil end
end

progress.CHEEVO_STAY_SECURE = 0
Window.setCompact(false)
Window.pick(446)
openInLogs(394)
tick(10)
check(shows("Take the way down beside it"), "opening an achievement in the logs shows its guide here")
Window.pick(446)
tick(60)
check(not shows("Take the way down beside it"), "picking something else here is not undone")
click("Compact")
check(not shows("Trim") and not shows("Search") and shows("Full list"), "compact hides the list")
click("Full list")
check(shows("Trim"), "and it comes back")

local function closed() for _, c in ipairs(find(top, "Cape Helper")) do if c.kind == "Text" then return false end end return true end
Window.toggle()
openInLogs(3343)
tick(10)
check(closed(), "a closed window stays closed for something with no written guide")
openInLogs(1842)
tick(10)
check(not closed() and shows("Climb down the tree roots") and shows("Full list"), "and opens compact for something with one")
openInLogs(99999)
tick(10)
check(shows("Climb down the tree roots"), "an achievement outside the capes is ignored")
click("Stop following")
openInLogs(394)
tick(10)
check(shows("Climb down the tree roots"), "following can be turned off")
check(db.picked.follow == false, "and that is saved")
click("Follow")
tick(10)
check(shows("Take the way down beside it"), "and on again")
for _, broken in ipairs({ {}, { state = 5 }, { state = { activeSection = "achievements" }, window = {} }, "gone" }) do
  _G.__unifiedlogs_runtime = broken
  tick(60)
end
_G.__unifiedlogs_runtime = nil
tick(60)
Window.pick(394)
check(shows("Take the way down beside it") and shows("Stop following"), "a missing or changed Unified Logs does no harm")

-- the Adventure Guide's Journey
local function select(tier, step)
  journey[1], journey[2] = tier, step
  tick(10)
end
Window.setCape(1784)
Window.setCompact(true)
Window.toggle()
tick(20)
check(closed(), "an old selection found at load opens nothing")
select(11, 255)
check(closed(), "nor does opening the guide")
select(11, 8)
check(not closed() and db.picked.cape == 1784 and shows("Compact"), "selecting a cape opens its list")
select(11, 16)
check(db.picked.cape == 1785, "selecting another cape switches to it")
Window.toggle()
tick(100)
check(closed(), "closing it keeps it closed")
select(11, 1)
check(closed(), "the max cape has no list here")
select(3, 6)
check(closed(), "the same step of another tier is ignored")
select(11, 6)
check(not closed() and db.picked.cape == 1783, "the master quest cape opens too")
select(11, 0)
check(db.picked.cape == 1, "and the quest cape")
click("Stop following")
select(11, 8)
check(db.picked.cape == 1, "following can be turned off for the guide as well")
click("Follow")
tick(10)
check(db.picked.cape == 1, "and turning it on again does not jump")

cape.PluginShutdown()
check(events["Logic:capehelper"] == nil and next(arrows) == nil, "shutdown drops its events and arrow")
print(("%d components before, %d after (the hub page is the client's)"):format(baseline, live))
