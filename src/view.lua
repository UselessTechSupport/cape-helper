-- What the window shows, as plain rows; no components here so it can be tested alone.
local Guides = require("src/guides")
local Scanner = require("src/scanner")
local State = require("src/state")

local View = {}

View.MAX_ROWS = 110
View.MAX_DETAIL = 40

View.CAPES = {
  { id = 1, label = "Quest" },
  { id = 1783, label = "Master" },
  { id = 1784, label = "Comp" },
  { id = 1785, label = "Trim" },
}

View.FILTERS = {
  { id = "next", label = "Up next" },
  { id = "claim", label = "Claimable" },
  { id = "todo", label = "To do" },
  { id = "locked", label = "Locked" },
  { id = "done", label = "Done" },
}

local COLOUR = { done = 0x7FBF6AFF, ready = 0xE7D7B0FF, locked = 0xC0705AFF, unknown = 0x99958DFF, claim = 0xF2C66DFF }
View.COLOUR = COLOUR

local function matches(filter, status, claim)
  if filter == "claim" then return claim == true end
  if filter == "next" then return status == State.READY end
  if filter == "todo" then return status == State.READY or status == State.LOCKED or status == State.UNKNOWN end
  return status == filter
end

---The tags after a name, which the search finds too.
local function tags(id)
  return (Scanner.claim[id] and "  [claim]" or "") .. (Guides.get(id) and "  [guide]" or "")
end

---Rows for the list. "Up next" and "Claimable" look inside the parts. The nearest to finished comes first.
---@param root integer
---@param filter string
---@param search string?
---@return table[] rows
---@return integer total how many matched, before the cap
function View.rows(root, filter, search)
  local ids = (filter == "next" or filter == "claim") and State.leaves(root) or State.get(root).children or {}
  search = search and search:lower():match("^%s*(.-)%s*$") or ""
  local found = {}
  for order, id in ipairs(ids) do
    local a, status = State.get(id), Scanner.status[id]
    local label = a and a.name .. tags(id)
    if a and matches(filter, status, Scanner.claim[id]) and (search == "" or label:lower():find(search, 1, true)) then
      found[#found + 1] = { id = id, order = order, label = label, status = status, claim = Scanner.claim[id], fraction = Scanner.fraction[id] or 0, help = Guides.get(id) ~= nil or a.children ~= nil }
    end
  end
  if filter ~= "done" then
    table.sort(found, function(x, y)
      if x.fraction ~= y.fraction then return x.fraction > y.fraction end
      if x.help ~= y.help then return x.help end
      return x.order < y.order
    end)
  end
  local rows = {}
  for i = 1, math.min(#found, View.MAX_ROWS) do
    local r = found[i]
    local label = r.label
    if r.status ~= State.DONE and r.fraction > 0 then label = ("%s  %d%%"):format(label, math.floor(r.fraction * 100)) end
    rows[i] = { id = r.id, label = label, colour = r.claim and COLOUR.claim or COLOUR[r.status] }
  end
  return rows, #found
end

local function rowText(r)
  if r.kind == "test" and r.now == nil then return r.text .. " (not readable)" end
  if r.now and r.need and r.need > 1 then return ("%s  %d/%d"):format(r.text, math.min(r.now, r.need), r.need) end
  return r.text
end

---@param lines table[]
---@param title string
---@param rows table[]
---@param need integer[]?
---@param enough integer?
local function section(lines, title, rows, need, enough)
  if #rows == 0 then return end
  local done, left = 0, {}
  for _, r in ipairs(rows) do
    if r.done then done = done + 1 else left[#left + 1] = r end
  end
  local wanted = 0
  for _, n in ipairs(need or {}) do wanted = wanted + n end
  if enough and enough < #(need or {}) then
    title = title .. " (one set is enough)"
  elseif wanted > 0 and wanted < #rows then
    title = ("%s (any %d of %d)"):format(title, wanted, #rows)
  end
  lines[#lines + 1] = { title = true, text = ("%s  %d/%d"):format(title, done, #rows) }
  if State.groupsMet(rows, need, enough) then
    lines[#lines + 1] = { text = "All met.", colour = COLOUR.done }
    return
  end
  for i = 1, math.min(#left, View.MAX_DETAIL) do
    lines[#lines + 1] = { text = "- " .. rowText(left[i]), colour = left[i].kind ~= "test" and COLOUR.locked or COLOUR.ready }
  end
  if #left > View.MAX_DETAIL then lines[#lines + 1] = { text = ("...and %d more"):format(#left - View.MAX_DETAIL), colour = COLOUR.unknown } end
end

---Everything the detail side says about one achievement.
---@param id integer
---@param ticked table<integer, boolean>
---@return table[] lines
---@return integer? current the guide step to do now
function View.detail(id, ticked)
  local a, status = State.get(id), State.status(id)
  local lines = { { title = true, text = a.name }, { text = a.desc or "" } }
  if a.reward then lines[#lines + 1] = { text = "Reward: " .. a.reward, colour = COLOUR.unknown } end
  if status == State.DONE then
    lines[#lines + 1] = { text = "Complete.", colour = COLOUR.done }
    return lines, nil
  end

  section(lines, "Needed first", State.prerequisites(id), a.preNeed, a.preGroups)

  local guide, current = Guides.get(id), nil
  if guide then
    local done
    done, current = Guides.evaluate(id, ticked, State.varValue)
    lines[#lines + 1] = { title = true, text = "Guide" }
    if guide.tip then lines[#lines + 1] = { text = "Tip: " .. guide.tip, colour = COLOUR.unknown } end
    for i, s in ipairs(guide.steps) do
      local mark = done[i] and "Done: " or (i == current and "> " or "")
      lines[#lines + 1] = { text = ("%d. %s%s"):format(i, mark, s.text), colour = done[i] and COLOUR.done or (i == current and COLOUR.claim or COLOUR.ready) }
      if s.show and not done[i] then
        for _, show in ipairs(s.show) do
          lines[#lines + 1] = { text = ("   %s: %s"):format(show[1], tostring(State.varValue(show[2]) or "?")), colour = COLOUR.unknown }
        end
      end
    end
  end

  local rows = State.requirements(id)
  -- a lone yes-or-no check only repeats the description
  if not (#rows == 1 and rows[1].kind == "test" and rows[1].need <= 1) then section(lines, "Progress", rows, a.need, a.needGroups) end
  return lines, current
end

return View
