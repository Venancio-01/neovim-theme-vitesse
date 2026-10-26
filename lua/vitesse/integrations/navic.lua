local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  return {
    NavicText = { fg = colorscheme.mainText },
    NavicSeparator = { fg = colorscheme.syntaxOperator },
    NavicIconsFile = { fg = colorscheme.mainText },
    NavicIconsModule = { fg = colorscheme.syntaxNamespace },
    NavicIconsNamespace = { fg = colorscheme.syntaxNamespace },
    NavicIconsPackage = { fg = colorscheme.syntaxNamespace },
    NavicIconsClass = { fg = colorscheme.syntaxClass },
    NavicIconsMethod = { fg = colorscheme.syntaxFunction },
    NavicIconsProperty = { fg = colorscheme.syntaxProperty },
    NavicIconsField = { fg = colorscheme.syntaxProperty },
    NavicIconsConstructor = { fg = colorscheme.syntaxFunction },
    NavicIconsEnum = { fg = colorscheme.syntaxType },
    NavicIconsInterface = { fg = colorscheme.syntaxInterface },
    NavicIconsFunction = { fg = colorscheme.syntaxFunction },
    NavicIconsVariable = { fg = colorscheme.syntaxVariable },
    NavicIconsConstant = { fg = colorscheme.syntaxConstant },
    NavicIconsString = { fg = colorscheme.stringText },
    NavicIconsNumber = { fg = colorscheme.syntaxNumber },
    NavicIconsBoolean = { fg = colorscheme.syntaxKeyword },
    NavicIconsArray = { fg = colorscheme.syntaxType },
    NavicIconsObject = { fg = colorscheme.syntaxType },
    NavicIconsKey = { fg = colorscheme.syntaxProperty },
    NavicIconsNull = { fg = colorscheme.syntaxBuiltin },
    NavicIconsEnumMember = { fg = colorscheme.syntaxConstant },
    NavicIconsStruct = { fg = colorscheme.syntaxType },
    NavicIconsEvent = { fg = colorscheme.syntaxFunction },
    NavicIconsOperator = { fg = colorscheme.syntaxError },
    NavicIconsTypeParameter = { fg = colorscheme.syntaxType },
  }
end

return M
