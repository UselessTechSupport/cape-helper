local Arrow = require("src/arrow")
local Guides = require("src/guides")
local Journey = require("src/journey")
local Saved = require("src/saved")
local Scanner = require("src/scanner")
local State = require("src/state")
local Ticks = require("src/ticks")
local View = require("src/view")
local Where = require("src/where")

local W, H, LEFT = 720, 470, 320
local COMPACT_W = 400 -- the detail side alone, to sit beside another window
local BUTTON_ROW = 34
local POS_KEY, PICK_KEY = "window", "picked"

---@class Window
local Window = {}

local win, list, detail, summary, count, search
local capeButtons, filterButtons, actionButtons, typeButtons = {}, {}, {}, {}
local claimable -- the number on the Claimable button
local cape, filter, query = 1784, "next", ""
local path = {} -- achievements opened into, below the cape
local trail = {} -- achievements left by clicking a requirement
local options = false -- the options in place of the detail
local popup
local picked, tracking = nil, false
local compact, follow, journeyCape = false, true, nil -- journeyCape is nil until first read, then false for none
local shownDetail, shownVersion, shownStep
local shownList, shownPlace -- the rows, and which list they are
local distance, distanceTo -- the line that says how far the step is, and its tile

local function layer() return ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) end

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
  local rows, total, hidden = View.rows(root(), filter, query, { type = Saved.option("type"), areaTasks = Saved.option("areaTasks") })
  local entries, key, listed = {}, {}, false
  for i, r in ipairs(rows) do
    entries[i] = { label = r.label, id = r.id, colour = r.colour, selected = r.id == picked }
    key[i] = ("%d %s %d"):format(r.id, r.label, r.colour)
    listed = listed or r.id == picked
  end
  -- a hundred rows are slow to build anew, and most news changes none of them
  if not listed then key[#key + 1] = "none picked" end -- takes the mark off the row picked before
  key = table.concat(key, "\n")
  local place = ("%d %s %s %s"):format(root(), filter, query, Saved.option("type"))
  if key ~= shownList then
    list:SetEntries(entries)
  elseif picked then
    list:SetSelected(picked, true)
  end
  if place ~= shownPlace then list:SetScrollPosition(0) end
  shownList, shownPlace = key, place
  if not Scanner.ready then
    count.content = ""
  elseif total == 0 then
    count.content = "Nothing here."
  elseif total > #rows then
    count.content = ("Showing %d of %d. Search to narrow it."):format(#rows, total)
  else
    count.content = ("%d shown"):format(total)
  end
  if Scanner.ready and hidden > 0 then count.content = ("%s %d area tasks hidden."):format(count.content:gsub("(%w)$", "%1."), hidden) end
end

local function currentStep()
  if not picked then return nil end
  local guide = Guides.get(picked)
  if not guide or State.isDone(picked) then return nil end
  local _, current = Guides.evaluate(picked, Ticks.get(picked), State.varValue)
  return current, current and guide.steps[current]
end

local function drawArrow()
  local _, step = currentStep()
  Arrow.set(tracking and step and step.at or nil)
end

local drawDetail, drawAll

---Opens a requirement; Back returns.
local function visit(achievement)
  trail[#trail + 1] = picked
  picked = achievement
  save()
  drawAll()
end

local function report(achievement, step)
  local x, z, level = Where.player()
  local at = x and ("%d, %d, %d"):format(x, z, level) or ""
  local text = Guides.get(achievement).steps[step].text
  if Saved.toggleReport(achievement, step, at, text) then log("[cape-helper] reported " .. Window.reportText({ id = achievement, step = step, at = at, text = text })) end
end

---@return integer top where the buttons start
local function drawActions()
  for _, b in ipairs(actionButtons) do b:Destroy() end
  actionButtons = {}
  local left, right = compact and 12 or LEFT + 24, (compact and COMPACT_W or W) - 24
  local x, y = left, 0
  local function add(label, fn)
    local b = prettyui.SimpleButton.new(win.content, label, fn, { x = x, y = y })
    if x > left and x + b.root.width > right then
      x, y = left, y + BUTTON_ROW
      b.root:SetPos(x, y)
    end
    actionButtons[#actionButtons + 1] = b
    x = x + b.root.width + 6
  end
  local function buttons()
    add(compact and "Full list" or "Compact", function() Window.setCompact(not compact) end)
    add(options and "Close options" or "Options", function()
      options = not options
      drawDetail(true)
    end)
    if options then return end
    if #trail > 0 or (#path > 0 and not compact) then add("Back", function() Window.back() end) end
    if not picked then return end
    add(Saved.pinned(picked) and "Unpin" or "Pin", function()
      Saved.togglePin(picked)
      drawAll()
    end)
    if not compact and State.get(picked).children and picked ~= root() then add("Show parts", function() Window.open(picked) end) end
    local guide = Guides.get(picked)
    if not guide then return end
    local current, step = currentStep()
    if step and step.at then add(tracking and "Hide arrow" or "Show arrow", function()
      tracking = not tracking
      save()
      drawDetail(true)
    end) end
    if step and (step.tick or not (step.when or step.all)) then add("Step done", function()
      Ticks.set(picked, current, true)
      Scanner.check(picked)
      drawAll()
    end) end
    local last -- steps are ticked in order, so the highest is the latest
    for i in pairs(Ticks.get(picked)) do last = math.max(last or 0, i) end
    if last then
      add("Undo step", function()
        Ticks.set(picked, last, false)
        Scanner.check(picked)
        drawAll()
      end)
      add("Reset steps", function()
        for i in pairs(Ticks.get(picked)) do Ticks.set(picked, i, false) end
        Scanner.check(picked)
        drawAll()
      end)
    end
    if step then add(Saved.reported(picked, current) and "Unreport step" or "Report step", function()
      report(picked, current)
      drawDetail(true)
    end) end
  end
  buttons()
  -- the last row sits at the bottom of the window
  local top = H - 76 - y
  for _, b in ipairs(actionButtons) do b.root:SetPos(b.root.x, b.root.y + top) end
  return top
end

---@param r table
function Window.reportText(r)
  local a, guide = State.get(r.id), Guides.get(r.id)
  local step = guide and guide.steps[r.step]
  return ("%d %s, step %d, standing at %s: %s"):format(r.id, a and a.name or "?", r.step, r.at ~= "" and r.at or "an unknown place", r.text or step and step.text or "?")
end

local function optionLines()
  local function toggle(label, on, fn) return { text = label .. (on and "on" or "off"), colour = on and View.COLOUR.done or View.COLOUR.ready, action = fn } end
  local reports = Saved.reports()
  local lines = {
    { title = true, text = "Options" },
    { text = "Click a line to change it.", colour = View.COLOUR.unknown },
    toggle("Area tasks in Up next: ", Saved.option("areaTasks"), function() Saved.setOption("areaTasks", not Saved.option("areaTasks")) end),
    toggle("Message when something becomes claimable: ", Saved.option("messages"), function() Saved.setOption("messages", not Saved.option("messages")) end),
    toggle("Follow the cape selected in the Adventure Guide: ", follow, function()
      follow = not follow
      save()
    end),
    { title = true, text = ("Reported steps  %d"):format(#reports) },
  }
  if #reports == 0 then
    lines[#lines + 1] = { text = "Report step, under a guide, marks a step that is wrong. The list stays on this computer.", colour = View.COLOUR.unknown }
    return lines
  end
  lines[#lines + 1] = { text = "Print them all to the console", colour = View.COLOUR.claim, action = function()
    log(("[cape-helper] %d reported steps"):format(#reports))
    for _, r in ipairs(reports) do log("[cape-helper] " .. Window.reportText(r)) end
  end }
  lines[#lines + 1] = { text = "Clear the list", colour = View.COLOUR.locked, action = Saved.clearReports }
  for _, r in ipairs(reports) do
    if State.get(r.id) then lines[#lines + 1] = { text = ("- %s, step %d"):format(State.get(r.id).name, r.step), open = r.id } end
  end
  return lines
end

local function drawDistance()
  if not distance then return end
  local text = "   " .. (Where.text(distanceTo) or "")
  if distance.content ~= text then distance.content = text end
end

---@param force boolean? redraw even when the words are the same
function drawDetail(force)
  drawArrow()
  if not win or win.root.hidden then return end
  local lines
  if options then lines = optionLines()
  else lines = picked and View.detail(picked, Ticks.get(picked)) or { { text = "Pick something on the left." } } end
  local key = {}
  for i, l in ipairs(lines) do key[i] = l.text end
  key = table.concat(key, "\n")
  if key == shownDetail and not force then return drawDistance() end
  local showing = options and "options" or picked
  local same = shownDetail ~= nil and detail and detail.capeHelperID == showing
  local scroll = same and detail.scrollY or 0
  shownDetail = key

  if detail then detail:Destroy() end
  distance, distanceTo = nil, nil
  local y = compact and 8 or 74
  detail = prettyui.SimpleView.new(win.content, {
    x = compact and 12 or LEFT + 24,
    y = y,
    width = compact and COMPACT_W - 36 or W - LEFT - 52,
    height = drawActions() - 8 - y,
  })
  detail.capeHelperID = showing
  local step, stepLabel
  for i, l in ipairs(lines) do
    if l.title then
      detail:AddTitle(l.text)
    else
      local label = detail:AddText({ text = l.text, colour = l.colour })
      if l.at then distance, distanceTo = label, l.at end
      if l.current then step, stepLabel = i, label end
      if l.action or l.open then
        label.enabled = true
        label:Subscribe(ui.Hook.ONCLICK, function()
          if l.action then
            l.action()
          else
            options = false
            visit(l.open)
            return false
          end
          drawAll()
          return false
        end)
      end
    end
  end
  drawDistance()
  -- a guide opens at the step to do now, and moves on with it; one still locked opens at what it needs
  local moved = step and (not same or step ~= shownStep)
  if moved and (same or State.status(picked) == State.READY) then
    detail:SetScrollPosition(math.max(0, stepLabel.y - 30))
  elseif scroll > 0 then
    detail:SetScrollPosition(scroll)
  end
  shownStep = step
end

local drawFilters

local function drawButtons()
  drawFilters()
  for _, b in ipairs(capeButtons) do b:SetActive(b.capeHelperID == cape) end
  for _, b in ipairs(filterButtons) do b:SetActive(b.capeHelperID == filter) end
end

local function applyLayout()
  win:SetSize(compact and COMPACT_W or W, H)
  for _, set in ipairs({ capeButtons, filterButtons, typeButtons }) do
    for _, b in ipairs(set) do b.root.hidden = compact end
  end
  search.root.hidden, list.root.hidden = compact, compact
  summary.hidden, count.hidden = compact, compact
end

function drawAll()
  if not win or win.root.hidden then return end
  shownVersion = Scanner.version
  drawButtons()
  applyLayout()
  drawSummary()
  drawList()
  drawDetail(true)
end

function Window.open(achievement)
  trail = {}
  path[#path + 1] = achievement
  picked = achievement
  drawAll()
end

function Window.back()
  if #trail > 0 then picked = table.remove(trail) else path[#path] = nil end
  save()
  drawAll()
end

function Window.pick(achievement)
  picked, trail, options = achievement, {}, false
  save()
  drawDetail(true)
end

function Window.setCompact(on)
  compact = on
  save()
  drawAll()
end

---Opens on the cape just selected in the Adventure Guide's Journey. Closing the window keeps it
---closed until another cape is selected there. The first reading may be an old one, so it opens nothing.
function Window.followJourney()
  local selected, last = Journey.selected() or false, journeyCape
  journeyCape = selected
  if not follow or not selected or last == nil or selected == last then return end
  cape, path, trail, compact, options = selected, {}, {}, false, false
  save()
  Window.show()
end

function Window.setCape(c)
  cape, path, trail = c, {}, {}
  save()
  drawAll()
end

function Window.setFilter(f)
  filter = f
  save()
  drawAll()
end

---The filters, with the number of claimable ones. The button is as wide as its words, so a new number is a new row.
function drawFilters()
  local n = Scanner.ready and View.claimable(cape) or 0
  local kind = Saved.option("type")
  local known = false
  for _, t in ipairs(View.TYPES) do known = known or t.id == kind end
  if not known then
    kind = "all"
    Saved.setOption("type", kind)
  end
  if n ~= claimable then
    claimable = n
    for _, b in ipairs(filterButtons) do b:Destroy() end
    filterButtons = {}
    local x = LEFT + 24
    for _, f in ipairs(View.FILTERS) do
      local label = f.id == "claim" and n > 0 and ("%s (%d)"):format(f.label, n) or f.label
      local b = prettyui.SimpleButton.new(win.content, label, function() Window.setFilter(f.id) end, { x = x, y = 8 })
      b.capeHelperID = f.id
      filterButtons[#filterButtons + 1] = b
      x = x + b.root.width + 6
    end
    -- the font decides how wide they are: move the row left when it would run off the edge
    local over = x - 6 - (W - 24)
    if over > 0 then
      for _, b in ipairs(filterButtons) do b.root:SetPos(b.root.x - over, 8) end
    end
  end
  if typeButtons[1] and typeButtons[1].capeHelperID == kind then return end
  if typeButtons[1] then typeButtons[1]:Destroy() end
  for i, t in ipairs(View.TYPES) do
    if t.id == kind then
      local b = prettyui.SimpleButton.new(win.content, "Type: " .. t.label, function()
        Saved.setOption("type", (View.TYPES[i + 1] or View.TYPES[1]).id)
        drawAll()
      end, { x = 12, y = 108 })
      b.capeHelperID = kind
      typeButtons[1] = b
    end
  end
end

---Tells what just became claimable, in the game's own style of message.
---@param ids integer[]
function Window.announce(ids)
  if #ids == 0 or not Saved.option("messages") then return end
  local text = State.get(ids[1]).name
  if #ids > 1 then text = ("%s and %d more"):format(text, #ids - 1) end
  if popup then popup:Destroy() end
  popup = prettyui.AchievementPopup.show({ title = "NOW CLAIMABLE", text = text, onComplete = function() popup = nil end })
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
    y = 144,
    width = LEFT,
    height = H - 144 - 84,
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
    drawButtons()
    drawSummary()
    drawList()
    if compact then applyLayout() end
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
  if popup then popup:Destroy() end
  popup = nil
  if not win then return end
  save()
  if detail then detail:Destroy() end
  for _, set in ipairs({ capeButtons, filterButtons, actionButtons, typeButtons }) do
    for _, b in ipairs(set) do b:Destroy() end
  end
  search:Destroy()
  list:Destroy()
  win:Destroy()
  win = nil
end

return Window
