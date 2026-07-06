local RouteItemHint = require "src/RouteItemHint"
---@alias RouteItemType 
---| `RouteItemType.TurnLeft` @Param: caution from 1 to 6.
---| `RouteItemType.TurnRight` @Param: caution from 1 to 6.
---| `RouteItemType.KeepLeft` @Param: none.
---| `RouteItemType.KeepRight` @Param: none.
---| `RouteItemType.Straight` @Param: distance, index of one of `knownStraightIntervals`.
---| `RouteItemType.Jump` @Param: type from 1 (big jump) to 5 (dip).
---| `RouteItemType.Narrows` @Param: narrows, bridge, watersplash. 
---| `RouteItemType.SurfaceType` @Param: 1 for tarmac, 2 for gravel, 3 for sand, 4 for asphalt.

local RouteItemType = const({
  TurnLeft = 1, ---@type RouteItemType
  TurnRight = 2, ---@type RouteItemType
  KeepLeft = 3, ---@type RouteItemType
  KeepRight = 4, ---@type RouteItemType
  Straight = 5, ---@type RouteItemType
  Jump = 6, ---@type RouteItemType
  Narrows = 7, ---@type RouteItemType
  SurfaceType = 9, ---@type RouteItemType
  Chicane = 11, ---@type RouteItemType
  Caution = 14, ---@type RouteItemType
  Obstacle = 15, ---@type RouteItemType
  Extra = 100, ---@type RouteItemType
})

local typeNames = {
  {id = 1, name = 'Turn left'},
  {id = 2, name = 'Turn right'},
  {id = 3, name = 'Keep left'},
  {id = 4, name = 'Keep right'},
  {id = 5, name = 'Straight'},
  {id = 14, name = 'Caution'},
  {id = 6, name = 'Jump'},
  {id = 11, name = 'Chicane'},
  {id = 15, name = 'Obstacle'},
  {id = 7, name = 'Narrows'},
  {id = 9, name = 'Surface'},
}

local knownStraightIntervals = {20, 30, 40, 50, 70, 100, 200, 300, 400, 500}
local iconTurnModifiers = {
  {id = 8, name = 'Flat'},
  {id = 17, name = '6+'}, {id = 6, name = '6'}, {id = 23, name = '6-'},
  {id = 16, name = '5+'}, {id = 5, name = '5'}, {id = 22, name = '5-'},
  {id = 15, name = '4+'}, {id = 4, name = '4'}, {id = 21, name = '4-'},
  {id = 14, name = '3+'}, {id = 3, name = '3'}, {id = 20, name = '3-'},
  {id = 13, name = '2+'}, {id = 2, name = '2'}, {id = 19, name = '2-'},
  {id = 12, name = '1+'}, {id = 7, name = '1'}, {id = 18, name = '1-'},
  {id = 9, name = 'Open hairpin'}, {id = 1, name = 'Hairpin'}, {id = 10, name = 'Closed hairpin'}, {id = 11, name = 'Very closed hairpin'},
}
local iconJumpModifiers = {'Big jump', 'Jump', 'Overcrest', 'Bumps', 'Dip'}
local iconSurfaceTypeModifiers = {'Tarmac', 'Gravel', 'Sand', 'Asphalt', 'Mud', 'Rough', 'Slippery'}
local iconChicaneModifiers = {'Closed right entry', 'Closed left entry', 'Right entry', 'Left entry', 'Fast right entry', 'Fast left entry', 'Long right entry', 'Long left entry'}
local iconCautionModifiers = {'Break', 'Caution', 'Double caution', 'Triple caution'}
local iconNarrowsModifiers = {'Narrows', 'Bridge', 'Water splash'}
local iconObstacleModifiers = {'Outside', 'Inside'}
local iconStraightModifiers = table.map(knownStraightIntervals, function (x) return '%.0f m' % x end)
local straightIconsCache = {}
local hintedIconsCache = {}
local iconsCache = {}
local defaultColor = rgb(0.8, 0.8, 0.8)

---@return table<RouteItemType, string>
function RouteItemType.names()
  return typeNames
end

---@param type RouteItemType
---@return string
function RouteItemType.name(type)
  for _, v in ipairs(typeNames) do
    if v.id == type then return v.name end
  end
  return 'Unknown'
