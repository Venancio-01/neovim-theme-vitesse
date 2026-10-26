local M = {}

function M.template(c, variant)
  local a = c.ansi
  return string.format(
    [[{
  "name": "Vitesse %s",
  "background": "%s",
  "foreground": "%s",
  "cursorColor": "%s",
  "selectionBackground": "%s",
  "black": "%s",
  "red": "%s",
  "green": "%s",
  "yellow": "%s",
  "blue": "%s",
  "purple": "%s",
  "cyan": "%s",
  "white": "%s",
  "brightBlack": "%s",
  "brightRed": "%s",
  "brightGreen": "%s",
  "brightYellow": "%s",
  "brightBlue": "%s",
  "brightPurple": "%s",
  "brightCyan": "%s",
  "brightWhite": "%s"
}]],
    variant,
    c.editorBackground,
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
