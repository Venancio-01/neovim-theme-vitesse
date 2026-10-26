local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  local c = colorscheme
  return {
    DropBarCurrentContext = { bg = c.selectionBackground },
    DropBarHover = { bg = c.selectionBackground },
    DropBarFzfMatch = { fg = c.syntaxKeyword, bold = true },
    DropBarIconKindArray = { fg = c.syntaxType },
    DropBarIconKindClass = { fg = c.syntaxClass },
    DropBarIconKindInterface = { fg = c.syntaxInterface },
    DropBarIconKindNamespace = { fg = c.syntaxNamespace },
    DropBarIconKindPackage = { fg = c.syntaxNamespace },
    DropBarIconKindProperty = { fg = c.syntaxProperty },
    DropBarIconKindField = { fg = c.syntaxProperty },
    DropBarIconKindNull = { fg = c.syntaxBuiltin },
    DropBarIconKindFolder = { fg = c.syntaxFunction },
    DropBarIconUISeparator = { fg = c.commentText },
    DropBarIconUISeparatorMenu = { fg = c.commentText },
    DropBarMenuNormalFloat = {
      fg = c.mainText,
      bg = c.floatingWindowBackground,
    },
    DropBarMenuFloatBorder = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    DropBarMenuCurrentContext = { bg = c.menuOptionBackground },
    DropBarMenuHoverEntry = { bg = c.searchBackground },
    DropBarMenuHoverSymbol = { bold = true },
    DropBarMenuSbar = { bg = c.popupBackground },
    DropBarMenuThumb = { bg = c.syntaxOperator },
    DropBarPreview = { bg = c.selectionBackground },
  }
end

return M
