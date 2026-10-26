local M = {}

function M.template(c, variant)
  local a = c.ansi
  return string.format(
    [[; Vitesse %s for Foot
[colors]
foreground=%s
background=%s
selection-foreground=%s
selection-background=%s
cursor=%s
cursor-color=%s

[colors.normal]
black=%s
red=%s
green=%s
yellow=%s
blue=%s
magenta=%s
cyan=%s
white=%s

[colors.bright]
black=%s
red=%s
green=%s
yellow=%s
blue=%s
magenta=%s
cyan=%s
white=%s
]],
    variant,
    c.mainText,
    c.editorBackground,
    c.mainText,
    c.selectionBackground,
    c.mainText,
    c.editorBackground,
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
