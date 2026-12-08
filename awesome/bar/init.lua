local sys = require("bar.sys")
local oth = require("bar.oth")

local sys = wibox.widget {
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
    bottom = dpi(10),
    top = dpi(10),
    widget = wibox.container.margin
  },
  shape = help.rrect(beautiful.br),
  bg = beautiful.bg2,
  widget = wibox.container.background,
}

local opt = wibox.widget {
  {
    oth.scr,
    -- oth.col,
    spacing = dpi(10),
    layout = wibox.layout.fixed.horizontal,
  },
  shape = help.rrect(beautiful.br),
  bg = beautiful.bg,
  widget = wibox.container.background,
}

sys:buttons(gears.table.join(
  awful.button({}, 1, function ()
    dashboard.toggle()
  end)
))

require('wid.hover')(sys)

awful.screen.connect_for_each_screen(function(s)
  local wibar = awful.wibar({
    position = "top",
    bg = beautiful.bg,
    fg = beautiful.pri,
    height = dpi(50),
    screen = s
  })

  s.mywibox = wibar

  wibar:setup {
    layout = wibox.layout.align.horizontal,
    { -- Left: buscador
      oth.search,
      left = dpi(5),
      right = dpi(5),
      top = dpi(10),
      bottom = dpi(10),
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
        widget = wibox.container.background
      },
      top = dpi(5),
      bottom = dpi(5),
      left = dpi(5),
      right = dpi(5),
      widget = wibox.container.margin,
    },
    { -- Right: captura + indicadores + hora
      {
        opt,
        sys,
        spacing = dpi(10),
        layout = wibox.layout.fixed.horizontal,
      },
      top = dpi(5),
      left = dpi(5),
      right = dpi(5),
      bottom = dpi(5),
      widget = wibox.container.margin,
    },
  }
end)
