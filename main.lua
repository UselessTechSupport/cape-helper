local Arrow = require("src/arrow")
local Saved = require("src/saved")
local Scanner = require("src/scanner")
local Ticks = require("src/ticks")
local Window = require("src/window")

local EVENT = "capehelper"
local ticks = 0

---Client lifecycle hook: runs when the plugin is disabled or reloaded.
function PluginShutdown()
  Event.Logic.Unsubscribe(EVENT)
  Event.GameStateChanged.Unsubscribe(EVENT)
  Event.ContentLayerReady.Unsubscribe(EVENT)
  Window.destroy()
end

Window.load()

Event.Logic.Subscribe(EVENT, function()
  if not Player.IsAvailable() then return end
  local news = Scanner.tick()
  ticks = ticks + 1
  if ticks % 10 == 0 then
    Window.followJourney()
  end
  if news then Window.announce(Scanner.takeFresh()) end
  if news or ticks % 50 == 0 then Window.refresh() end
end)

-- another account may be next
Event.GameStateChanged.Subscribe(EVENT, function()
  if Player.IsAvailable() then return end
  Scanner.reset()
  Saved.forget()
  Ticks.forget()
  Arrow.set(nil)
end)

-- the plugin's own page in the ribbon
Event.ContentLayerReady.Subscribe(EVENT, function(event)
  local button = ui.Button.new(event.component)
  button:SetPos(12, 12)
  button:SetSize(-24, 30, 1)
  button.stylesheetID, button.label = id.StyleSheet.BUTTON_DEFAULT, "Open Cape Helper"
  button:Subscribe(ui.Hook.ONBUTTONPRESSED, function() Window.toggle() end)
end)

log("[cape-helper] 0.13.0 loaded")
