-- From the plugin folder: lua tests/run.lua
package.path = "./?.lua;" .. package.path

local entity
local progress, vars, quests, levels, db = {}, {}, {}, {}, {}
local missing = {}
config = {
  Achievement = setmetatable({}, { __index = function(_, k)
    if k == "FromID" then return function(i) return { progress = progress[i] or 0 } end end
    return { progress = progress[k] or 0 }
  end }),
  Quest = setmetatable({}, { __index = function(_, k)
    if k == "FromID" then return function(i) return quests[i] end end
    return quests[k]
  end }),
}
var = { VarPlayer = setmetatable({}, { __index = function(_, k)
  if missing[k] then return nil end
  if k == "FromID" then return function(i) return not missing[i] and { value = vars[i] or 0 } or nil end end
  return { value = vars[k] or 0 }
end }) }
PersistentDB = { GetStructuredData = function(_, k) return db[k] end, SetStructuredData = function(_, k, v) db[k] = v return true end }
Player = { IsAvailable = function() return true end, GetLevelUncapped = function(s) return levels[s] or 1 end, GetEntity = function() return entity end }

local State, Scanner = require("src/state"), require("src/scanner")
local Guides, View = require("src/guides"), require("src/view")
local Data = require("src/data/achievements")
local Saved, Where, Ticks = require("src/saved"), require("src/where"), require("src/ticks")

local ran, failed = 0, 0
local function clear(t) for k in pairs(t) do t[k] = nil end end
local function test(name, fn)
  for _, t in ipairs({ progress, vars, quests, levels, db, missing }) do clear(t) end
  Scanner.reset()
  Saved.forget()
  Ticks.forget()
  entity = nil
  ran = ran + 1
  local ok, err = pcall(fn)
  if not ok then failed = failed + 1 end
  print((ok and "ok    " or "FAIL  ") .. name .. (ok and "" or "\n      " .. tostring(err)))
end
local function eq(got, want, what) if got ~= want then error(("%s: got %s, want %s"):format(what or "value", tostring(got), tostring(want)), 2) end end
local function scan() for _ = 1, 1000 do if Scanner.tick() then return end end error("the scan never finished") end
local function config_(id) return Data.achievements[id].config or id end
local function has(lines, text) for _, l in ipairs(lines) do if l.text:find(text, 1, true) then return true end end return false end

test("every child, previous and quest in the data resolves", function()
  for id, a in pairs(Data.achievements) do
    for _, k in ipairs({ "children", "previous" }) do
      for _, c in ipairs(a[k] or {}) do if not Data.achievements[c] then error(id .. " names missing " .. c) end end
    end
    for _, k in ipairs({ "quests", "questsDone" }) do
      for _, q in ipairs(a[k] or {}) do if not Data.quests[q] then error(id .. " names missing quest " .. q) end end
    end
  end
end)

