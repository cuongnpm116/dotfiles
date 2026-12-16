hl.monitor {
  output = '',
  mode = 'preferred',
  position = 'auto',
  scale = '1',
}

hl.monitor {
  output = 'HDMI-A-1',
  disabled = true,
}

hl.env('XCURSOR_SIZE', '24')
hl.env('HYPRCURSOR_SIZE', '24')
hl.env('QT_QPA_PLATFORMTHEME', 'qt6ct')

hl.permission('/usr/(bin|local/bin)/grim', 'screencopy', 'allow')
hl.permission(
  '/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland',
  'screencopy',
  'allow'
)
hl.permission('/usr/(bin|local/bin)/hyprpm', 'plugin', 'allow')

hl.config {
  general = {
    gaps_in = 0,
    gaps_out = 0,

    border_size = 2,

    col = {
      active_border = {
        colors = { 'rgba(33ccffee)', 'rgba(00ff99ee)' },
        angle = 45,
      },
      inactive_border = 'rgba(595959aa)',
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    allow_tearing = false,

    layout = 'dwindle',
  },

  decoration = {
    rounding = 0,
    rounding_power = 2,

    -- Change transparency of focused and unfocused windows
    active_opacity = 1.0,
    inactive_opacity = 1.0,

    shadow = {
      enabled = false,
      range = 4,
      render_power = 3,
      color = 0xee1a1a1a,
    },

    blur = {
      enabled = false,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = false,
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
    enforce_permissions = true,
  },
  misc = {
    force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
    disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
    disable_splash_rendering = true,
  },
  input = {
    kb_layout = 'us',
    kb_variant = '',
    kb_model = '',
    kb_options = 'caps:swapescape',
    kb_rules = '',

    follow_mouse = 1,

    sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

    touchpad = {
      natural_scroll = false,
    },
  },
  dwindle = {
    preserve_split = true, -- You probably want this
  },
  master = {
    new_status = 'master',
  },
  scrolling = {
    fullscreen_on_one_column = true,
  },
  layers = {
    allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
  },
}

local suppressMaximizeRule = hl.window_rule {
  -- Ignore maximize requests from all apps. You'll probably like this.
  name = 'suppress-maximize-events',
  match = { class = '.*' },

  suppress_event = 'maximize',
}
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule {
  -- Fix some dragging issues with XWayland
  name = 'fix-xwayland-drags',
  match = {
    class = '^$',
    title = '^$',
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },

  no_focus = true,
}

-- Hyprland-run windowrule
hl.window_rule {
  name = 'move-hyprland-run',
  match = { class = 'hyprland-run' },

  move = '20 monitor_h-120',
  float = true,
}

hl.window_rule {
  match = {
    workspace = 'w[t1]',
  },
  border_size = 0,
}