end

local colors = {
  [1] = rgb.new('#FF4D00'), -- Hairpin = 2
  [2] = rgb.new('#FF4D00'), -- 2
  [3] = rgb.new('#FF9900'), -- 3
  [4] = rgb.new('#FFE600'), -- 4
  [5] = rgb.new('#99FF00'), -- 5
  [6] = rgb.new('#00FF00'), -- 6
  
  [7] = rgb.new('#E60000'), -- 1
  [8] = rgb.new('#00FF80'), -- Flat
  [9] = rgb.new('#FF6600'), -- Open hairpin = 2 plus
  [10] = rgb.new('#E60000'), -- Closed hairpin = 1
  [11] = rgb.new('#B30000'), -- Very closed hairpin = 1 minus
  
  [12] = rgb.new('#FF1900'), -- 1 plus
  [13] = rgb.new('#FF6600'), -- 2 plus
  [14] = rgb.new('#FFB300'), -- 3 plus
  [15] = rgb.new('#E6FF00'), -- 4 plus
  [16] = rgb.new('#66FF00'), -- 5 plus
  [17] = rgb.new('#00FF40'), -- 6 plus
  
  [18] = rgb.new('#B30000'), -- 1 minus
  [19] = rgb.new('#FF3300'), -- 2 minus
  [20] = rgb.new('#FF8000'), -- 3 minus
  [21] = rgb.new('#FFCC00'), -- 4 minus
  [22] = rgb.new('#CCFF00'), -- 5 minus
  [23] = rgb.new('#33FF00'), -- 6 minus
}

---@param type RouteItemType
---@param modifier integer?
---@param uiMode boolean?
---@return rgb
function RouteItemType.color(type, modifier, uiMode)
  local fallback = uiMode and rgb.colors.white or defaultColor
  if type == RouteItemType.Jump then
    if modifier and modifier <= 3 then return colors[modifier + 2] or fallback end
    return fallback
  end
  if type == RouteItemType.Caution then
    if modifier == 1 then return rgb.new('#E4BA11') end
    if modifier == 2 then return rgb.new('#FF8800') end
    if modifier == 3 then return rgb.new('#FF0000') end
    if modifier == 4 then return rgb.new('#880000') end
  end
  if type == RouteItemType.Narrows then
    if modifier == 1 then return rgb.new('#E4BA11') end
    if modifier == 2 then return fallback end
    if modifier == 3 then return rgb.new('#2080FF') end
  end
  if type == RouteItemType.SurfaceType then
    if modifier == 6 then return rgb.new('#E4BA11') end
    if modifier == 7 then return rgb.new('#FF8800') end
    return fallback
  end
  if type == RouteItemType.Chicane then
    if modifier <= 2 then return rgb.new('#80101D') end
    if modifier <= 4 then return rgb.new('#D7331E') end
    if modifier <= 6 then return rgb.new('#C66117') end
    if modifier <= 8 then return rgb.new('#E4BA11') end
    return fallback
  end
  if type == RouteItemType.Obstacle then
    return rgb.new('#E4BA11')
  end
  if type ~= RouteItemType.TurnLeft and type ~= RouteItemType.TurnRight and type >= 1 then
    return fallback
  end
  return colors[modifier] or fallback
end

