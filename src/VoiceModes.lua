local VoiceMode = require('src/VoiceMode')
local RouteItemType = require('src/RouteItemType')
local RouteItemHint = require('src/RouteItemHint')

local VoiceModes = {}

do
  local numHelpers = 2
  local numTurns = numHelpers + 46
  local numStraights = numTurns + 10
  local numHints = numStraights + 31
  local numMiscs = numHints + 22
  local numSurfaces = numMiscs + 7
  local numExtras = numSurfaces + 6

  VoiceModes.merged = VoiceMode({
    'Helper/And',
    'Helper/On',

    'Left/Flat',
    'Left/Six plus',
    'Left/Six',
    'Left/Six minus',
    'Left/Five plus',
    'Left/Five',
    'Left/Five minus',
    'Left/Four plus',
    'Left/Four',
    'Left/Four minus',
    'Left/Three plus',
    'Left/Three',
    'Left/Three minus',
    'Left/Two plus',
    'Left/Two',
    'Left/Two minus',
    'Left/One plus',
    'Left/One',
    'Left/One minus',
    'Left/Open hairpin',
    'Left/Hairpin',
    'Left/Closed hairpin',
    'Left/Very closed hairpin',

    'Right/Flat',
    'Right/Six plus',
    'Right/Six',
    'Right/Six minus',
    'Right/Five plus',
    'Right/Five',
    'Right/Five minus',
    'Right/Four plus',
    'Right/Four',
    'Right/Four minus',
    'Right/Three plus',
    'Right/Three',
    'Right/Three minus',
    'Right/Two plus',
    'Right/Two',
    'Right/Two minus',
    'Right/One plus',
    'Right/One',
    'Right/One minus',
    'Right/Open hairpin',
    'Right/Hairpin',
    'Right/Closed hairpin',
    'Right/Very closed hairpin',

    'Straight/20 m',
    'Straight/30 m',
    'Straight/40 m',
    'Straight/50 m',
    'Straight/70 m',
    'Straight/100 m',
    'Straight/200 m',
    'Straight/300 m',
    'Straight/400 m',
    'Straight/500 m',

    'Hints/Cut',
    'Hints/Do not cut',
    'Hints/Slow',
    'Hints/Care',
    'Hints/Short',
    'Hints/Long',
    'Hints/Very long',
    'Hints/Very very long',
    'Hints/Tightens',
    'Hints/Open',
    'Hints/Over',
    'Hints/Line',
    'Hints/Tidy',
    'Hints/Ruts',
    'Hints/Keep in',
    'Hints/Keep out',
    'Hints/Keep left',
    'Hints/Keep right',
    'Hints/Keep middle',
    'Hints/Into',
    'Hints/And immediate',
    'Hints/Tightens into',
    'Hints/Opens and tightens into',
    'Hints/Continues',
    'Hints/Bad camber',
    'Hints/Deceptive',
    'Hints/Downhill',
    'Hints/Unseen',
    'Hints/Early',
    'Hints/Late',
    'Hints/Maybe',

    'Miscellaneous/Big jump',
    'Miscellaneous/Jump',
    'Miscellaneous/Overcrest',
    'Miscellaneous/Bumps',
    'Miscellaneous/Narrows',
    'Miscellaneous/Over bridge',
    'Miscellaneous/Closed chicane right entry',
    'Miscellaneous/Closed chicane left entry',
    'Miscellaneous/Chicane right entry',
    'Miscellaneous/Chicane left entry',
    'Miscellaneous/Fast chicane right entry',
    'Miscellaneous/Fast chicane left entry',
    'Miscellaneous/Long chicane right entry',
    'Miscellaneous/Long chicane left entry',
    'Miscellaneous/Water splash',
    'Miscellaneous/Dip',
    'Miscellaneous/Break',
    'Miscellaneous/Obstacle outside',
    'Miscellaneous/Obstacle inside',
    'Miscellaneous/Caution',
    'Miscellaneous/Double caution',
    'Miscellaneous/Triple caution',

    'On/Tarmac',
    'On/Gravel',
    'On/Sand',
    'On/Asphalt',
    'On/Mud',
    'On/Rough',
    'On/Slippery',

    'Extras/Finish',
    'Extras/Get ready',
    'Extras/Three',
    'Extras/Two',
    'Extras/One',
    'Extras/Go',
  }, function (type, modifier, hints, tags, continuation)
    if type == RouteItemType.Extra then
      return {numSurfaces + modifier}
    end
    local ret = nil
    if type == RouteItemType.TurnLeft then
      if modifier == 8 then ret = {numHelpers + 1}
      elseif modifier == 17 then ret = {numHelpers + 2}
      elseif modifier == 6 then ret = {numHelpers + 3}
      elseif modifier == 23 then ret = {numHelpers + 4}
      elseif modifier == 16 then ret = {numHelpers + 5}
      elseif modifier == 5 then ret = {numHelpers + 6}
      elseif modifier == 22 then ret = {numHelpers + 7}
      elseif modifier == 15 then ret = {numHelpers + 8}
      elseif modifier == 4 then ret = {numHelpers + 9}
      elseif modifier == 21 then ret = {numHelpers + 10}
      elseif modifier == 14 then ret = {numHelpers + 11}
      elseif modifier == 3 then ret = {numHelpers + 12}
      elseif modifier == 20 then ret = {numHelpers + 13}
      elseif modifier == 13 then ret = {numHelpers + 14}
      elseif modifier == 2 then ret = {numHelpers + 15}
      elseif modifier == 19 then ret = {numHelpers + 16}
      elseif modifier == 12 then ret = {numHelpers + 17}
      elseif modifier == 7 then ret = {numHelpers + 18}
      elseif modifier == 18 then ret = {numHelpers + 19}
      elseif modifier == 9 then ret = {numHelpers + 20}
      elseif modifier == 1 then ret = {numHelpers + 21}
      elseif modifier == 10 then ret = {numHelpers + 22}
      elseif modifier == 11 then ret = {numHelpers + 23}
      end
    elseif type == RouteItemType.TurnRight then
      if modifier == 8 then ret = {numHelpers + 23 + 1}
      elseif modifier == 17 then ret = {numHelpers + 23 + 2}
      elseif modifier == 6 then ret = {numHelpers + 23 + 3}
      elseif modifier == 23 then ret = {numHelpers + 23 + 4}
      elseif modifier == 16 then ret = {numHelpers + 23 + 5}
      elseif modifier == 5 then ret = {numHelpers + 23 + 6}
      elseif modifier == 22 then ret = {numHelpers + 23 + 7}
      elseif modifier == 15 then ret = {numHelpers + 23 + 8}
      elseif modifier == 4 then ret = {numHelpers + 23 + 9}
      elseif modifier == 21 then ret = {numHelpers + 23 + 10}
      elseif modifier == 14 then ret = {numHelpers + 23 + 11}
      elseif modifier == 3 then ret = {numHelpers + 23 + 12}
      elseif modifier == 20 then ret = {numHelpers + 23 + 13}
      elseif modifier == 13 then ret = {numHelpers + 23 + 14}
      elseif modifier == 2 then ret = {numHelpers + 23 + 15}
      elseif modifier == 19 then ret = {numHelpers + 23 + 16}
      elseif modifier == 12 then ret = {numHelpers + 23 + 17}
      elseif modifier == 7 then ret = {numHelpers + 23 + 18}
      elseif modifier == 18 then ret = {numHelpers + 23 + 19}
      elseif modifier == 9 then ret = {numHelpers + 23 + 20}
      elseif modifier == 1 then ret = {numHelpers + 23 + 21}
      elseif modifier == 10 then ret = {numHelpers + 23 + 22}
      elseif modifier == 11 then ret = {numHelpers + 23 + 23}
      end
    elseif type == RouteItemType.KeepLeft then
      ret = {numHints + 17}
    elseif type == RouteItemType.KeepRight then
      ret = {numHints + 18}
    elseif type == RouteItemType.Straight then
      ret = {numTurns + modifier}
      continuation = false
    elseif type == RouteItemType.Jump then
      -- Miscellaneous: Big jump=1, Jump=2, Crest/Overcrest=3, Bumps=4, Dip=5
      ret = {numHints + modifier}
    elseif type == RouteItemType.Narrows then
      -- Miscellaneous: Narrows=5, Bridge=6, Water splash=15 (index within Miscs list)
      if modifier == 1 then ret = {numHints + 5}    -- Narrows
      elseif modifier == 2 then ret = {numHints + 6} -- Bridge
      elseif modifier == 3 then ret = {numHints + 15} -- Water splash
      end
    elseif type == RouteItemType.Chicane then
      -- Miscellaneous: Closed chicane right=7, Closed chicane left=8, Chicane right=9, Chicane left=10,
      --                Fast chicane right=11, Fast chicane left=12, Long chicane right=13, Long chicane left=14
      ret = {numHints + 6 + modifier}
    elseif type == RouteItemType.Caution then
      -- Miscellaneous: Break=17, Caution=20, Double caution=21, Triple caution=22
      if modifier == 1 then ret = {numHints + 17}      -- Break
      elseif modifier == 2 then ret = {numHints + 20}  -- Caution
      elseif modifier == 3 then ret = {numHints + 21}  -- Double caution
      elseif modifier == 4 then ret = {numHints + 22}  -- Triple caution
      end
    elseif type == RouteItemType.Obstacle then
      -- Miscellaneous: Obstacle outside=18, Obstacle inside=19
      if modifier == 1 then ret = {numHints + 18}      -- Outside
      elseif modifier == 2 then ret = {numHints + 19}  -- Inside
      end
    elseif type == RouteItemType.SurfaceType then
      ret = {2, numMiscs + modifier}
    end

    if ret and hints then
      for i = 1, #hints do
        table.insert(ret, numStraights + hints[i])
      end
    end

    if continuation and ret then
      table.insert(ret, 1, 1)
    end
    return ret
  end, function (phraseIndex)
    if phraseIndex <= numHelpers then return ui.Icons.Link end
    if phraseIndex <= numTurns then
      local turnIndex = phraseIndex - numHelpers
      if turnIndex <= 23 then
        return RouteItemType.icon(RouteItemType.TurnLeft, turnIndex, nil, true)
      else
        return RouteItemType.icon(RouteItemType.TurnRight, turnIndex - 23, nil, true)
      end
    end
    if phraseIndex <= numStraights then
      return RouteItemType.icon(RouteItemType.Straight, phraseIndex - numTurns, nil, true)
    end
    if phraseIndex <= numHints then
      return RouteItemHint.icon(phraseIndex - numStraights)
    end
    if phraseIndex <= numMiscs then
      local miscIndex = phraseIndex - numHints
      if miscIndex <= 2 then return RouteItemType.icon(RouteItemType.Jump, miscIndex, nil, true) end
      if miscIndex == 3 then return RouteItemType.icon(RouteItemType.Jump, 3, nil, true) end
      if miscIndex == 4 then return RouteItemType.icon(RouteItemType.Jump, 4, nil, true) end
      if miscIndex == 5 then return RouteItemType.icon(RouteItemType.Narrows, 1, nil, true) end
      if miscIndex == 6 then return RouteItemType.icon(RouteItemType.Narrows, 2, nil, true) end
      if miscIndex >= 7 and miscIndex <= 14 then return RouteItemType.icon(RouteItemType.Chicane, miscIndex - 6, nil, true) end
      if miscIndex == 15 then return RouteItemType.icon(RouteItemType.Narrows, 3, nil, true) end
      if miscIndex == 16 then return RouteItemType.icon(RouteItemType.Jump, 5, nil, true) end
      if miscIndex == 17 then return RouteItemType.icon(RouteItemType.Caution, 1, nil, true) end
      if miscIndex == 18 then return RouteItemType.icon(RouteItemType.Obstacle, 1, nil, true) end
      if miscIndex == 19 then return RouteItemType.icon(RouteItemType.Obstacle, 2, nil, true) end
      if miscIndex >= 20 and miscIndex <= 22 then return RouteItemType.icon(RouteItemType.Caution, miscIndex - 18, nil, true) end
      return ui.Icons.Road
    end
    if phraseIndex <= numSurfaces then
      return RouteItemType.icon(RouteItemType.SurfaceType, phraseIndex - numMiscs, nil, true)
    end
    return ui.Icons.Info
  end, function (phraseIndex)
    return phraseIndex <= numSurfaces
  end)

  VoiceModes.separated = VoiceModes.merged
end

return VoiceModes