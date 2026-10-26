local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  local c = colorscheme
  return {
    GlanceBorderTop = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    GlanceListNormal = { fg = c.mainText, bg = c.sidebarBackground },
    GlanceListCursorLine = { bg = c.menuOptionBackground },
    GlanceListMatch = { link = 'Search' },
    GlanceListFilename = { fg = c.syntaxFunction },
    GlanceListFilepath = { fg = c.commentText },
    GlanceListCount = { fg = c.syntaxNumber },
    GlanceListEndOfBuffer = { fg = c.sidebarBackground },
    GlanceListBorderBottom = {
      fg = c.windowBorder,
      bg = c.sidebarBackground,
    },
    GlancePreviewNormal = {
      fg = c.mainText,
      bg = c.floatingWindowBackground,
    },
    GlancePreviewCursorLine = { bg = c.popupBackground },
    GlancePreviewLineNr = { fg = c.lineNumberText },
    GlancePreviewMatch = { link = 'Search' },
    GlancePreviewSignColumn = { fg = c.floatingWindowBackground },
    GlancePreviewEndOfBuffer = { fg = c.floatingWindowBackground },
    GlancePreviewBorderBottom = {
      fg = c.windowBorder,
      bg = c.floatingWindowBackground,
    },
    GlanceWinBarFilename = {
      fg = c.mainText,
      bg = c.popupBackground,
    },
    GlanceWinBarFilepath = {
      fg = c.commentText,
      bg = c.popupBackground,
    },
    GlanceWinBarTitle = { fg = c.mainText, bg = c.popupBackground },
    GlanceIndent = { fg = c.lineNumberText },
    GlanceFoldIcon = { fg = c.commentText },
  }
end

return M
