-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on('hyprland.start', function()
  hl.exec_cmd('kitty', { workspace = '1 silent' })
  hl.exec_cmd('firefox', { workspace = '2 silent' })
  hl.exec_cmd 'wl-paste --type text --watch cliphist store'
  hl.exec_cmd 'wl-paste --type image --watch cliphist store'
  hl.exec_cmd 'hyprsunset -t 4500'
end)
