-- Builds guides whose steps tick themselves from the achievement's own checks, so no var is typed twice.
local ACH = require("src/data/achievements").achievements

local Forms = {}

---@param id integer
---@param n integer which of the achievement's checks
local function when(id, n)
  local t = ACH[id].tests[n]
  return { t.vars[1], t.need or 1, bit = t.bit }, t.text
end

---Some of an achievement's checks, for a step that is done once all of them are.
---@param id integer
---@param ... integer|integer[] which checks; { 3, 7 } is all from the third to the seventh
function Forms.all(id, ...)
  local out = {}
  for _, n in ipairs({ ... }) do
    if type(n) == "number" then n = { n, n } end
    for i = n[1], n[2] do
      local check, name = when(id, i)
      check.name = name
      out[#out + 1] = check
    end
  end
  return out
end

---Steps in order. Each is a text, or { text, at = { x, z, level }, t = n } where n is the check that ticks it,
---or all = { ... } or done = { ... } as in src/guides.lua.
---With a single check, the last step gets it.
---@param id integer
---@param steps (string|table)[]
---@param tip string?
function Forms.walk(id, steps, tip)
  local tests, out = ACH[id].tests or {}, {}
  for i, s in ipairs(steps) do
    if type(s) == "string" then s = { s } end
    local n = s.t or (i == #steps and #tests == 1 and not s.all and 1 or nil)
    local w
    if n then w = when(id, n) end
    out[i] = { text = s[1], at = s.at, done = s.done, all = s.all, when = w }
  end
  return { tip = tip, steps = out }
end

---For a boss, each step a text or { text, at = ..., quests = ... }: the last step is done once any of the counts (normal, hard mode, prestige) shows a kill.
---@param id integer
---@param steps (string|table)[]
---@param tip string?
function Forms.kill(id, steps, tip)
  local out, any = {}, {}
  for _, t in ipairs(ACH[id].tests) do for _, v in ipairs(t.vars) do any[#any + 1] = v end end
  for i, s in ipairs(steps) do
    if type(s) == "string" then s = { s } end
    out[i] = { text = s[1], at = s.at, quests = s.quests, when = i == #steps and { any[1], 1, any = any } or nil }
  end
  return { tip = tip, steps = out }
end

---One step per check, in the game's order, each named after its check. Each is a text or { text, at = ... }.
---@param id integer
---@param hows (string|table)[]
---@param tip string?
function Forms.parts(id, hows, tip)
  local out = {}
  assert(#hows == #ACH[id].tests, "guide " .. id .. " has " .. #hows .. " parts")
  for i, s in ipairs(hows) do
    if type(s) == "string" then s = { s } end
    local w, name = when(id, i)
    out[i] = { text = name .. ": " .. s[1], at = s.at, when = w }
  end
  return { tip = tip, steps = out }
end

return Forms
