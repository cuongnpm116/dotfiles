local mainMod = 'super'

hl.bind(mainMod .. ' + return', hl.dsp.exec_cmd 'kitty')

hl.bind(mainMod .. ' + c', hl.dsp.window.close())

hl.bind(
  mainMod .. ' + shift + m',
  hl.dsp.exec_cmd "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
)

hl.bind(
  mainMod .. ' + v',
  hl.dsp.exec_cmd 'cliphist list | wofi -S dmenu | cliphist decode | wl-copy'
)

hl.bind(
  mainMod .. ' + shift + s',
  hl.dsp.exec_cmd 'grim -g "$(slurp)" ~/Pictures/Screenshots/$(date +\'%Y-%m-%d_%H-%M-%S\').png'
)

hl.bind(mainMod .. ' + shift + f', hl.dsp.window.float { action = 'toggle' })
hl.bind(mainMod .. ' + r', hl.dsp.exec_cmd 'wofi')
hl.bind(mainMod .. ' + p', hl.dsp.window.pseudo())

hl.bind(mainMod .. ' + h', hl.dsp.focus { direction = 'left' })
hl.bind(mainMod .. ' + l', hl.dsp.focus { direction = 'right' })
hl.bind(mainMod .. ' + k', hl.dsp.focus { direction = 'up' })
hl.bind(mainMod .. ' + j', hl.dsp.focus { direction = 'down' })

hl.bind(mainMod .. ' + shift + h', hl.dsp.window.move { direction = 'left' })
hl.bind(mainMod .. ' + shift + l', hl.dsp.window.move { direction = 'right' })
hl.bind(mainMod .. ' + shift + k', hl.dsp.window.move { direction = 'up' })
hl.bind(mainMod .. ' + shift + j', hl.dsp.window.move { direction = 'down' })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. ' + ' .. key, hl.dsp.focus { workspace = i })
  hl.bind(mainMod .. ' + shift + ' .. key, hl.dsp.window.move { workspace = i })
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. ' + mouse:272', hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. ' + mouse:273', hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
  'XF86AudioRaiseVolume',
  hl.dsp.exec_cmd 'wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+',
  { locked = true, repeating = true }
)
hl.bind(
  'XF86AudioLowerVolume',
  hl.dsp.exec_cmd 'wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-',
  { locked = true, repeating = true }
)
hl.bind(
  'XF86AudioMute',
  hl.dsp.exec_cmd 'wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle',
  { locked = true, repeating = true }
)
hl.bind(
  'XF86AudioMicMute',
  hl.dsp.exec_cmd 'wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle',
  { locked = true, repeating = true }
)
hl.bind(
  'XF86MonBrightnessUp',
  hl.dsp.exec_cmd 'brightnessctl -e4 -n2 set 5%+',
  { locked = true, repeating = true }
)
hl.bind(
  'XF86MonBrightnessDown',
  hl.dsp.exec_cmd 'brightnessctl -e4 -n2 set 5%-',
  { locked = true, repeating = true }
)

-- Requires playerctl
hl.bind('XF86AudioNext', hl.dsp.exec_cmd 'playerctl next', { locked = true })
hl.bind(
  'XF86AudioPause',
  hl.dsp.exec_cmd 'playerctl play-pause',
  { locked = true }
)
hl.bind(
  'XF86AudioPlay',
  hl.dsp.exec_cmd 'playerctl play-pause',
  { locked = true }
)
hl.bind(
  'XF86AudioPrev',
  hl.dsp.exec_cmd 'playerctl previous',
  { locked = true }
)
