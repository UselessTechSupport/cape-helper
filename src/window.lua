local Arrow = require("src/arrow")
local Guides = require("src/guides")
local Journey = require("src/journey")
local Scanner = require("src/scanner")
local State = require("src/state")
local UnifiedLogs = require("src/unifiedlogs")
local View = require("src/view")

local W, H, LEFT = 720, 470, 320
local COMPACT_W = 400 -- the detail side alone, to sit beside another window
local BUTTON_ROW = 34
local POS_KEY, TICK_KEY, PICK_KEY = "window", "ticked", "picked"

---@class Window
local Window = {}

local win, list, detail, summary, count, search
local capeButtons, filterButtons, actionButtons = {}, {}, {}
local cape, filter, query = 1784, "next", ""
local path = {} -- achievements opened into, below the cape
local picked, tracking = nil, false
local compact, follow, followed, journeyCape = false, true, nil, nil -- journeyCape is nil until first read, then false for none
local shownDetail, shownVersion

local function layer() return ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) end

local function ticks()
  local all = PersistentDB:GetStructuredData(TICK_KEY)
  return type(all) == "table" and all or {}
end

local function ticksFor(achievement)
  local out = {}
  for _, i in ipairs(ticks()["a" .. achievement] or {}) do out[i] = true end
  return out
end

