-- What is done, what can be done now, and what is missing, read from the client.
local Data = require("src/data/achievements")

local ACH, QUESTS, SKILLS = Data.achievements, Data.quests, Data.skills
local NONE = {}

-- AchievementProgressType; above 0 is progress out of 10000
local COMPLETE, GRACE, DEPRECATED = -2, -3, -4

---@class State
local State = {}

State.DONE, State.READY, State.LOCKED, State.UNKNOWN, State.RETIRED = "done", "ready", "locked", "unknown", "retired"

---@param id integer
function State.get(id) return ACH[id] end

---The client's own progress value, nil when it cannot be read.
---@param id integer
---@return integer?
function State.progress(id)
  local a = ACH[id]
  if not a then return nil end
  local cfg = a.config and config.Achievement[a.config] or config.Achievement.FromID(id)
  local p = cfg and cfg.progress
  return type(p) == "number" and p or nil
end

---@param name string|integer the id for a quest newer than our name lists
local function questConfig(name)
  if type(name) == "number" then return config.Quest.FromID(name) end
  return config.Quest[name]
end

local function questDone(name)
  local q = questConfig(name)
  return q ~= nil and q.hasFinishedQuest == true
end

---An achievement that is only quests is done once they are, whatever its own progress says.
local function questsAllDone(a)
  if not a or not a.questsDone or a.tests or a.children or a.goalSkills then return false end
  for _, q in ipairs(a.questsDone) do if not questDone(q) then return false end end
  return true
end

---@param id integer
function State.isDone(id)
  local p = State.progress(id)
  if p == COMPLETE or p == GRACE then return true end
  return p ~= DEPRECATED and questsAllDone(ACH[id])
end

local function varValue(name)
  local v
  if type(name) == "number" then v = var.VarPlayer.FromID(name) else v = var.VarPlayer[name] end
  local value = v and v.value
  if value == true then return 1 end
  if value == false then return 0 end
  return type(value) == "number" and value or nil
end
State.varValue = varValue
State.questDone = questDone

---Now and needed for one test; now is nil when a var cannot be read.
local function testValue(t)
  if not t.vars then return nil, t.need or 1 end
  local sum = 0
  for _, name in ipairs(t.vars) do
    local v = varValue(name)
    if not v then return nil, t.need or 1 end
    sum = sum + (t.bit and ((v >> t.bit) & 1) or v)
  end
  return sum, t.need or 1
end

local function skillRow(s)
  local names, sum = {}, 0
  for i, skill in ipairs(s.ids) do
    names[i] = SKILLS[skill + 1] or ("Skill " .. skill)
    sum = sum + (Player.IsAvailable() and Player.GetLevelUncapped(skill) or 0)
  end
  return {
    kind = "skill",
    text = ("%d %s"):format(s.level, table.concat(names, " + ")),
    now = sum,
    need = s.level,
    done = sum >= s.level,
    group = s.group,
  }
end

local function testRow(t, a)
  local now, need = testValue(t)
  return { kind = "test", text = t.text or a.desc or a.name, now = now, need = need, done = now ~= nil and now >= need, group = t.group }
end

local function achievementRow(id, group)
  local a = ACH[id]
  return { kind = "achievement", id = id, text = a and a.name or ("Achievement " .. id), done = State.isDone(id), group = group or 0 }
end

local questAchievement -- quest to the achievement that is only that quest

local function achievementOf(quest)
  if not questAchievement then
    questAchievement = {}
    for id, a in pairs(ACH) do
      if a.questsDone and #a.questsDone == 1 and not a.children then questAchievement[a.questsDone[1]] = id end
    end
  end
  return questAchievement[quest]
end

local function questRow(name, group) return { kind = "quest", id = achievementOf(name), text = QUESTS[name] or tostring(name), done = questDone(name), group = group or 0 } end

