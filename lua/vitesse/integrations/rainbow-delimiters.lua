local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  local c = colorscheme
  return {
    RainbowDelimiterRed = { fg = c.syntaxError },
    RainbowDelimiterOrange = { fg = c.warningText },
    RainbowDelimiterYellow = { fg = c.warningEmphasis },
    RainbowDelimiterGreen = { fg = c.syntaxKeyword },
    RainbowDelimiterCyan = { fg = c.syntaxCyan },
    RainbowDelimiterBlue = { fg = c.blue },
    RainbowDelimiterViolet = { fg = c.syntaxMagenta },
  }
end

return M