local function setTick(achievement, step, on)
  local all, set = ticks(), ticksFor(achievement)
  set[step] = on or nil
  local steps = {}
  for i in pairs(set) do steps[#steps + 1] = i end
  table.sort(steps)
  all["a" .. achievement] = steps
  PersistentDB:SetStructuredData(TICK_KEY, all)
end

local function save()
  if win and win.root then PersistentDB:SetStructuredData(POS_KEY, { x = win.root.x, y = win.root.y }) end
  PersistentDB:SetStructuredData(PICK_KEY, { cape = cape, filter = filter, picked = picked, tracking = tracking, compact = compact, follow = follow })
end

local function root() return path[#path] or cape end

local function drawSummary()
  local done, total = Scanner.tally(cape)
  local text = Scanner.ready and ("%s: %d of %d done"):format(State.get(cape).name, done, total) or "Reading your achievements..."
  if #path > 0 then text = text .. "  >  " .. State.get(root()).name end
  summary.content = text
end

local function drawList()
  local rows, total = View.rows(root(), filter, query)
  local entries = {}
  for i, r in ipairs(rows) do entries[i] = { label = r.label, id = r.id, colour = r.colour, selected = r.id == picked } end
  list:SetEntries(entries)
  if not Scanner.ready then
    count.content = ""
  elseif total == 0 then
    count.content = "Nothing here."
  elseif total > #rows then
    count.content = ("Showing %d of %d. Search to narrow it."):format(#rows, total)
  else
    count.content = ("%d shown"):format(total)
  end
end

local function currentStep()
  if not picked then return nil end
  local guide = Guides.get(picked)
  if not guide or State.isDone(picked) then return nil end
  local _, current = Guides.evaluate(picked, ticksFor(picked), State.varValue)
  return current, current and guide.steps[current]
end

local function drawArrow()
  local _, step = currentStep()
  Arrow.set(tracking and step and step.at or nil)
end

local drawDetail

local function drawActions()
  for _, b in ipairs(actionButtons) do b:Destroy() end
  actionButtons = {}
  local left, right = compact and 12 or LEFT + 24, (compact and COMPACT_W or W) - 24
  local x, y = left, H - 76 - BUTTON_ROW
  local function add(label, fn)
    local b = prettyui.SimpleButton.new(win.content, label, fn, { x = x, y = y })
    if x > left and x + b.root.width > right then
      x, y = left, y + BUTTON_ROW
      b.root:SetPos(x, y)
    end
    actionButtons[#actionButtons + 1] = b
    x = x + b.root.width + 6
  end
  add(compact and "Full list" or "Compact", function() Window.setCompact(not compact) end)
  add(follow and "Stop following" or "Follow", function()
    follow, followed = not follow, nil
    save()
    drawDetail(true)
  end)
  if #path > 0 and not compact then add("Back", function() Window.back() end) end
  if not picked then return end
  if not compact and State.get(picked).children and picked ~= root() then add("Show parts", function() Window.open(picked) end) end
  local guide = Guides.get(picked)
  if not guide then return end
  local current, step = currentStep()
  if step and step.at then add(tracking and "Hide arrow" or "Show arrow", function()
    tracking = not tracking
    save()
    drawDetail(true)
  end) end
  if step and (not step.when or step.tick) then add("Step done", function()
    setTick(picked, current, true)
    drawDetail(true)
  end) end
  if next(ticksFor(picked)) then add("Reset steps", function()
    for i in pairs(ticksFor(picked)) do setTick(picked, i, false) end
    drawDetail(true)
  end) end
end

---@param force boolean? redraw even when the words are the same
function drawDetail(force)
  drawArrow()
  if not win or win.root.hidden then return end
  local lines = picked and View.detail(picked, ticksFor(picked)) or { { text = "Pick something on the left." } }
  local key = {}
  for i, l in ipairs(lines) do key[i] = l.text end
  key = table.concat(key, "\n")
  if key == shownDetail and not force then return end
  local same = shownDetail ~= nil and detail and detail.capeHelperID == picked
  local scroll = same and detail.scrollY or 0
  shownDetail = key

  if detail then detail:Destroy() end
  detail = prettyui.SimpleView.new(win.content, {
    x = compact and 12 or LEFT + 24,
    y = compact and 8 or 74,
    width = compact and COMPACT_W - 36 or W - LEFT - 52,
    height = H - (compact and 8 or 74) - 84 - BUTTON_ROW,
  })
  detail.capeHelperID = picked
  for _, l in ipairs(lines) do
    if l.title then detail:AddTitle(l.text) else detail:AddText({ text = l.text, colour = l.colour }) end
  end
  if scroll > 0 then detail:SetScrollPosition(scroll) end
  drawActions()
end

local function drawButtons()
  for _, b in ipairs(capeButtons) do b:SetActive(b.capeHelperID == cape) end
  for _, b in ipairs(filterButtons) do b:SetActive(b.capeHelperID == filter) end
end

local function applyLayout()
  win:SetSize(compact and COMPACT_W or W, H)
  for _, set in ipairs({ capeButtons, filterButtons }) do
    for _, b in ipairs(set) do b.root.hidden = compact end
  end
  search.root.hidden, list.root.hidden = compact, compact
  summary.hidden, count.hidden = compact, compact
end

local function drawAll()
  if not win or win.root.hidden then return end
  shownVersion = Scanner.version
  applyLayout()
  drawButtons()
  drawSummary()
  drawList()
  drawDetail(true)
end

function Window.open(achievement)
  path[#path + 1] = achievement
  picked = achievement
  drawAll()
end

function Window.back()
  path[#path] = nil
  drawAll()
end

function Window.pick(achievement)
  picked = achievement
  save()
  drawDetail(true)
end

function Window.setCompact(on)
  compact = on
  save()
  drawAll()
end

---Shows what was just opened in Unified Logs. A closed window only opens for something with a
---written guide, since the logs already show the plain checklist.
function Window.followLogs()
  if not follow then return end
  local achievement = UnifiedLogs.selected()
  if achievement == followed then return end
  followed = achievement
  if not achievement or not State.get(achievement) then return end
  local closed = not win or win.root.hidden
  if closed and not Guides.get(achievement) then return end
  picked = achievement
  if closed then
    compact = true
    Window.show()
  else
    drawAll()
  end
  save()
end

---Opens on the cape just selected in the Adventure Guide's Journey. Closing the window keeps it
---closed until another cape is selected there. The first reading may be an old one, so it opens nothing.
function Window.followJourney()
  local selected, last = Journey.selected() or false, journeyCape
  journeyCape = selected
  if not follow or not selected or last == nil or selected == last then return end
  cape, path, compact = selected, {}, false
  save()
  Window.show()
end

function Window.setCape(c)
  cape, path = c, {}
  save()
  drawAll()
end

function Window.setFilter(f)
  filter = f
  save()
  drawAll()
end

local function build()
  local parent = layer()
  if not parent then return false end
  local pos = PersistentDB:GetStructuredData(POS_KEY) or {}
  local maxX, maxY = math.max(0, (parent.width or 0) - 80), math.max(0, (parent.height or 0) - 40)
  win = prettyui.Window.new(parent, {
    categoryID = "auto", -- one category holds about 235 controls, less than a long list needs
    title = "Cape Helper",
    x = math.max(0, math.min(pos.x or 120, maxX)),
    y = math.max(0, math.min(pos.y or 100, maxY)),
    width = W,
    height = H,
    onClose = save,
    onPositionChange = save,
  })
  local content = win.content

  local x = 12
  for _, c in ipairs(View.CAPES) do
    local b = prettyui.SimpleButton.new(content, c.label, function() Window.setCape(c.id) end, { x = x, y = 8 })
    b.capeHelperID = c.id
    capeButtons[#capeButtons + 1] = b
    x = x + b.root.width + 6
  end
  x = LEFT + 24
  for _, f in ipairs(View.FILTERS) do
    local b = prettyui.SimpleButton.new(content, f.label, function() Window.setFilter(f.id) end, { x = x, y = 8 })
    b.capeHelperID = f.id
    filterButtons[#filterButtons + 1] = b
    x = x + b.root.width + 6
  end

  summary = prettyui.Text.new(content, { x = 14, y = 46, width = W - 40, height = 22, maxLines = 1, text = "" })
  search = prettyui.TextField.new(content, {
    x = 12,
    y = 74,
    width = LEFT,
    placeholder = "Search",
    maxLength = 60,
    onChange = function(field)
      query = field:GetText() or ""
      drawList()
    end,
  })
  list = prettyui.List.new(content, {
    x = 12,
    y = 110,
    width = LEFT,
    height = H - 110 - 84,
    onChange = function(_, achievement, selected)
      if selected then Window.pick(achievement) end
    end,
  })
  count = prettyui.Text.new(content, { x = 14, y = H - 72, width = LEFT, height = 22, maxLines = 1, text = "", colour = View.COLOUR.unknown })
  return true
end

function Window.show()
  if not win and not build() then return end
  win:Show()
  drawAll()
end

function Window.toggle()
  if win and not win.root.hidden then win:Close() else Window.show() end
end

---Called every second: live numbers, and a redraw when a scan found something new.
function Window.refresh()
  if win and not win.root.hidden and shownVersion ~= Scanner.version then
    shownVersion = Scanner.version
    drawSummary()
    drawList()
  end
  drawDetail()
end

function Window.load()
  local s = PersistentDB:GetStructuredData(PICK_KEY)
  if type(s) ~= "table" then return end
  for _, c in ipairs(View.CAPES) do if c.id == s.cape then cape = s.cape end end
  for _, f in ipairs(View.FILTERS) do if f.id == s.filter then filter = s.filter end end
  if State.get(s.picked or -1) then picked = s.picked end
  tracking = s.tracking == true
  compact, follow = s.compact == true, s.follow ~= false
end

function Window.destroy()
  Arrow.set(nil)
  if not win then return end
  save()
  if detail then detail:Destroy() end
  for _, set in ipairs({ capeButtons, filterButtons, actionButtons }) do
    for _, b in ipairs(set) do b:Destroy() end
  end
  search:Destroy()
  list:Destroy()
  win:Destroy()
  win = nil
end

return Window
