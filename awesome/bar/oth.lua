local btn = require('wid.btn')
local M = {}

-- Altura común de todos los "chips" de la wibar (buscador, captura,
-- indicadores y reloj). Todo se centra verticalmente dentro de la barra.
M.chip = dpi(30)

-- Separator
M.sep = wibox.widget {
  {
    forced_width = dpi(2),
    forced_height = dpi(M.chip - 14),
    shape = gears.shape.line,
    widget = wibox.widget.separator
  },
  top = dpi(7),
  left = dpi(5),
  right = dpi(5),
  bottom = dpi(7),
  widget = wibox.container.margin
}

local c = function (a) return function() awful.spawn.with_shell(a) end end

M.search = btn('', c'rofi -show drun', _, _, 10, M.chip)

-- local col = function()
--   return awful.spawn.easy_async_with_shell('. ~/usr/local/bin/pluck', function (out)
--     naughty.notify({ title=out, icon='/tmp/image.png' })
--   end)
-- end

-- M.col = btn('', c'sleep 0.1s; /usr/local/bin/pluck', _, _, 10)
M.scr = btn('', c'maim -s -m 10 -f png | satty --filename=-', _, _, 10, M.chip)

return M