---@param type RouteItemType
---@param modifier integer?
---@param hintsCount integer
local function iconTextureBase(type, modifier, hintsCount)
  if type == RouteItemType.Chicane then
    if modifier and modifier % 2 == 1 then
      return 'res/icons/type-keep-right.png'
    else
      return 'res/icons/type-keep-left.png'
    end
  end
  if type == RouteItemType.Obstacle then
    if modifier == 1 then return 'res/icons/hint-cut.png' end
    return 'res/icons/hint-do-not-cut.png'
  end
  if type == RouteItemType.Caution then
    return 'res/icons/hint-caution.png'
  end
  if type == RouteItemType.Narrows then
    if modifier == 2 then return 'res/icons/type-bridge.png' end
    return 'res/icons/type-narrows.png'
  end
  if type == RouteItemType.Jump then
    if modifier == 5 then return 'res/icons/type-dip.png' end
    return 'res/icons/type-jump.png'
  end
  if type < RouteItemType.TurnLeft then
    return 'res/icons/hint-caution.png'
  end
  if type == RouteItemType.TurnLeft then
    if modifier == 1 or (modifier >= 9 and modifier <= 11) then
      return 'res/icons/type-uturn-left.png'
    end
    return 'res/icons/type-turn-left.png'
  end
  if type == RouteItemType.TurnRight then
    if modifier == 1 or (modifier >= 9 and modifier <= 11) then
      return 'res/icons/type-uturn-right.png'
    end
    return 'res/icons/type-turn-right.png'
  end
  if type == RouteItemType.KeepLeft then
    return 'res/icons/type-keep-left.png'
  end
  if type == RouteItemType.KeepRight then
    return 'res/icons/type-keep-right.png'
  end
  if type == RouteItemType.Straight then
    if modifier and knownStraightIntervals[modifier] then
      local key = modifier..';'..hintsCount
      local withInterval = straightIconsCache[key]
      if not withInterval then
        withInterval = ui.ExtraCanvas(256, 4)
        withInterval:update(function ()
          ui.beginMIPBias()
          ui.drawImage('res/icons/type-forward.png', vec2(), vec2(256, 0.67 * 256), vec2(), vec2(1, 0.67), nil)
          ui.endMIPBias(-0.8)
          ui.pushDWriteFont('@System;Weight=Bold')
          ui.dwriteDrawTextClipped('%.0f m' % knownStraightIntervals[modifier], 64, vec2(0, 192), vec2(256, 256), 
            ui.Alignment.Center, ui.Alignment.Center, false, rgbm.colors.black)
          ui.popDWriteFont()
        end)
        straightIconsCache[key] = withInterval
      end
      return withInterval
    end
    return 'res/icons/type-forward.png'
  end
  if type == RouteItemType.SurfaceType then
    return 'res/icons/type-surface.png'
  end
  return 'color::#000000'
end

---@param type RouteItemType
---@param hintsCount integer
local function computeIconOffset(type, modifier, hintsCount)
  if type == RouteItemType.TurnRight and modifier > 1 then
    return 20 + 15 * hintsCount
  end
  if type == RouteItemType.TurnLeft then
    return 10 + 5 * hintsCount
  end
  return 0
end

