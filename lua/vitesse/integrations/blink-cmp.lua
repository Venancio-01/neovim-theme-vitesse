local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  local c = colorscheme
  return {
    BlinkCmpMenu = { fg = c.mainText, bg = c.floatingWindowBackground },
    BlinkCmpMenuBorder = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    BlinkCmpMenuSelection = { bg = c.menuOptionBackground },
    BlinkCmpScrollBarThumb = { bg = c.syntaxOperator },
    BlinkCmpScrollBarGutter = { bg = c.popupBackground },
    BlinkCmpLabel = { fg = c.mainText },
    BlinkCmpLabelDeprecated = {
      fg = c.commentText,
      strikethrough = true,
    },
    BlinkCmpLabelMatch = { fg = c.syntaxKeyword, bold = true },
    BlinkCmpLabelDetail = { fg = c.commentText },
    BlinkCmpLabelDescription = { fg = c.commentText },
    BlinkCmpKind = { fg = c.syntaxFunction },
    BlinkCmpKindText = { fg = c.mainText },
    BlinkCmpKindMethod = { fg = c.syntaxFunction },
    BlinkCmpKindFunction = { fg = c.syntaxFunction },
    BlinkCmpKindConstructor = { fg = c.syntaxFunction },
    BlinkCmpKindField = { fg = c.syntaxProperty },
    BlinkCmpKindVariable = { fg = c.syntaxVariable },
    BlinkCmpKindClass = { fg = c.syntaxClass },
    BlinkCmpKindInterface = { fg = c.syntaxInterface },
    BlinkCmpKindModule = { fg = c.syntaxNamespace },
    BlinkCmpKindProperty = { fg = c.syntaxProperty },
    BlinkCmpKindUnit = { fg = c.syntaxNumber },
    BlinkCmpKindValue = { fg = c.syntaxNumber },
    BlinkCmpKindEnum = { fg = c.syntaxType },
    BlinkCmpKindKeyword = { fg = c.syntaxKeyword },
    BlinkCmpKindSnippet = { fg = c.stringText },
    BlinkCmpKindColor = { fg = c.stringText },
    BlinkCmpKindFile = { fg = c.mainText },
    BlinkCmpKindReference = { fg = c.syntaxVariable },
    BlinkCmpKindFolder = { fg = c.syntaxFunction },
    BlinkCmpKindEnumMember = { fg = c.syntaxConstant },
    BlinkCmpKindConstant = { fg = c.syntaxConstant },
    BlinkCmpKindStruct = { fg = c.syntaxType },
    BlinkCmpKindEvent = { fg = c.syntaxFunction },
    BlinkCmpKindOperator = { fg = c.syntaxError },
    BlinkCmpKindTypeParameter = { fg = c.syntaxType },
    BlinkCmpSource = { fg = c.commentText },
    BlinkCmpGhostText = { fg = c.inactiveText },
    BlinkCmpDoc = { fg = c.mainText, bg = c.floatingWindowBackground },
    BlinkCmpDocBorder = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    BlinkCmpDocSeparator = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    BlinkCmpDocCursorLine = { bg = c.selectionBackground },
    BlinkCmpSignatureHelp = {
      fg = c.mainText,
      bg = c.floatingWindowBackground,
    },
    BlinkCmpSignatureHelpBorder = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    BlinkCmpSignatureHelpActiveParameter = {
      bg = c.menuOptionBackground,
      bold = true,
    },
  }
end

return M
