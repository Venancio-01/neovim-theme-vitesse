local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  local c = colorscheme
  return {
    FzfLuaNormal = { fg = c.mainText, bg = c.floatingWindowBackground },
    FzfLuaBorder = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    FzfLuaTitle = { fg = c.syntaxFunction, bold = true },
    FzfLuaTitleFlags = { fg = c.warningText },
    FzfLuaHelpNormal = { fg = c.mainText, bg = c.floatingWindowBackground },
    FzfLuaHelpBorder = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    FzfLuaPreviewNormal = {
      fg = c.mainText,
      bg = c.sidebarBackground,
    },
    FzfLuaPreviewBorder = {
      fg = c.windowBorder,
      bg = c.sidebarBackground,
    },
    FzfLuaPreviewTitle = { fg = c.syntaxFunction, bold = true },
    FzfLuaCursor = { link = 'Cursor' },
    FzfLuaCursorLine = { bg = c.menuOptionBackground },
    FzfLuaCursorLineNr = { fg = c.emphasisText },
    FzfLuaSearch = { link = 'Search' },
    FzfLuaScrollBorderEmpty = { fg = c.windowBorder },
    FzfLuaScrollBorderFull = { fg = c.syntaxOperator },
    FzfLuaScrollFloatEmpty = { bg = c.popupBackground },
    FzfLuaScrollFloatFull = { bg = c.syntaxOperator },
    FzfLuaHeaderBind = { fg = c.syntaxError },
    FzfLuaHeaderText = { fg = c.warningText },
    FzfLuaPathColNr = { fg = c.syntaxNumber },
    FzfLuaPathLineNr = { fg = c.lineNumberText },
    FzfLuaBufName = { fg = c.mainText },
    FzfLuaBufId = { fg = c.syntaxNumber },
    FzfLuaBufNr = { fg = c.syntaxNumber },
    FzfLuaBufLineNr = { fg = c.lineNumberText },
    FzfLuaBufFlagCur = { fg = c.syntaxError },
    FzfLuaBufFlagAlt = { fg = c.blue },
    FzfLuaTabTitle = { fg = c.syntaxFunction },
    FzfLuaTabMarker = { fg = c.warningText },
    FzfLuaDirIcon = { fg = c.syntaxFunction },
    FzfLuaDirPart = { fg = c.commentText },
    FzfLuaFilePart = { fg = c.mainText },
    FzfLuaLivePrompt = { fg = c.syntaxError },
    FzfLuaLiveSym = { fg = c.syntaxError },
    FzfLuaCmdEx = { fg = c.syntaxFunction },
    FzfLuaCmdBuf = { fg = c.warningText },
    FzfLuaCmdGlobal = { fg = c.linkText },
    FzfLuaFzfNormal = { fg = c.mainText, bg = c.floatingWindowBackground },
    FzfLuaFzfCursorLine = { bg = c.menuOptionBackground },
    FzfLuaFzfMatch = { fg = c.syntaxKeyword, bold = true },
    FzfLuaFzfBorder = { fg = c.windowBorder },
    FzfLuaFzfScrollbar = { fg = c.syntaxOperator },
    FzfLuaFzfSeparator = { fg = c.windowBorder },
    FzfLuaFzfGutter = { bg = c.floatingWindowBackground },
    FzfLuaFzfHeader = { fg = c.warningText },
    FzfLuaFzfInfo = { fg = c.commentText },
    FzfLuaFzfPointer = { fg = c.syntaxError },
    FzfLuaFzfMarker = { fg = c.warningEmphasis },
    FzfLuaFzfSpinner = { fg = c.syntaxFunction },
    FzfLuaFzfPrompt = { fg = c.syntaxError },
    FzfLuaFzfQuery = { fg = c.mainText },
  }
end

return M
