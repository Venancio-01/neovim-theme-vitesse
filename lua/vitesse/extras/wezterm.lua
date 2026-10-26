local M = {}

function M.template(c, variant)
  local a = c.ansi
  return string.format(
    [[# Vitesse %s for WezTerm
[colors]
foreground = "%s"
background = "%s"
cursor_fg = "%s"
cursor_bg = "%s"
cursor_border = "%s"
selection_fg = "%s"
selection_bg = "%s"

[colors.ansi]
"%s", "%s", "%s", "%s", "%s", "%s", "%s", "%s"

[colors.brights]
"%s", "%s", "%s", "%s", "%s", "%s", "%s", "%s"
]],
    variant,
    c.mainText,
    c.editorBackground,
    c.editorBackground,
    c.mainText,
    c.mainText,
    c.mainText,
    c.selectionBackground,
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
