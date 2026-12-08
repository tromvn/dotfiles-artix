local sys = require("bar.sys")
local oth = require("bar.oth")

-- Altura común de todos los "chips" de la wibar (buscador, captura,
-- indicadores y reloj). Todo se centra verticalmente dentro de la barra.
local CHIP = oth.chip

-- Indicadores (wifi / bluetooth / volumen) + reloj
local indicators = wibox.widget {
  {
    {
      {
        sys.net,
        sys.blu,
        sys.vol,
        spacing = dpi(20),
        layout = wibox.layout.fixed.horizontal,
      },
      oth.sep,
      sys.clock,
      layout = wibox.layout.fixed.horizontal,
    },
    left = dpi(2),
    right = dpi(2),
    widget = wibox.container.margin,
  },
  shape = help.rrect(beautiful.br),
  bg = beautiful.bg2,
  forced_height = CHIP,
  widget = wibox.container.background,
}

-- Botón de captura
local opt = wibox.widget {
  {
    oth.scr,
    spacing = dpi(10),
    layout = wibox.layout.fixed.horizontal,
  },
  shape = help.rrect(beautiful.br),
  bg = beautiful.bg,
  widget = wibox.container.background,
}

indicators:buttons(gears.table.join(
  awful.button({}, 1, function ()
    dashboard.toggle()
  end)
))

require('wid.hover')(indicators)

awful.screen.connect_for_each_screen(function(s)
  local wibar = awful.wibar({
    position = "top",
    bg = beautiful.bg,
    fg = beautiful.pri,
    height = dpi(40),
    screen = s
  })

  s.mywibox = wibar

  wibar:setup {
    layout = wibox.layout.align.horizontal,
    { -- Left: buscador
      {
        oth.search,
        halign = "left",
        valign = "center",
        widget = wibox.container.place,
      },
      left = dpi(5),
      right = dpi(5),
      widget = wibox.container.margin,
    },
    { -- Middle: tag activa + aplicaciones
      {
        {
          require('bar.tag')(s),
          require('bar.task')(s),
          spacing = dpi(5),
          layout = wibox.layout.fixed.horizontal,
        },
        bg = beautiful.bg2,
        shape = help.rrect(beautiful.br),
        forced_height = CHIP,
        widget = wibox.container.background,
      },
      halign = "center",
      valign = "center",
      widget = wibox.container.place,
    },
    { -- Right: captura + indicadores + hora
      {
        {
          opt,
          indicators,
          spacing = dpi(10),
          layout = wibox.layout.fixed.horizontal,
        },
        halign = "right",
        valign = "center",
        widget = wibox.container.place,
      },
      left = dpi(5),
      right = dpi(5),
      widget = wibox.container.margin,
    },
  }
end)
