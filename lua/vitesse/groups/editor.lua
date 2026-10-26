local M = {}

function M.highlights(c, config, utils)
  local bg = c.transparentBg or c.editorBackground
  local diff_change_bg = utils.mix(c.blue, c.editorBackground, 0.18)
  local diff_text_bg = utils.mix(c.blue, c.editorBackground, 0.30)

  return {
    Normal = { fg = c.mainText, bg = bg },
    LineNr = { fg = c.lineNumberText },
    ColorColumn = {
      bg = utils.shade(c.linkText, 0.5, c.editorBackground),
    },
    Conceal = {},
    Cursor = { fg = c.editorBackground, bg = c.mainText },
    lCursor = { link = 'Cursor' },
    CursorIM = { link = 'Cursor' },
    CursorLine = { bg = c.popupBackground },
    CursorColumn = { link = 'CursorLine' },
    Directory = { fg = c.syntaxFunction },
    DiffAdd = { bg = c.diffInsertedBackground, fg = c.successText },
    DiffChange = { bg = diff_change_bg, fg = c.blue },
    DiffDelete = { bg = c.diffRemovedBackground, fg = c.syntaxError },
    DiffText = { bg = diff_text_bg, fg = c.blue },
    Added = { fg = c.successText },
    Changed = { fg = c.blue },
    Removed = { fg = c.syntaxError },
    diffAdded = { link = 'DiffAdd' },
    diffRemoved = { link = 'DiffDelete' },
    diffChanged = { link = 'DiffChange' },
    diffLine = { fg = c.commentText },
    diffFile = { fg = c.blue },
    diffIndexLine = { fg = c.syntaxKeyword },
    diffNewFile = { fg = c.successText },
    diffOldFile = { fg = c.syntaxError },
    EndOfBuffer = { fg = c.syntaxKeyword },
    TermCursor = { link = 'Cursor' },
    TermCursorNC = { link = 'Cursor' },
    ErrorMsg = { fg = c.syntaxError },
    VertSplit = { fg = c.windowBorder, bg = bg },
    Winseparator = { link = 'VertSplit' },
    SignColumn = { link = 'Normal' },
    Folded = { fg = c.mainText, bg = c.popupBackground },
    FoldColumn = { link = 'SignColumn' },
    IncSearch = { bg = c.searchBackground },
    Substitute = { link = 'IncSearch' },
    CursorLineNr = { fg = c.emphasisText },
    CursorLineFold = { fg = c.emphasisText },
    CursorLineSign = { fg = c.emphasisText },
    LineNrAbove = { fg = c.lineNumberText },
    LineNrBelow = { fg = c.lineNumberText },
    MatchParen = { bg = c.matchParenBackground },
    ModeMsg = { link = 'Normal' },
    MsgArea = { link = 'Normal' },
    MoreMsg = { fg = c.syntaxFunction },
    NonText = { fg = utils.shade(c.editorBackground, 0.30) },
    NormalFloat = { bg = c.floatingWindowBackground },
    FloatBorder = { fg = c.windowBorder, bg = c.floatingWindowBackground },
    FloatTitle = {
      fg = c.syntaxFunction,
      bg = c.floatingWindowBackground,
      bold = true,
    },
    NormalNC = (function()
      if not config.dim_inactive then
        return { link = 'Normal' }
      end
      local ratio = type(config.dim_inactive) == 'number'
          and config.dim_inactive
        or 0.5
      return {
        fg = utils.mix(c.mainText, c.editorBackground, 1 - ratio),
        bg = bg,
      }
    end)(),
    Pmenu = { fg = c.mainText, bg = c.popupBackground },
    PmenuSel = { bg = c.menuOptionBackground },
    PmenuMatch = { fg = c.syntaxKeyword, bold = not config.no_bold },
    PmenuMatchSel = {
      fg = c.syntaxKeyword,
      bg = c.menuOptionBackground,
      bold = not config.no_bold,
    },
    PmenuKind = { fg = c.syntaxFunction },
    PmenuKindSel = { fg = c.syntaxFunction, bg = c.menuOptionBackground },
    PmenuExtra = { fg = c.inactiveText },
    PmenuExtraSel = { fg = c.inactiveText, bg = c.menuOptionBackground },
    PmenuSbar = {
      bg = utils.shade(c.syntaxFunction, 0.5, c.editorBackground),
    },
    PmenuThumb = { bg = utils.shade(c.editorBackground, 0.20) },
    Question = { fg = c.syntaxFunction },
    QuickFixLine = { fg = c.syntaxFunction },
    SpecialKey = { fg = c.syntaxOperator },
    StatusLine = { fg = c.mainText, bg = bg },
    StatusLineNC = { fg = c.inactiveText, bg = c.sidebarBackground },
    StatusLineTerm = { link = 'StatusLine' },
    StatusLineTermNC = { link = 'StatusLineNC' },
    WinBar = { fg = c.selectedText, bg = bg },
    WinBarNC = { fg = c.inactiveText, bg = bg },
    TabLine = { bg = c.sidebarBackground, fg = c.inactiveText },
    TabLineFill = { link = 'TabLine' },
    TabLineSel = { bg = c.editorBackground, fg = c.emphasisText },
    Search = { bg = c.searchHighlightBackground },
    CurSearch = { bg = c.searchBackground },
    SpellBad = {
      undercurl = not config.no_undercurl,
      underline = config.no_undercurl and not config.no_underline or nil,
      sp = c.syntaxError,
    },
    SpellCap = {
      undercurl = not config.no_undercurl,
      underline = config.no_undercurl and not config.no_underline or nil,
      sp = c.syntaxFunction,
    },
    SpellLocal = {
      undercurl = not config.no_undercurl,
      underline = config.no_undercurl and not config.no_underline or nil,
      sp = c.syntaxKeyword,
    },
    SpellRare = {
      undercurl = not config.no_undercurl,
      underline = config.no_undercurl and not config.no_underline or nil,
      sp = c.warningText,
    },
    Title = { fg = c.syntaxFunction },
    Visual = { bg = c.selectionBackground },
    VisualNOS = { bg = c.selectionBackgroundInactive },
    WarningMsg = { fg = c.warningText },
    Whitespace = { fg = c.syntaxOperator },
    WildMenu = { bg = c.menuOptionBackground },
    MsgSeparator = { fg = c.windowBorder },
    FloatFooter = { fg = c.inactiveText, bg = c.floatingWindowBackground },
    Terminal = { link = 'Normal' },
    ComplMatchIns = { link = 'Search' },
    RedrawDebugClear = { bg = c.warningEmphasis },
    RedrawDebugComposed = { bg = c.successText },
    RedrawDebugRecompose = { bg = c.syntaxError },
    healthSuccess = { fg = c.successText },
    healthWarning = { fg = c.warningText },
  }
end

return M
