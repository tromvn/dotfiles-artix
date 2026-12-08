-- `h` (opcional) fija la altura del botón. Sin él, el botón usa el margen
-- `a` por los cuatro lados y crece con el icono.
return function(on, cmd_on, off, cmd_off, a, h)
  a = a or 15

  local inner = {
    {
      id = "wid",
      widget = wibox.widget.textbox,
      font = beautiful.icofont,
      markup = on,
      halign = "center",
      valign = "center",
    },
    widget = wibox.container.margin,
  }

  if h then
    -- Altura fija: el margen sólo aporta el relleno horizontal y el
    -- glifo se centra verticalmente dentro del botón.
    inner.left = dpi(a)
    inner.right = dpi(a)
  else
    inner.margins = dpi(a)
  end

  local wid = wibox.widget {
    inner,
    fg = beautiful.pri,
    bg = (beautiful.fg or beautiful.fg_normal)..'0d',
    shape = help.rrect(beautiful.br),
    forced_height = h,
    widget = wibox.container.background,
  }

  wid:connect_signal('mouse::enter', function ()
    wid.bg = (beautiful.fg or beautiful.fg_normal)..'1a'
  end)

  wid:connect_signal('mouse::leave', function ()
    wid.bg = (beautiful.fg or beautiful.fg_normal)..'0d'
  end)

  if off ~= nil then
    local status = true

    local update = function (is_on)
      if is_on then
        wid:get_children_by_id("wid")[1].markup = on
        wid.fg = beautiful.pri
        status = true
      else
        wid:get_children_by_id("wid")[1].markup = off
        wid.fg = beautiful.fg2 or beautiful.fg_normal
        status = false
      end
    end

    wid:buttons(gears.table.join(
      awful.button({}, 1, function()
        if status then
          cmd_off()
        else
          cmd_on()
        end
        status = not status
        update(status)
      end)
    ))

    return wid, update
  else
    wid:buttons(gears.table.join(
      awful.button({}, 1, function()
        cmd_on()
      end)
    ))

    return wid
  end
end

