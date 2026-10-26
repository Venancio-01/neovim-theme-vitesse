local colorscheme = require 'vitesse.colorscheme'
local utils = require 'vitesse.utils'

local M = {}

function M.highlights()
  local c = colorscheme
  local changed_bg = utils.mix(c.blue, c.editorBackground, 0.18)
  return {
    DiffviewNormal = { fg = c.mainText, bg = c.editorBackground },
    DiffviewCursorLine = { bg = c.popupBackground },
    DiffviewWinSeparator = {
      fg = c.windowBorder,
      bg = c.editorBackground,
    },
    DiffviewStatusLine = { link = 'StatusLine' },
    DiffviewStatuslineNC = { link = 'StatusLineNC' },
    DiffviewEndOfBuffer = { fg = c.editorBackground },
    DiffviewNonText = { fg = c.syntaxOperator },
    DiffviewFilePanelTitle = { fg = c.syntaxFunction, bold = true },
    DiffviewFilePanelCounter = { fg = c.syntaxNumber, bold = true },
    DiffviewFilePanelFileName = { fg = c.mainText },
    DiffviewFilePanelSelected = { fg = c.syntaxKeyword },
    DiffviewFilePanelPath = { fg = c.commentText },
    DiffviewFilePanelRootPath = { fg = c.syntaxFunction },
    DiffviewFilePanelInsertions = { fg = c.successText },
    DiffviewFilePanelDeletions = { fg = c.syntaxError },
    DiffviewFilePanelConflicts = { fg = c.warningText },
    DiffviewFolderName = { fg = c.syntaxFunction },
    DiffviewFolderSign = { fg = c.syntaxKeyword },
    DiffviewHash = { fg = c.syntaxVariable },
    DiffviewReference = { fg = c.syntaxFunction },
    DiffviewReflogSelector = { fg = c.specialKeyword },
    DiffviewStatusAdded = { fg = c.successText },
    DiffviewStatusUntracked = { fg = c.successText },
    DiffviewStatusModified = { fg = c.blue },
    DiffviewStatusRenamed = { fg = c.blue },
    DiffviewStatusCopied = { fg = c.blue },
    DiffviewStatusTypeChanged = { fg = c.blue },
    DiffviewStatusUnmerged = { fg = c.warningText },
    DiffviewStatusUnknown = { fg = c.syntaxError },
    DiffviewStatusDeleted = { fg = c.syntaxError },
    DiffviewStatusBroken = { fg = c.syntaxError },
    DiffviewStatusIgnored = { fg = c.commentText },
    DiffviewDiffAdd = {
      bg = c.diffInsertedBackground,
      fg = c.successText,
    },
    DiffviewDiffChange = { bg = changed_bg, fg = c.blue },
    DiffviewDiffDelete = {
      bg = c.diffRemovedBackground,
      fg = c.syntaxError,
    },
    DiffviewDiffDeleteDim = { fg = c.commentText },
    DiffviewDiffAddAsDelete = {
      bg = c.diffRemovedBackground,
      fg = c.syntaxError,
    },
    DiffviewDiffText = {
      bg = utils.mix(c.blue, c.editorBackground, 0.30),
      fg = c.blue,
    },
  }
end

return M
