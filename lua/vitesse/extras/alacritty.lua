local M = {}

function M.template(c, variant)
  local a = c.ansi
  return string.format(
    [[# Vitesse %s for Alacritty
[colors.primary]
background = "%s"
foreground = "%s"

[colors.cursor]
text = "%s"
cursor = "%s"

[colors.normal]
black = "%s"
red = "%s"
green = "%s"
yellow = "%s"
blue = "%s"
magenta = "%s"
cyan = "%s"
white = "%s"

[colors.bright]
black = "%s"
red = "%s"
green = "%s"
yellow = "%s"
blue = "%s"
magenta = "%s"
cyan = "%s"
white = "%s"
]],
    variant,
    c.editorBackground,
    c.mainText,
    c.editorBackground,
    c.mainText,
    a.black,
    a.red,
    a.green,
    a.yellow,
    a.blue,
    a.magenta,
    a.cyan,
    a.white,
    a.brightBlack,
    a.brightRed,
    a.brightGreen,
    a.brightYellow,
    a.brightBlue,
    a.brightMagenta,
    a.brightCyan,
    a.brightWhite
  )
end

return M
