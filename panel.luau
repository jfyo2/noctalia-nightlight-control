-- (c) jfyo2 2026. Licensed under the MIT License.
local state = noctalia.nightlight.state()
local enabled = state.enabled
local forced = state.force
local temperature = state.currentTemperature
local isOpen = false


local function getIcon()
  if forced then return "moon-stars" end
  if not enabled then return "moon-off" end
  return "moon"
end

local function getText()
  if forced then return "Always On" end
  if not enabled then return "Disabled" end
  return "Running"
end

local function getTemperatureDisplay()
  if temperature == -1 then return "NA" end
  return temperature .. " K"
end

local function render()
  local activeText = getText()
  local activeIcon = getIcon()
  local tempDisplay = getTemperatureDisplay()

  panel.render(ui.column({ gap = 12, padding = 16 }, {
    ui.row({ align = "center" }, {
      ui.label({ text = "Night Light Control", fontSize = 18, fontWeight = "bold", color = "primary", flexGrow = 1 }),
      ui.button({ glyph = "close", variant = "ghost", onClick = "onCloseClicked" }),
    }),
    ui.button({ text = activeText, glyph = activeIcon, variant = "primary", value = state.enabled, onClick = "toggleNightlight",
    onRightClick = "toggleForceNightlight"}),
    ui.separator({}),
    ui.label( { text = "Temperature" } ),
    ui.row({ align = "center", justify = "space_between" }, {
      ui.slider({ min = 1500, max = 8000, step = 100, value = temperature, onChange = "onSlider" }),
      --ui.label({ text = enabled and "Feature: on" or "Feature: off" }),
      ui.label({ text = tempDisplay }),
      ui.button( { glyph = "refresh", onClick = "resetTemperature" })
    }), 
  }))
end


noctalia.setUpdateInterval(500)
function update()
  state = noctalia.nightlight.state()
  enabled = state.enabled
  forced = state.force
  temperature = state.currentTemperature
  if isOpen then render() end 
end


function onOpen(context)
  isOpen = true
  update()
  --render()
end

function onClose()
  isOpen = false
end

-- just like the button in the official panel, 
-- pressing left click when "always on" goes to "running"
-- then left click when "running" goes to "disabled"
-- to go from disabled to running, left click, disabled to always on, right click
function toggleNightlight(value)
  if (forced == true) then
    noctalia.nightlight.setForce(false)
    noctalia.nightlight.setEnabled(true)
    enabled = true
    forced = false
  else
    noctalia.nightlight.toggle()
    enabled = (not enabled)
  end
    --resetTemperature()
    --onSlider(temperature)
  render()
end

function toggleForceNightlight(value)
  noctalia.nightlight.toggleForce()
  forced = (not forced)
  render()
end

function onSlider(value)
  if (not enabled) and (not forced) then
    noctalia.nightlight.setEnabled(true)
  end
  enabled = true
  temperature = math.floor(tonumber(value) or temperature)
  noctalia.nightlight.setTemperature(temperature)
  --onClose()
  --onOpen()
  render()
end

function resetTemperature()
  temperature = 6500
  noctalia.nightlight.setTemperature(6500)
  --onSlider(6500)
  render()
end

function onCloseClicked()
  panel.close()
end


