local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  return {
    CmpItemAbbr = { fg = colorscheme.mainText },
    CmpItemAbbrDeprecated = { fg = colorscheme.mainText, strikethrough = true },
    CmpItemKind = { fg = colorscheme.syntaxFunction },
    CmpItemMenu = { fg = colorscheme.mainText },
    CmpItemAbbrMatch = { fg = colorscheme.successText, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = colorscheme.successText, bold = true },

    -- kind support
    CmpItemKindSnippet = { fg = colorscheme.stringText },
    CmpItemKindKeyword = { fg = colorscheme.syntaxKeyword },
    CmpItemKindText = { fg = colorscheme.mainText },
    CmpItemKindMethod = { fg = colorscheme.syntaxFunction },
    CmpItemKindConstructor = { fg = colorscheme.syntaxFunction },
    CmpItemKindFunction = { fg = colorscheme.syntaxFunction },
    CmpItemKindFolder = { fg = colorscheme.syntaxFunction },
    CmpItemKindModule = { fg = colorscheme.syntaxNamespace },
    CmpItemKindConstant = { fg = colorscheme.syntaxConstant },
    CmpItemKindField = { fg = colorscheme.syntaxProperty },
    CmpItemKindProperty = { fg = colorscheme.syntaxProperty },
    CmpItemKindEnum = { fg = colorscheme.syntaxType },
    CmpItemKindUnit = { fg = colorscheme.syntaxNumber },
    CmpItemKindClass = { fg = colorscheme.syntaxClass },
    CmpItemKindVariable = { fg = colorscheme.syntaxVariable },
    CmpItemKindFile = { fg = colorscheme.mainText },
    CmpItemKindInterface = { fg = colorscheme.syntaxInterface },
    CmpItemKindColor = { fg = colorscheme.stringText },
    CmpItemKindReference = { fg = colorscheme.syntaxVariable },
    CmpItemKindEnumMember = { fg = colorscheme.syntaxConstant },
    CmpItemKindStruct = { fg = colorscheme.syntaxType },
    CmpItemKindValue = { fg = colorscheme.syntaxNumber },
    CmpItemKindEvent = { fg = colorscheme.syntaxFunction },
    CmpItemKindOperator = { fg = colorscheme.syntaxError },
    CmpItemKindTypeParameter = { fg = colorscheme.syntaxType },
    CmpItemKindCopilot = { fg = colorscheme.linkText },
  }
end

return M
