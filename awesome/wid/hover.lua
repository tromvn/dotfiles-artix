return function (wid)
  wid:connect_signal('mouse::enter', function ()
    wid.bg = (beautiful.fg or beautiful.fg_normal)..'1a'
    wid.background_color = (beautiful.fg or beautiful.fg_normal)..'1a'
  end)

  wid:connect_signal('mouse::leave', function ()
    wid.bg = (beautiful.fg or beautiful.fg_normal)..'0d'
    wid.background_color = (beautiful.fg or beautiful.fg_normal)..'0d'
  end)
end
