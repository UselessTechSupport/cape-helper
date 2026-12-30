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
function component:SetScrollPos(_, y) self.scrolled = y end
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
for _, n in ipairs({ "MoveToFront", "MoveToBack", "SetScrollSize", "Setup", "SetOpCursor", "IterateStaticComponents", "SetOp", "ClearOps", "Add", "Select", "SetEntries", "Clear" }) do component[n] = function() end end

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
local here = { x = 3082, z = 3300, level = 0 }
Player = { IsAvailable = function() return true end, GetEntity = function() return { coordGrid = here } end, GetLevelUncapped = function() return 120 end }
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
local logged = {}
log = function(s) logged[#logged + 1] = s end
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
check(shows("About 120 tiles north"), "and which way it is")
local parts = live
here.z = 3500
tick(50)
check(shows("About 80 tiles south") and live == parts, "which follows the player without a redraw")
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
check(db.ticked.a1842[1] == ("Climb down the tree roots in the north-east"):sub(1, 40), "and the tick is saved by the text of the step")
click("Undo step")
check(shows("1. > Climb down the tree roots") and not shows("Undo step"), "and taken back")
click("Step done")
click("Reset steps")
check(shows("1. > Climb down the tree roots"), "and reset")

click("Report step")
check(shows("Unreport step") and logged[#logged]:find("1842 Bag of Herbs, step 1, standing at 3082, 3500, 0: ", 1, true), "a wrong step can be reported, with the place")
click("Options")
check(shows("Reported steps  1") and shows("- Bag of Herbs, step 1"), "the options list it")
local before = #logged
click("Print them all")
check(#logged == before + 2, "and print it")
click("Clear the list")
check(shows("Reported steps  0"), "and clear it")
click("Area tasks in Up next")
check(shows("Area tasks in Up next: on") and db.options.areaTasks == true, "an option changes with a click and is saved")
click("Area tasks in Up next")
click("Close options")
check(shows("1. > Climb down the tree roots"), "closing the options brings the guide back")
click("Pin")
check(shows("Bag of Herbs  [pin]") and shows("Unpin"), "an achievement can be pinned")
click("Unpin")
check(not shows("[pin]"), "and unpinned")
click("Type: All types")
check(shows("Type: Quests & lore") and db.options.type == "lore", "the type can be changed")
for _ = 1, 5 do click("Type: ") end
check(shows("Type: All types"), "and comes round again")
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
tick(900) -- a login has to settle before news is told
vars.ELFCITY_ME3_LAMP_SMITHING = 101
tick(400)
check(shows("Uncorrupted Ore  [claim]  [guide]"), "finished work turns up under Claimable")
check(shows("Claimable ("), "and the button counts it")
local function box(text) local c = find(top, text)[1] while c and not (c.parent and c.kind == "Layer" and c.hooks.ONCLICK) do c = c.parent end return c end
check(box("Up next").x > box("Trim").x + box("Trim").width and box("Done").x + box("Done").width <= 720 - 24, "without running into the others")
check(shows("NOW CLAIMABLE"), "and a message tells")
for _ = 1, 260 do for name, f in pairs(events) do if name:find("achievement_popup") then f() end end end
check(not shows("NOW CLAIMABLE"), "which goes by itself")
Window.setFilter("done")
Window.pick(446)
check(shows("...and 1361 more"), "a very long checklist is capped")
local before = live
for _ = 1, 20 do Window.pick(446) Window.pick(394) end
Window.pick(446)
check(live == before, "redrawing leaks no components")

progress.CHEEVO_STAY_SECURE = 0
Window.setCompact(false)
Window.pick(394)
check(shows("Take the way down beside it"), "picking an achievement shows its guide")
click("Compact")
check(not shows("Trim") and not shows("Search") and shows("Full list"), "compact hides the list")
click("Full list")
check(shows("Trim"), "and it comes back")

local function closed() for _, c in ipairs(find(top, "Cape Helper")) do if c.kind == "Text" then return false end end return true end

-- the list is only built anew when a row changed
Window.setFilter("todo")
local first = find(top, "Stay Secure")[1]
Window.refresh()
cape.require("src/scanner").version = -1
Window.refresh()
check(find(top, "Stay Secure")[1] == first, "news that changes no row leaves the list alone")

-- requirements, and the step a guide opens at
Window.setCape(1784)
Window.pick(1784)
local link
for _, c in ipairs(find(top, "- ")) do if c.hooks.ONCLICK and c.content:sub(1, 2) == "- " then link = link or c end end
local words = link.content
link.hooks.ONCLICK(link)
check(db.picked.picked ~= 1784 and shows("Back"), "a requirement opens with a click")
click("Back")
check(db.picked.picked == 1784 and shows(words) and not shows("Back"), "and Back returns")
local guides, longest = cape.require("src/guides"), nil
for i, g in pairs(guides.all()) do
  local byHand = #g.steps >= 6 and State.status(i) == "ready"
  for n = 1, #g.steps - 1 do byHand = byHand and not g.steps[n].when and not g.steps[n].done end
  if byHand and (not longest or i < longest) then longest = i end
end
local at, ticks = #guides.get(longest).steps, {}
for i = 1, at - 1 do ticks[i] = i end
db.ticked["a" .. longest] = ticks
Window.pick(longest)
local mark = find(top, at .. ". > ")[1]
local view = mark
while view and not view.scrolled do view = view.parent end
check(view.scrolled > 0 and mark.y >= view.scrolled and mark.y < view.scrolled + 200, "a long guide opens at the step to do now")
Window.setCompact(true)
for _, n in ipairs({ "Options", "Pin", "Report step", "Undo step" }) do
  local b = box(n)
  check(b.x + b.width <= 400 - 12 and b.y + b.height <= 470 - 40, n .. " fits the compact window")
end
Window.setCompact(false)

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
click("Options")
click("Follow the cape")
select(11, 8)
check(db.picked.cape == 1, "following can be turned off")
check(db.picked.follow == false, "and that is saved")
click("Follow the cape")
tick(10)
check(db.picked.cape == 1, "and turning it on again does not jump")
select(11, 16)
check(db.picked.cape == 1785, "but the next cape selected is followed")

cape.PluginShutdown()
check(events["Logic:capehelper"] == nil and next(arrows) == nil, "shutdown drops its events and arrow")
print(("%d components before, %d after (the hub page is the client's)"):format(baseline, live))