---@param type RouteItemType
---@param modifier integer?
---@param hints RouteItemHint[]?
---@return ui.ImageSource
function RouteItemType.iconTexture(type, modifier, hints)
  if hints and #hints > 0 then
    local baseIcon = iconTextureBase(type, modifier, #hints)
    local hintsKey = tostring(baseIcon)..'!'..#hints
    local hinted = hintedIconsCache[hintsKey]
    if not hinted then
      hinted = ui.ExtraCanvas(256, 4)
      hinted:update(function ()
        local offset = computeIconOffset(type, modifier, #hints)
        ui.drawImage(baseIcon, vec2(-offset, 0), vec2(256 - offset, 256))
      end)
      hintedIconsCache[hintsKey] = hinted
    end
    return hinted
  end
  return iconTextureBase(type, modifier, 0)
end

---@param type RouteItemType
---@param modifier integer?
---@param hints RouteItemHint[]?
---@return ui.ImageSource
function RouteItemType.iconOverlay(type, modifier, hints)
  if hints and #hints > 0 then
    local baseIcon = iconTextureBase(type, modifier, #hints)
    local hintsKey = tostring(baseIcon)..table.concat(hints, '.')
    local hinted = hintedIconsCache[hintsKey]
    if not hinted then
      hinted = ui.ExtraCanvas(256, 4)
      hinted:update(function ()
        ui.beginMIPBias()
        for i = 1, math.min(#hints, 3) do
          local m, r = vec2(256 * 0.82, 256 * (0.82 - (i - 1) * 0.32)), 0.15 * 256
          if type ~= RouteItemType.TurnLeft and type ~= RouteItemType.TurnRight then
            m.x, m.y = m.y, m.x
          end
          ui.drawCircleFilled(m, r, rgbm.colors.white, 48)
          ui.drawImage(RouteItemHint.icon(hints[i]), m - r, m + r)
        end
        ui.endMIPBias(-0.8)
      end)
      hintedIconsCache[hintsKey] = hinted
    end
    return hinted
  else
    return 'color::#00000000'
  end
end

---@param type RouteItemType
---@param modifier integer?
---@param hints RouteItemHint[]?
---@param uiMode boolean?
---@return ui.ImageSource
function RouteItemType.icon(type, modifier, hints, uiMode)
  if not modifier then
    modifier = -1
  end
  local key = type * 1000 + modifier
  if uiMode then
    key = key + 500
  end
  if hints then
    for i = 1, #hints do
      key = key + bit.lshift(1, hints[i] + 16)
    end
  end
  local ret = iconsCache[key]
  if not ret then
    ret = ui.ExtraCanvas(48, 2)
    ret:updateWithShader({
      blendMode = render.BlendMode.BlendAccurate, 
      textures = {
        txIcon = RouteItemType.iconTexture(type, modifier, hints),
        txOverlay = RouteItemType.iconOverlay(type, modifier, hints)
      },
      values = {
        gColor = modifier < 0 and rgb.colors.white or RouteItemType.color(type, modifier, uiMode),
        gBlackAsTransparent = uiMode == true and 1 or 0
      },
      shader = [[
        float4 main(PS_IN pin) {
          pin.Tex = pin.Tex * 1.4 - 0.2;
          float2 texNrm = pin.Tex * 2 - 1;
          float2 texRem = max(0, abs(texNrm) * 7 - 6);
          if (any(length(texRem) > 3)) discard;
          float4 tx = txIcon.Sample(samLinearBorder0, pin.Tex);
          float4 txOv = txOverlay.SampleBias(samLinearBorder0, pin.Tex * 0.84 + 0.08, -0.5);
          tx = lerp(tx, txOv, txOv.w);
          float4 bg = float4(gColor, 1);
          if (gBlackAsTransparent) bg = float4(bg.rgb, 1 - pow(tx.w, 4));
          else bg.rgb = lerp(bg.rgb, tx.rgb, tx.w);
          return bg;
        }
      ]]
    })
    iconsCache[key] = ret
  end
  return ret
end

---@param distance number
---@return integer?
function RouteItemType.straightDistanceToModifier(distance)
  if distance < 20 then
    return nil
  end
  local candidate, minDifference = -1, math.huge
  for _, g in ipairs(knownStraightIntervals) do
    local difference = math.abs(g - distance)
    if difference < minDifference then
      candidate, minDifference = _, difference
    end
  end
  return candidate
end

---@param type RouteItemType
---@param value integer
---@return integer
function RouteItemType.fitModifier(type, value)
  if type == RouteItemType.TurnLeft or type == RouteItemType.TurnRight then
    return math.clamp(math.round(value), 1, 23)
  elseif type == RouteItemType.Jump then
    return math.clamp(math.round(value), 1, 5)
  elseif type == RouteItemType.SurfaceType then
    return math.clamp(math.round(value), 1, 7)
  elseif type == RouteItemType.Chicane then
    return math.clamp(math.round(value), 1, 8)
  elseif type == RouteItemType.Straight then
    return math.clamp(math.round(value), 1, #knownStraightIntervals)
  elseif type == RouteItemType.Caution then
    return math.clamp(math.round(value), 1, 4)
  elseif type == RouteItemType.Narrows then
    return math.clamp(math.round(value), 1, 3)
  elseif type == RouteItemType.Obstacle then
    return math.clamp(math.round(value), 1, 2)
  else
    return -1
  end
end

---@param type RouteItemType
---@return string?, string[]|table[]?
function RouteItemType.modifiers(type)
  if type == RouteItemType.TurnLeft or type == RouteItemType.TurnRight then
    return 'Caution', iconTurnModifiers
  elseif type == RouteItemType.Jump then
    return 'Type', iconJumpModifiers
  elseif type == RouteItemType.Straight then
    return 'Distance', iconStraightModifiers
  elseif type == RouteItemType.SurfaceType then
    return 'Surface', iconSurfaceTypeModifiers
  elseif type == RouteItemType.Chicane then
    return 'Entry', iconChicaneModifiers
  elseif type == RouteItemType.Caution then
    return 'Caution', iconCautionModifiers
  elseif type == RouteItemType.Narrows then
    return 'Type', iconNarrowsModifiers
  elseif type == RouteItemType.Obstacle then
    return 'Side', iconObstacleModifiers
  else
    return nil
  end
end

return RouteItemType