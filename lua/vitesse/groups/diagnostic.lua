local M = {}

function M.highlights(c, config)
  local function underline(color)
    return {
      fg = color,
      sp = color,
      undercurl = not config.no_undercurl,
      underline = config.no_undercurl and not config.no_underline or nil,
    }
  end

  return {
    DiagnosticError = { fg = c.errorText },
    DiagnosticWarn = { fg = c.warningText },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.syntaxKeyword },
    DiagnosticOk = { fg = c.successText },
    DiagnosticVirtualTextError = { link = 'DiagnosticError' },
    DiagnosticVirtualTextWarn = { link = 'DiagnosticWarn' },
    DiagnosticVirtualTextInfo = { link = 'DiagnosticInfo' },
    DiagnosticVirtualTextHint = { link = 'DiagnosticHint' },
    DiagnosticVirtualTextOk = { link = 'DiagnosticOk' },
    DiagnosticUnderlineError = underline(c.errorText),
    DiagnosticUnderlineWarn = underline(c.warningText),
    DiagnosticUnderlineInfo = underline(c.blue),
    DiagnosticUnderlineHint = underline(c.syntaxKeyword),
    DiagnosticUnderlineOk = underline(c.successText),
    DiagnosticFloatingError = { link = 'DiagnosticError' },
    DiagnosticFloatingWarn = { link = 'DiagnosticWarn' },
    DiagnosticFloatingInfo = { link = 'DiagnosticInfo' },
    DiagnosticFloatingHint = { link = 'DiagnosticHint' },
    DiagnosticFloatingOk = { link = 'DiagnosticOk' },
    DiagnosticSignError = { fg = c.errorText },
    DiagnosticSignWarn = { fg = c.warningText },
    DiagnosticSignInfo = { fg = c.blue },
    DiagnosticSignHint = { fg = c.syntaxKeyword },
    DiagnosticSignOk = { fg = c.successText },
    DiagnosticUnnecessary = { fg = c.commentText },
    DiagnosticDeprecated = { strikethrough = true },
  }
end

return M