local function collect(a, skills, quests, achievements, tests)
  local rows = {}
  for _, s in ipairs(a[skills] or NONE) do rows[#rows + 1] = skillRow(s) end
  local questGroups, groups = a[quests .. "Groups"] or NONE, a[achievements .. "Groups"] or NONE
  for i, q in ipairs(a[quests] or NONE) do rows[#rows + 1] = questRow(q, questGroups[i]) end
  for i, id in ipairs(a[achievements] or NONE) do rows[#rows + 1] = achievementRow(id, groups[i]) end
  for _, t in ipairs(a[tests] or NONE) do rows[#rows + 1] = testRow(t, a) end
  return rows
end

---What an unstarted quest still asks for; the achievement's own record does not say.
local function questNeeds(rows, name)
  local q = questConfig(name)
  if not q or q.hasStartedQuest or q.hasFinishedQuest then return end
  for _, pre in ipairs(q.preReqQuests or NONE) do
    rows[#rows + 1] = { kind = "quest", text = pre.name, done = pre.hasFinishedQuest == true, group = 0, must = true }
  end
  for _, s in ipairs(q.preReqSkills or NONE) do
    local row = skillRow({ level = s.minimumLevel, ids = { s.skillType }, group = 0 })
    row.must = true
    rows[#rows + 1] = row
  end
  local points = q.preReqQuestPoints or 0
  if points > 0 then
    rows[#rows + 1] = { kind = "quest", text = points .. " quest points", done = q.completedPreReqQuestPoints == true, group = 0, must = true }
  end
end

---What must be true before the achievement can be worked on.
---@param id integer
function State.prerequisites(id)
  local a = ACH[id]
  local rows = collect(a, "skills", "quests", "previous", "preTests")
  -- several quests in one achievement can be worked on one at a time
  if a.questsDone and #a.questsDone == 1 then questNeeds(rows, a.questsDone[1]) end
  return rows
end

---What the achievement itself asks for.
---@param id integer
function State.requirements(id) return collect(ACH[id], "goalSkills", "questsDone", "children", "tests") end

---Whether enough groups have as many rows done as they need.
---@param rows table[]
---@param need integer[]? how many each group needs
---@param enough integer? how many groups are enough, all of them when nil
function State.groupsMet(rows, need, enough)
  need = need or NONE
  local done, met = {}, 0
  for _, r in ipairs(rows) do
    if r.must and not r.done then return false end
    if r.done then done[r.group or 0] = (done[r.group or 0] or 0) + 1 end
  end
  for i, n in ipairs(need) do
    if (done[i - 1] or 0) >= n then met = met + 1 end
  end
  return met >= math.min(enough or #need, #need)
end

---What still keeps an achievement locked: how much, and the first of it.
---@param id integer
---@return integer count
---@return table? first the row
function State.missing(id)
  local a, rows = ACH[id], State.prerequisites(id)
  local done, first, must = {}, {}, 0
  for _, r in ipairs(rows) do
    local g = r.group or 0
    if r.done then done[g] = (done[g] or 0) + 1
    else
      if r.must then must = must + 1 end
      first[g] = first[g] or r
      if r.must then first.must = first.must or r end
    end
  end
  local short = {}
  for i, n in ipairs(a.preNeed or NONE) do
    local left = n - (done[i - 1] or 0)
    if left > 0 then short[#short + 1] = { left = left, row = first[i - 1] } end
  end
  table.sort(short, function(x, y) return x.left < y.left end)
  -- when some groups are enough, only the nearest of them count
  local groups = #(a.preNeed or NONE)
  local wanted = math.min(a.preGroups or groups, groups) - (groups - #short)
  local count, row = must, first.must
  for i = 1, wanted do count, row = count + short[i].left, row or short[i].row end
  return count, row
end

---@param id integer
---@return string status
---@return number fraction 0 to 1
function State.status(id)
  local p = State.progress(id)
  if State.isDone(id) then return State.DONE, 1 end
  if p == nil then return State.UNKNOWN, 0 end
  if p == DEPRECATED then return State.RETIRED, 0 end
  local fraction = math.max(0, math.min(1, p / 10000))
  if not State.groupsMet(State.prerequisites(id), ACH[id].preNeed, ACH[id].preGroups) then return State.LOCKED, fraction end
  return State.READY, fraction
end

local leafCache = {}

---Every single thing to do under an achievement, each once: the ones with no achievements inside them.
---@param id integer
---@return integer[]
function State.leaves(id)
  if leafCache[id] then return leafCache[id] end
  local out, seen = {}, {}
  local function walk(i)
    if seen[i] or not ACH[i] then return end
    seen[i] = true
    local children = ACH[i].children
    if not children then
      out[#out + 1] = i
      return
    end
    -- one with work of its own beside its children is a step too
    if i ~= id and ACH[i].tests then out[#out + 1] = i end
    for _, c in ipairs(children) do walk(c) end
  end
  walk(id)
  leafCache[id] = out
  return out
end

return State