test("the capes hold what the cache says", function()
  eq(#Data.achievements[1784].children, 102, "comp")
  eq(#Data.achievements[1785].children, 89, "trim")
  eq(#Data.achievements[1783].children, 312, "master quest")
  eq(#Data.achievements[1].children, 277, "quest")
end)

test("every trim requirement has a guide or is a set of others", function()
  for _, c in ipairs(Data.achievements[1785].children) do
    if not Guides.get(c) and not Data.achievements[c].children then error(c .. " " .. Data.achievements[c].name) end
  end
end)

test("every part of an Archaeology mastery has a guide, and its steps tick from its own vars", function()
  local function walk(id)
    local a = Data.achievements[id]
    if a.children then for _, c in ipairs(a.children) do walk(c) end return end
    local g = Guides.get(id)
    if not g then error("no guide for " .. id .. " " .. a.name) end
    local own, used = {}, {}
    for _, t in ipairs(a.tests) do own[t.vars[1] .. ":" .. tostring(t.bit or t.need or 1)] = t.text or a.name end
    for n, s in ipairs(g.steps) do
      if s.when then
        local key = s.when[1] .. ":" .. tostring(s.when.bit or s.when[2])
        if not own[key] then error(id .. " step " .. n .. " reads " .. key) end
        used[key] = true
      end
    end
    if next(used) then for key, text in pairs(own) do if not used[key] then error(id .. " has no step for " .. text) end end end
  end
  for _, c in ipairs(Data.achievements[1785].children) do
    if Data.achievements[c].name:find("^Mastery %-") then walk(c) end
  end
end)

test("every part of the finished Trim sets but the full quests has a guide that reads its own vars", function()
  local quests, seen = { [227] = true, [230] = true, [231] = true, [232] = true, [233] = true }, 0
  local function walk(id)
    local a, g = Data.achievements[id], Guides.get(id)
    if a.children then for _, c in ipairs(a.children) do walk(c) end return end
    if quests[id] then return end
    if not g then error("no guide for " .. id .. " " .. a.name) end
    seen = seen + 1
    local own = {}
    for _, t in ipairs(a.tests or {}) do for _, v in ipairs(t.vars or {}) do own[v .. ":" .. tostring(t.bit or t.need or 1)] = t.text or a.name end end
    for n, s in ipairs(g.steps) do
      local w = s.when
      local label = w and own[w[1] .. ":" .. tostring(w.bit or w[2])]
      if w and a.tests and not label and #a.tests > 1 then error(id .. " step " .. n .. " reads " .. w[1]) end
      -- collection steps start with the thing's name, so a wrong bit or number shows here
      local name = w and s.text:match("^([^:]+): ")
      if name and label and not label:lower():gsub("jenifurr", "jennifurr"):find(name:lower(), 1, true) then error(id .. " step " .. n .. " is " .. name .. " but reads " .. label) end
    end
  end
  walk(1921)
  walk(1978)
  eq(seen > 25, true, "Salty and Sandy parts seen")
  seen = 0
  walk(2591)
  walk(2645)
  eq(seen, 23, "farm animals seen")
  seen = 0
  for _, meta in ipairs({ 1679, 3372, 305, 1743 }) do walk(meta) end
  eq(seen, 24, "parts of the last four sets seen")
  -- everything these achievements count has its own step
  for _, meta in ipairs({ 2591, 2645, 1679, 3372, 305, 1743 }) do
    for _, c in ipairs(Data.achievements[meta].children) do
      local has = {}
      for _, s in ipairs(Guides.get(c).steps) do if s.when then has[s.when[1] .. ":" .. s.when[2]] = true end end
      for _, t in ipairs(Data.achievements[c].tests) do if not has[t.vars[1] .. ":" .. (t.need or 1)] then error(c .. " has no step for " .. (t.text or t.vars[1])) end end
    end
  end
end)

test("no two guide files cover the same achievement", function()
  local comp = require("src/data/guides_comp")
  local fresh = assert(loadfile("src/data/guides_comp.lua"))()
  for _, file in ipairs({ "guides_trim", "guides_arch", "guides_salty_sandy", "guides_farm", "guides_sets", "guides_quest_a", "guides_quest_e", "guides_quest_l", "guides_quest_s", "guides_varrock", "guides_comp_rest", "guides_reaper" }) do
    for i in pairs(require("src/data/" .. file)) do
      if fresh[i] then error("two files have " .. i) end
      fresh[i] = true
    end
  end
  eq(comp, Guides.all(), "one table")
end)

test("trim and archaeology guides are well formed, with vars their achievement or another one uses", function()
  local known = {}
  for _, a in pairs(Data.achievements) do
    for _, t in ipairs(a.tests or {}) do for _, v in ipairs(t.vars or {}) do known[v] = true end end
  end
  local new = {}
  for _, file in ipairs({ "guides_trim", "guides_arch", "guides_salty_sandy", "guides_farm", "guides_sets", "guides_quest_a", "guides_quest_e", "guides_quest_l", "guides_quest_s", "guides_varrock", "guides_comp_rest", "guides_reaper" }) do for i, g in pairs(require("src/data/" .. file)) do new[i] = g end end
  for i, g in pairs(new) do
    if not Data.achievements[i] then error("no achievement " .. i) end
    for n, s in ipairs(g.steps) do
      local where = i .. " step " .. n
      if type(s.text) ~= "string" or s.text:find("%%[sd]") then error(where .. " text") end
      if s.at and (#s.at ~= 3 or s.at[3] > 3) then error(where .. " at") end
      for _, c in ipairs(s.all or { s.when }) do if not known[c[1]] then error(where .. " var " .. c[1]) end end
      for _, l in ipairs(s.show or {}) do if not known[l[2]] then error(where .. " shows " .. l[2]) end end
    end
  end
end)

test("everything the Master Quest cape asks for has a guide, except the quests themselves", function()
  local missing = {}
  for _, id in ipairs(State.leaves(1783)) do
    local a = Data.achievements[id]
    -- 2137 and 277 are a post-quest job and a run of miniquests, not quests of the Quest Cape
    if not Guides.get(id) and (not a.questsDone or id == 2137 or id == 277) then missing[#missing + 1] = id .. " " .. a.name end
  end
  if #missing > 0 then error("no guide: " .. table.concat(missing, ", ")) end
end)

test("the comp and trim lists fit without being cut", function()
  scan()
  for _, cape in ipairs({ 1784, 1785 }) do
    local rows, total = View.rows(cape, "todo", "")
    eq(#rows, total, "rows of " .. cape)
  end
end)

test("progress values become statuses", function()
  levels[14] = 99
  local id = 2783
  progress[config_(id)] = -2; eq(State.status(id), "done")
  progress[config_(id)] = -3; eq(State.status(id), "done")
  progress[config_(id)] = -4; eq(State.status(id), "retired")
  progress[config_(id)] = 2232
  local s, f = State.status(id)
  eq(s, "ready"); eq(f, 0.2232, "fraction")
end)

test("a finished quest finishes its achievement, even when the achievement lags behind", function()
  eq(State.status(5119), "ready")
  quests[535] = { hasFinishedQuest = true }
  eq(State.status(5119), "done"); eq(State.isDone(5119), true)
  scan()
  eq((Scanner.tally(1)), 1, "counted for the quest cape")
  -- one with work beside the quest still asks its own progress
  quests[Data.achievements[18].questsDone[1]] = { hasFinishedQuest = true }
  eq(State.status(18) == "done", false, "Druidic Ritual")
end)

test("a missing level locks an achievement", function()
  levels[14] = 89; eq(State.status(2783), "locked")
  levels[14] = 90; eq(State.status(2783), "ready")
end)

test("one of several skills is enough when the game says so", function()
  local a = Data.achievements[258]
  if not a then return end
  eq(State.status(258), "locked")
  levels[2] = 55; eq(State.status(258), "ready")
end)

test("either set of prerequisites will do when the game says one is enough", function()
  local a = Data.achievements[642]
  eq(a.preGroups, 1); eq(#a.preNeed, 2); eq(State.status(642), "locked")
  progress[config_(1)] = -2 -- the quest cape is the other way in
  eq(State.status(642), "ready")
end)

test("a quest newer than the name lists is read by id", function()
  local id = 4782
  local quest = Data.achievements[id].questsDone[1]
  eq(type(quest), "number")
  quests[quest] = { hasFinishedQuest = true }
  eq(State.requirements(id)[1].done, true)
  eq(State.requirements(id)[1].text, Data.achievements[id].name)
end)

test("a quest waits for its own requirements until started", function()
  local name = Data.achievements[2].questsDone[1]
  quests[name] = { preReqSkills = { { skillType = 7, minimumLevel = 10 } }, preReqQuests = {} }
  eq(State.status(2), "locked")
  levels[7] = 10; eq(State.status(2), "ready")
  levels[7] = 1; quests[name].hasStartedQuest = true; eq(State.status(2), "ready")
end)

test("counted tests show now and needed", function()
  vars.MINING_OREBOX_COPPER_UPGRADED = 40
  levels[14] = 99
  local lines = View.detail(2783, {})
  if not has(lines, "Copper ore  40/100") then error("no copper count") end
end)

test("an unreadable var says so instead of reading as zero", function()
  missing.MINING_OREBOX_COPPER_UPGRADED = true
  if not has(View.detail(2783, {}), "Copper ore (not readable)") then error("hidden") end
end)

test("bits are read one at a time", function()
  local rows = State.requirements(320)
  eq(#rows, 15)
  vars[Data.achievements[320].tests[1].vars[1]] = 5
  rows = State.requirements(320)
  eq(rows[1].done, true); eq(rows[2].done, false); eq(rows[3].done, true)
end)

test("leaves come once each and hold no pure containers", function()
  for _, cape in ipairs(View.CAPES) do
    local seen = {}
    for _, id in ipairs(State.leaves(cape.id)) do
      if seen[id] then error("twice: " .. id) end
      seen[id] = true
      local a = Data.achievements[id]
      if a.children and not a.tests then error("container " .. id) end
    end
  end
end)

test("the tally counts finished and skips retired", function()
  progress[config_(393)], progress[config_(394)], progress[config_(409)] = -2, -2, -4
  scan()
  local done, total = Scanner.tally(1784)
  eq(done, 2); eq(total, 101)
end)

test("up next puts the nearest to finished first and hides done and locked", function()
  progress[config_(1744)] = 9000
  progress[config_(393)] = -2
  for s = 0, 28 do levels[s] = 120 end
  scan()
  progress[config_(1744)] = 9000
  local rows = View.rows(1784, "next", "")
  if #rows == 0 or #rows > View.MAX_ROWS then error("rows " .. #rows) end
  for _, r in ipairs(rows) do if r.id == 393 then error("done one listed") end end
  local found = View.rows(1784, "next", "STAY SEC")
  eq(#found, 1); eq(found[1].id, 394)
end)

test("claimable lists finished work with only the claim left, and tags it", function()
  for s = 0, 28 do levels[s] = 120 end
  local function listed(id)
    scan()
    local rows, tag = View.rows(1784, "claim", ""), nil
    for _, r in ipairs(rows) do if r.id == id then tag = r.label:find("[claim]", 1, true) ~= nil end end
    return tag
  end
  setmetatable(quests, { __index = function() return { hasFinishedQuest = true } end })
  vars.ELFCITY_ME3_LAMP_SMITHING = 100
  eq(listed(2040), nil, "ore still to smelt")
  vars.ELFCITY_ME3_LAMP_SMITHING = 101
  eq(listed(2040), true, "only the lamp left")
  eq(#View.rows(1784, "claim", "[claim]") > 0, true, "the tag can be searched")
  levels[14] = 80
  eq(listed(2040), true, "the work counts whatever the level says")
  progress[config_(2040)] = -2
  eq(listed(2040), nil, "claimed")
  -- a step ticked by hand counts too, at once
  eq(Scanner.claim[3347], false, "urn not filled")
  db.ticked = { a3347 = { 1, 2 } }
  Ticks.forget()
  Scanner.check(3347)
  eq(Scanner.claim[3347], true, "urn filled")
  setmetatable(quests, nil)
end)

test("one-step claims wait for what they need, and every claim is in a cape with a guide", function()
  scan()
  eq(Scanner.claim[2145], false, "Cook's Assistant not done")
  setmetatable(quests, { __index = function() return { hasFinishedQuest = true } end })
  scan()
  eq(Scanner.claim[2145], true, "Cook's Assistant done")
  setmetatable(quests, nil)
  local inCape = {}
  for _, c in ipairs(View.CAPES) do for _, id in ipairs(State.leaves(c.id)) do inCape[id] = true end end
  for id, from in pairs(require("src/claims").first) do
    if not inCape[id] or not Guides.get(id).steps[from] then error("claim " .. id) end
    if from == 1 and #State.prerequisites(id) == 0 then error("nothing holds back " .. id) end
  end
end)

test("several rewards to pick up are claimable until the last one is", function()
  for s = 0, 28 do levels[s] = 120 end
  setmetatable(quests, { __index = function() return { hasFinishedQuest = true } end })
  vars.MOTWL_MAIN, vars.MOTWL_REWARD_AGILITY, vars.MOTWL_REWARD_CRAFTING, vars.MOTWL_REWARD_WOODCUTTING = 61, 1, 1, 1
  scan()
  eq(Scanner.claim[2131], true, "only Explorer Jack's coins left")
  vars.MOTWL_REWARD_AGILITY = 0
  Scanner.check(2131)
  eq(Scanner.claim[2131], true, "two left")
  eq(Scanner.claim[2136], false, "the cabbage has to be kicked first")
  vars.OWEN1_CABBAGE_REWARD = 1
  Scanner.check(2136)
  eq(Scanner.claim[2136], true, "then only lamps and runes")
  levels[16] = 54
  Scanner.check(2131)
  eq(Scanner.claim[2131], false, "a level short")
  setmetatable(quests, nil)
end)

test("a reward earned along the way is claimable while it waits", function()
  local Claims = require("src/claims")
  for id in pairs(Claims.waiting) do if not Guides.get(id) then error("no guide " .. id) end end
  eq(#Claims.readLamps(), 40)
  for _, l in ipairs(Claims.readLamps()) do if not l.quest then error("no quest for " .. l.var) end end
  scan()
  eq(Scanner.claim[3099], false, "no scarabs"); eq(Scanner.claim[3431], false, "no quests")
  vars.DUEL_ARENA_REMOVAL_SCARABS_CAUGHT = 499
  Scanner.check(3270)
  eq(Scanner.claim[3270], true, "250 reached")
  vars.DUEL_ARENA_REMOVAL_REWARD_SHOP_SUCCESS_CHANCE_UNLOCKED = 1
  Scanner.check(3270)
  eq(Scanner.claim[3270], false, "claimed, and short of 500")
  quests.QUEST_AMASCUT = { hasFinishedQuest = true }
  Scanner.check(3431)
  eq(Scanner.claim[3431], false, "level 60 needed")
  levels[14] = 60 -- Mining
  Scanner.check(3431)
  eq(Scanner.claim[3431], true, "the Mining lamp can be used")
  vars.QUEST_AMASCUT_MINING_LAMP_USED = 1
  Scanner.check(3431)
  eq(Scanner.claim[3431], false, "and is used")
end)

test("every achievement has a type the filter knows", function()
  local known = { area = true, completionist = true }
  for _, t in ipairs(View.TYPES) do known[t.id] = true end
  for id, a in pairs(Data.achievements) do if not known[a.type] then error(id .. " " .. tostring(a.type)) end end
  scan()
  for _, r in ipairs((View.rows(1785, "next", "", { type = "skills" }))) do eq(Data.achievements[r.id].type, "skills", r.label) end
end)

test("area tasks can be left out of up next only", function()
  for s = 0, 28 do levels[s] = 120 end
  scan()
  local _, all = View.rows(1785, "next", "")
  local rows, total, hidden = View.rows(1785, "next", "", { areaTasks = false })
  eq(hidden > 0, true, "some hidden"); eq(total + hidden, all)
  for _, r in ipairs(rows) do if Data.achievements[r.id].type == "area" then error(r.label) end end
  eq(select(3, View.rows(1785, "todo", "", { areaTasks = false })), 0)
end)

test("pinned ones head every list once, in the order pinned", function()
  Saved.togglePin(1842) Saved.togglePin(394)
  scan()
  for _, f in ipairs(View.FILTERS) do
    local rows = View.rows(1784, f.id, "", { type = "combat" })
    eq(rows[1].id, 1842, f.id); eq(rows[2].id, 394, f.id)
    for i = 3, #rows do if rows[i].id == 1842 or rows[i].id == 394 then error("twice in " .. f.id) end end
  end
  eq((View.rows(1784, "next", "[pin]"))[2].id, 394, "the tag can be searched")
  eq(select(2, View.rows(1784, "next", "[pin]")), 2)
  Saved.togglePin(1842)
  Saved.forget()
  eq(Saved.pinned(1842), false); eq(Saved.pinned(394), true, "kept")
end)

test("locked puts the nearest to unlocked first and says what is missing", function()
  for s = 0, 28 do levels[s] = 120 end
  levels[14] = 88
  local count, row = State.missing(2783)
  eq(count, 1); eq(row.text, "90 Mining")
  scan()
  local last = 0
  for _, r in ipairs((View.rows(1784, "locked", ""))) do
    local n = State.missing(r.id)
    if n < last then error("order at " .. r.label) end
    if n < 1 then error("locked by nothing: " .. r.label) end
    last = n
  end
  -- whatever is locked says why, and what is ready misses nothing
  for id in pairs(Data.achievements) do
    local s = State.status(id)
    if s == "locked" or s == "ready" then eq(State.missing(id) > 0, s == "locked", id .. " " .. s) end
  end
end)

test("either way in counts what the nearer one misses", function()
  local all = {}
  for i, n in ipairs(Data.achievements[642].preNeed) do all[i] = n end
  eq(State.missing(642) <= math.min(all[1], all[2]), true)
end)

test("a new claim is told once, and never at login", function()
  for s = 0, 28 do levels[s] = 120 end
  setmetatable(quests, { __index = function() return { hasFinishedQuest = true } end })
  vars.ELFCITY_ME3_LAMP_SMITHING = 100
  vars.MOTWL_MAIN = 61
  scan()
  eq(#Scanner.takeFresh(), 0, "those already waiting")
  for _ = 1, 2000 do Scanner.tick() end
  eq(#Scanner.takeFresh(), 0, "still quiet")
  vars.ELFCITY_ME3_LAMP_SMITHING = 101
  for _ = 1, 700 do Scanner.tick() end
  local fresh = Scanner.takeFresh()
  eq(#fresh, 1); eq(fresh[1], 2040)
  vars.ELFCITY_ME3_LAMP_SMITHING = 100
  for _ = 1, 700 do Scanner.tick() end
  vars.ELFCITY_ME3_LAMP_SMITHING = 101
  for _ = 1, 700 do Scanner.tick() end
  eq(#Scanner.takeFresh(), 0, "not again")
  setmetatable(quests, nil)
end)

test("the way to a step", function()
  local at = { 3200, 3200, 0 }
  eq(Where.text(at), nil, "nobody there")
  local function from(x, z, level) entity = { coordGrid = { x = x, z = z, level = level or 0 } } return Where.text(at) end
  eq(from(3200, 3201), "You are there."); eq(from(3200, 3201, 1), "You are there, on another floor.")
  eq(from(3200, 3188), "About 12 tiles north."); eq(from(3082, 3090), "About 120 tiles north-east.")
  eq(from(3300, 3210), "About 100 tiles west."); eq(from(3250, 3260), "About 60 tiles south-west.")
  eq(from(3200, 9600), "Not on this part of the map."); eq(from(12000, 3200), "Not on this part of the map.")
end)

test("every place belongs to a step that names the person", function()
  local seen = {}
  for _, p in ipairs(require("src/data/places")) do
    local g = Guides.get(p[1])
    local step = g and g.steps[p[2]]
    if not step or not step.text:find(p[3], 1, true) then error(("%d step %d does not name %s"):format(p[1], p[2], p[3])) end
    if seen[step] then error("twice: " .. p[1] .. " step " .. p[2]) end
    seen[step] = true
    eq(step.at[1], p[4], p[1] .. " step " .. p[2] .. " already had an arrow"); eq(step.at[2], p[5])
  end
end)

test("a step can be reported and taken back", function()
  eq(Saved.toggleReport(394, 2, "1, 2, 0", "Take the way down."), true)
  Saved.forget()
  eq(Saved.reported(394, 2), true); eq(Saved.reported(394, 1), false); eq(Saved.reports()[1].at, "1, 2, 0"); eq(Saved.reports()[1].text, "Take the way down.")
  eq(Saved.toggleReport(394, 2), false); eq(#Saved.reports(), 0)
end)

test("the search finds the tags", function()
  scan()
  local rows, total = View.rows(1784, "todo", "[guide]")
  if total == 0 then error("no guides found") end
  for _, r in ipairs(rows) do if not Guides.get(r.id) then error("no guide: " .. r.label) end end
end)

test("the scan reports news only when something changed", function()
  scan()
  local v = Scanner.version
  for _ = 1, 400 do Scanner.tick() end
  eq(Scanner.version, v, "idle version")
  progress[config_(393)] = -2
  for _ = 1, 400 do Scanner.tick() end
  eq(Scanner.version, v + 1, "version after a change")
end)

test("guides belong to a cape and read vars that exist in the cache's names", function()
  local inCape = {}
  for _, c in ipairs(View.CAPES) do for _, id in ipairs(State.leaves(c.id)) do inCape[id] = true end end
  for id, g in pairs(Guides.all()) do
    if not inCape[id] then error("guide for something in no cape: " .. id) end
    -- several checks have a live list of their own under the guide, and a finished quest closes the whole guide
    local a = Data.achievements[id]
    local last = g.steps[#g.steps]
    if not (last.when or last.all) and not a.questsDone and #(a.tests or {}) < 2 then error("the last step cannot tick itself: " .. id) end
  end
end)

test("guide steps follow vars, and hand-ticked ones follow later steps", function()
  local _, current = Guides.evaluate(394, {}, State.varValue)
  eq(current, 1)
  vars.SOS_WAR_REWARD = 1
  _, current = Guides.evaluate(394, {}, State.varValue)
  eq(current, 2)
  _, current = Guides.evaluate(1842, { [1] = true }, State.varValue)
  eq(current, 2)
  vars.DINO_HERB_BAG_UNLOCKED = 1
  _, current = Guides.evaluate(1842, {}, State.varValue)
  eq(current, 3)
end)

---Sets every check of the achievement and of its guide's steps as done.
local function setAll(id)
  clear(vars)
  local function put(name, value, bit) vars[name] = bit and ((vars[name] or 0) | (1 << bit)) or math.max(vars[name] or 0, value) end
  for _, t in ipairs(Data.achievements[id].tests) do for _, v in ipairs(t.vars or {}) do put(v, t.need or 1, t.bit) end end
  for _, s in ipairs(Guides.get(id).steps) do
    local w = s.when
    if w then for _, v in ipairs(w.any or { w[1] }) do put(v, w[2], w.bit) end end
    for _, c in ipairs(s.all or {}) do put(c[1], c[2], c.bit) end
  end
end

test("no guide looks finished while a part of its achievement is missing", function()
  local tried = 0
  for id in pairs(Guides.all()) do
    local a = Data.achievements[id]
    if a.tests then setAll(id) end
    for _, t in ipairs(a.tests or {}) do
      -- 394 checks one var made of the bits its steps read
      if t.vars and #t.vars == 1 and id ~= 394 then
        local v = t.vars[1]
        local before = vars[v]
        vars[v] = t.bit and before & ~(1 << t.bit) or (t.need or 1) - 1
        local _, current = Guides.evaluate(id, {}, State.varValue)
        tried = tried + 1
        if not current and not State.groupsMet(State.requirements(id), a.need, a.needGroups) then error(id .. " looks finished without " .. (t.text or v)) end
        vars[v] = before
      end
    end
  end
  eq(tried > 1500, true, "parts tried")
end)

test("a step with several parts is done with the last of them, and names what is left", function()
  local all = Guides.get(1936).steps[1].all
  eq(#all, 5); eq(all[4].name, "Buttercap"); eq(all[4].bit, 21)
  local g = Guides.get(1936)
  vars[all[1][1]] = 1 << all[1].bit | 1 << all[2].bit | 1 << all[3].bit | 1 << all[4].bit
  local done, current = Guides.evaluate(1936, { [1] = true }, State.varValue)
  eq(done[1], false, "a hand tick does not count"); eq(current, 1)
  eq(table.concat(Guides.left(1936, 1, State.varValue), ","), "Snufftruffle")
  eq(has(View.detail(1936, {}), "1 of 5 left: Snufftruffle."), true, "the line")
  vars[all[1][1]] = vars[all[1][1]] | 1 << all[5].bit
  done, current = Guides.evaluate(1936, {}, State.varValue)
  eq(done[1], true); eq(current, 2)
  -- a later step does not vouch for it
  vars.HOUSE_DND_HARDMODE = 3
  _, current = Guides.evaluate(2133, {}, State.varValue)
  eq(current, 1, "the chests of 2133")
  eq(has(View.detail(2133, {}), "9 of 9 left: Chest 1, Chest 2, Chest 3, Chest 4, Chest 5, Chest 6 and 3 more."), true, "the long line")
  for id, guide in pairs(Guides.all()) do
    for n, s in ipairs(guide.steps) do
      if s.all then
        if s.when or s.done or #s.all == 0 then error(id .. " step " .. n) end
        for _, c in ipairs(s.all) do if type(c[2]) ~= "number" or c[2] < 1 then error(id .. " step " .. n .. " check") end end
      end
    end
  end
  eq(#g.steps, 3)
end)

test("every part of a split guide belongs to one step", function()
  for _, id in ipairs({ 1843, 1932, 1936, 1944, 1947, 2022, 2138, 2241, 2606, 2646, 2742, 3327, 3613, 4031 }) do
    local count = {}
    for _, s in ipairs(Guides.get(id).steps) do
      for _, c in ipairs(s.all or { s.when }) do
        local key = tostring(c[1]) .. "/" .. tostring(c.bit) .. "/" .. c[2]
        count[key] = (count[key] or 0) + 1
      end
    end
    for _, t in ipairs(Data.achievements[id].tests) do
      local key = tostring(t.vars[1]) .. "/" .. tostring(t.bit) .. "/" .. (t.need or 1)
      if not count[key] then error(id .. " has no step for " .. (t.text or key)) end
    end
  end
end)

test("a step that is only a quest is done once the quest is", function()
  local function at(id) local _, current = Guides.evaluate(id, {}, State.varValue) return current end
  eq(at(3433), 1)
  quests.QUEST_VORKATH = { hasFinishedQuest = true }
  eq(at(3433), 1, "one of the two")
  quests.QUEST_NECROMANCY_ORIGINS = { hasFinishedQuest = true }
  eq(at(3433), 2)
  eq(at(5100), 1)
  quests[533] = { hasFinishedQuest = true }
  eq(at(5100), 2, "a quest read by id")
  for id, g in pairs(Guides.all()) do
    for n, s in ipairs(g.steps) do
      for _, q in ipairs(s.quests or {}) do if not Data.quests[q] then error(id .. " step " .. n .. " quest " .. q) end end
    end
  end
end)

test("hand ticks follow the step's text, and old ones its number", function()
  -- 2355 says "Talk to Vanescula." more than once
  local g, twice = Guides.get(2355), {}
  for i, s in ipairs(g.steps) do if s.text == "Talk to Vanescula." then twice[#twice + 1] = i end end
  eq(#twice > 1, true, "the same text twice")
  Ticks.set(2355, twice[2], true)
  eq(Ticks.get(2355)[twice[2]], true); eq(Ticks.get(2355)[twice[1]], nil)
  Ticks.forget()
  eq(Ticks.get(2355)[twice[2]], true, "after a restart")
  eq(type(db.ticked.a2355[1]), "string")
  -- a step more at the start moves the tick along
  table.insert(g.steps, 1, { text = "Something new." })
  eq(Ticks.get(2355)[twice[2] + 1], true); eq(Ticks.get(2355)[twice[2]], nil)
  table.remove(g.steps, 1)
  Ticks.set(2355, twice[2], false)
  eq(next(Ticks.get(2355)), nil)
  db.ticked = { a393 = { 1, 2, 5 }, a1936 = { 1 } }
  Ticks.forget()
  eq(Ticks.get(393)[2], true, "from before"); eq(Ticks.get(393)[5], nil, "a step its var ticks")
  eq(next(Ticks.get(1936)), nil, "a step that ticks itself now")
  Ticks.set(393, 3, true)
  eq(#db.ticked.a393, 3); eq(Ticks.get(393)[1], true); eq(Ticks.get(393)[3], true)
  for id in pairs(Guides.all()) do
    local seen = {}
    for _, name in pairs(Ticks.names(id)) do
      if seen[name] then error(id .. " remembers two steps as " .. name) end
      seen[name] = true
    end
  end
end)

test("finished work shows the claim as the next step", function()
  local function at(id) local _, current = Guides.evaluate(id, {}, State.varValue) return current end
  local function with(set, id, expected)
    for name, v in pairs(set) do vars[name] = v end
    eq(at(id), expected, "step of " .. id)
    for name in pairs(set) do vars[name] = 0 end
  end
  with({ ELFCITY_ME3_LAMP_SMITHING = 100 }, 2040, 1)
  with({ ELFCITY_ME3_LAMP_SMITHING = 101 }, 2040, 2)
  with({ ELFCITY_ME3_LAMP_SMITHING = 102 }, 2040, nil)
  -- a page short, then all four: bits 30 and 31 of one var, 0 and 1 of the next
  with({ BOOK_UNLOCK_3 = 3 << 30, BOOK_UNLOCK_4 = 1 }, 2411, 1)
  with({ BOOK_UNLOCK_3 = 3 << 30, BOOK_UNLOCK_4 = 3 }, 2411, 2)
  with({ BOOK_UNLOCK_3 = -(1 << 30), BOOK_UNLOCK_4 = 3 }, 2411, 2)
  -- any difficulty will do
  with({ ELFCITY_SLAYER_PERSONAL_BEST_GOLD = 20 }, 2023, 3)
  -- grown and checked, but not a tree still to be checked
  local trees = { FARMING_SPIRIT_TREE_VARBIT_1 = 20, FARMING_SPIRIT_TREE_VARBIT_2 = 20, FARMING_SPIRIT_TREE_VARBIT_3 = 20, FARMING_SPIRIT_TREE_VARBIT_4 = 44 }
  with(trees, 2019, 5)
  trees.FARMING_SPIRIT_TREE_VARBIT_4 = 20
  with(trees, 2019, 6)
  -- the boat does not vouch for the beacon while Adam still waits to hear of it
  local bank = { WENDLE_EXPLORATION_BANK_BOAT_SUBQUEST = 4, WENDLE_EXPLORATION_BANK_LOOKOUT_SUBQUEST = 2 }
  with(bank, 4926, 2)
  bank.WENDLE_EXPLORATION_BANK_LOOKOUT_SUBQUEST = 3
  with(bank, 4926, 3)
  -- the hand tick still works
  local _, current = Guides.evaluate(2040, { [1] = true }, State.varValue)
  eq(current, 2, "ticked by hand")
end)

test("every work check has a var and a value, on a step before the last", function()
  local seen = 0
  for id, g in pairs(Guides.all()) do
    for n, s in ipairs(g.steps) do
      if s.done then
        seen = seen + 1
        local where = id .. " step " .. n
        if s.when or n == #g.steps or #s.done == 0 then error(where) end
        for _, c in ipairs(s.done) do
          if type(c[1]) ~= "string" or type(c[2]) ~= "number" or (c.bit and c[2] ~= 1) then error(where .. " check") end
        end
      end
    end
  end
  eq(seen > 50, true, "work checks seen")
end)

test("collecting steps follow one bit each, or a tick", function()
  vars.ELFCITY_MEMORY_BITMASK = 1 << 1
  local done, current = Guides.evaluate(2039, { [3] = true }, State.varValue)
  eq(done[1], false) eq(done[2], true) eq(done[3], true) eq(done[4], false)
  eq(current, 1)
  vars.ELFCITY_MEMORY_BITMASK = nil
end)

test("every Reaper Crew boss has a guide whose last step any kind of kill ticks", function()
  local bosses = Data.achievements[1779].children
  eq(#bosses, 58, "bosses")
  for _, id in ipairs(bosses) do
    local g = Guides.get(id) or error("no guide for " .. id)
    for _, t in ipairs(Data.achievements[id].tests) do
      for _, name in ipairs(t.vars) do
        vars = { [name] = 1 }
        local done, current = Guides.evaluate(id, {}, State.varValue)
        if not done[#g.steps] or current then error(id .. " does not see " .. name) end
      end
    end
    vars = {}
    local done, current = Guides.evaluate(id, {}, State.varValue)
    if done[#g.steps] or current ~= 1 then error(id .. " is done without a kill") end
  end
end)

test("counters the name list has wrong are read by id", function()
  for _, id in ipairs({ 5090, 5098, 5100 }) do
    for _, t in ipairs(Data.achievements[id].tests) do
      for _, v in ipairs(t.vars) do if type(v) ~= "number" then error(id .. " reads " .. v) end end
    end
  end
  vars = { [-62034] = 42 }
  eq(State.varValue(-62034), 42, "by id")
  vars = {}
end)

test("every achievement's detail can be written", function()
  for id in pairs(Data.achievements) do View.detail(id, {}) end
end)

print(("\n%d tests, %d failed"):format(ran, failed))
os.exit(failed == 0 and 0 or 1)
