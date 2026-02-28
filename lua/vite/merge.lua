local ok, colortweak = pcall(require, "colortweak.color")

local function resolve(default, override)
  if override == nil then return default end
  if type(override) == "string" then return override end
  if type(override) == "table" and ok then return colortweak.transform(default, override) end
  return default
end

-- Wrap a palette so user overrides shadow defaults via __index
local function overlay(base, overrides)
  if not overrides then return base end
  local proxy = {}
  for group, colors in pairs(base) do
    if type(colors) == "table" then
      proxy[group] = setmetatable(overrides[group] or {}, {
        __index = function(_, k)
          local ov = overrides[group] and overrides[group][k]
          return resolve(colors[k], ov)
        end,
      })
    end
  end
  return proxy
end

-- Flatten a (possibly proxied) palette into the flat color table
return function(palette, overrides)
  local p = overlay(palette, overrides)
  return {
    bg0 = p.bg.darkest,
    bg1 = p.bg.normal,
    bg2 = p.bg.highlight,
    bg3 = p.bg.visual,
    fg0 = p.dimmed.fg,
    fg1 = p.neutral.fg,
    fg2 = p.highlight.fg,
    green = p.highlight.green,
    green_light = p.highlight.green_light,
    green_muted = p.dimmed.green,
    green_dark = p.dimmed.green_dark,
    teal = p.dimmed.teal,
    teal_dark = p.highlight.teal,
    purple = p.dimmed.purple,
    blue = p.highlight.blue,
    amber = p.dimmed.amber,
    yellow = p.dimmed.yellow,
    yellow_bright = p.highlight.yellow,
    yellow_muted = p.dimmed.yellow_muted,
    dark_muted = p.dimmed.dark_muted,
    line_nr = p.neutral.line_nr,
    cursor_line = p.bg.cursor_line,
    border = p.bg.border,
    gray = p.neutral.gray,
    gray_dim = p.neutral.gray_dim,
    purple_deep = p.highlight.purple_deep,
  }
end
