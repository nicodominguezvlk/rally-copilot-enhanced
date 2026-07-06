---@alias RouteItemHint 
---| `RouteItemHint.Cut`
---| `RouteItemHint.DoNotCut`
---| `RouteItemHint.Slow`
---| `RouteItemHint.Care`
---| `RouteItemHint.Short`
---| `RouteItemHint.Long`
---| `RouteItemHint.VeryLong`
---| `RouteItemHint.VeryVeryLong`
---| `RouteItemHint.Tightens`
---| `RouteItemHint.Opens`
---| `RouteItemHint.Over`
---| `RouteItemHint.Line`
---| `RouteItemHint.Tidy`
---| `RouteItemHint.Ruts`
---| `RouteItemHint.KeepIn`
---| `RouteItemHint.KeepOut`
---| `RouteItemHint.KeepLeft`
---| `RouteItemHint.KeepRight`
---| `RouteItemHint.KeepMiddle`
---| `RouteItemHint.Into`
---| `RouteItemHint.AndImmediate`
---| `RouteItemHint.TightensInto`
---| `RouteItemHint.OpensAndTightensInto`
---| `RouteItemHint.Continues`
---| `RouteItemHint.BadCamber`
---| `RouteItemHint.Deceptive`
---| `RouteItemHint.Downhill`
---| `RouteItemHint.Unseen`
---| `RouteItemHint.Early`
---| `RouteItemHint.Late`
---| `RouteItemHint.Maybe`

local RouteItemHint = const({
  Cut = 1, ---@type RouteItemHint
  DoNotCut = 2, ---@type RouteItemHint
  Slow = 3, ---@type RouteItemHint
  Care = 4, ---@type RouteItemHint
  Short = 5, ---@type RouteItemHint
  Long = 6, ---@type RouteItemHint
  VeryLong = 7, ---@type RouteItemHint
  VeryVeryLong = 8, ---@type RouteItemHint
  Tightens = 9, ---@type RouteItemHint
  Opens = 10, ---@type RouteItemHint
  Over = 11, ---@type RouteItemHint
  Line = 12, ---@type RouteItemHint
  Tidy = 13, ---@type RouteItemHint
  Ruts = 14, ---@type RouteItemHint
  KeepIn = 15, ---@type RouteItemHint
  KeepOut = 16, ---@type RouteItemHint
  KeepLeft = 17, ---@type RouteItemHint
  KeepRight = 18, ---@type RouteItemHint
  KeepMiddle = 19, ---@type RouteItemHint
  Into = 20, ---@type RouteItemHint
  AndImmediate = 21, ---@type RouteItemHint
  TightensInto = 22, ---@type RouteItemHint
  OpensAndTightensInto = 23, ---@type RouteItemHint
  Continues = 24, ---@type RouteItemHint
  BadCamber = 25, ---@type RouteItemHint
  Deceptive = 26, ---@type RouteItemHint
  Downhill = 27, ---@type RouteItemHint
  Unseen = 28, ---@type RouteItemHint
  Early = 29, ---@type RouteItemHint
  Late = 30, ---@type RouteItemHint
  Maybe = 31, ---@type RouteItemHint
})

local hintNames = {
  'Cut',
  'Dont cut',
  'Slow',
  'Care',
  'Short',
  'Long',
  'Very long',
  'Very very long',
  'Tightens',
  'Opens',
  'Over',
  'Line',
  'Tidy',
  'Ruts',
  'Keep in',
  'Keep out',
  'Keep left',
  'Keep right',
  'Keep middle',
  'Into',
  'And immediate',
  'Tightens into',
  'Opens and tightens into',
  'Continues',
  'Bad camber',
  'Deceptive',
  'Downhill',
  'Unseen',
  'Early',
  'Late',
  'Maybe',
}

local hintIcons = {
  'hint-cut',
  'hint-do-not-cut',
  'hint-caution',
  'hint-caution',
  'none',
  'hint-long',
  'hint-very-long',
  'hint-very-long',
  'hint-tightnens',
  'hint-open',
  'hint-caution',
  'hint-caution',
  'hint-caution',
  'hint-caution',
  'hint-cut',
  'hint-do-not-cut',
  'type-keep-left',
  'type-keep-right',
  'hint-caution',
  'hint-caution',
  'hint-caution',
  'hint-tightnens',
  'hint-tightnens',
  'hint-long',
  'hint-caution',
  'hint-caution',
  'hint-caution',
  'hint-caution',
  'hint-caution',
  'hint-tightnens',
  'none',
}

---@return table<RouteItemHint, string>
function RouteItemHint.names()
  return hintNames
end

---@param type RouteItemHint
---@return string
function RouteItemHint.name(type)
  return hintNames[type] or 'Unknown'
end

---@param type RouteItemHint
---@return string
function RouteItemHint.icon(type)
  local iconName = hintIcons[type] or 'hint-caution'
  if iconName == 'none' then
    return 'color::#00000000'
  end
  return 'res/icons/%s.png' % iconName
end

---@param hints RouteItemHint[]
---@param hint RouteItemHint
function RouteItemHint.addHint(hints, hint)
  if table.contains(hints, hint) then
    return
  end
  if hint == RouteItemHint.Tightens then
    table.removeItem(hints, RouteItemHint.Opens)
  end
  if hint == RouteItemHint.Opens then
    table.removeItem(hints, RouteItemHint.Tightens)
  end
  if hint == RouteItemHint.Cut then
    table.removeItem(hints, RouteItemHint.DoNotCut)
  end
  if hint == RouteItemHint.DoNotCut then
    table.removeItem(hints, RouteItemHint.Cut)
  end
  if hint == RouteItemHint.Long then
    table.removeItem(hints, RouteItemHint.VeryLong)
    table.removeItem(hints, RouteItemHint.VeryVeryLong)
  end
  if hint == RouteItemHint.VeryLong then
    table.removeItem(hints, RouteItemHint.Long)
    table.removeItem(hints, RouteItemHint.VeryVeryLong)
  end
  if hint == RouteItemHint.VeryVeryLong then
    table.removeItem(hints, RouteItemHint.Long)
    table.removeItem(hints, RouteItemHint.VeryLong)
  end
  if hint == RouteItemHint.KeepLeft then
    table.removeItem(hints, RouteItemHint.KeepRight)
  end
  if hint == RouteItemHint.KeepRight then
    table.removeItem(hints, RouteItemHint.KeepLeft)
  end
  table.insert(hints, hint)
  table.sort(hints, function (a, b) return a > b end)
end

return RouteItemHint