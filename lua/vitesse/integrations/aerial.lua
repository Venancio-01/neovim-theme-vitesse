local colorscheme = require 'vitesse.colorscheme'

local M = {}

function M.highlights()
  return {
    AerialNormal = { fg = colorscheme.mainText },
    AerialGuide = { fg = colorscheme.syntaxOperator },
    AerialLine = { bg = colorscheme.menuOptionBackground },
    AerialArrayIcon = { fg = colorscheme.syntaxType },
    AerialBooleanIcon = { fg = colorscheme.syntaxKeyword },
    AerialClassIcon = { fg = colorscheme.syntaxClass },
    AerialConstantIcon = { fg = colorscheme.syntaxConstant },
    AerialConstructorIcon = { fg = colorscheme.syntaxFunction },
    AerialEnumIcon = { fg = colorscheme.syntaxType },
    AerialEnumMemberIcon = { fg = colorscheme.syntaxConstant },
    AerialEventIcon = { fg = colorscheme.warningText },
    AerialFieldIcon = { fg = colorscheme.syntaxProperty },
    AerialFileIcon = { fg = colorscheme.mainText },
    AerialFunctionIcon = { fg = colorscheme.syntaxFunction },
    AerialInterfaceIcon = { fg = colorscheme.syntaxInterface },
    AerialKeyIcon = { fg = colorscheme.syntaxProperty },
    AerialMethodIcon = { fg = colorscheme.syntaxFunction },
    AerialModuleIcon = { fg = colorscheme.syntaxNamespace },
    AerialNamespaceIcon = { fg = colorscheme.syntaxNamespace },
    AerialNullIcon = { fg = colorscheme.syntaxBuiltin },
    AerialNumberIcon = { fg = colorscheme.syntaxNumber },
    AerialObjectIcon = { fg = colorscheme.syntaxType },
    AerialOperatorIcon = { fg = colorscheme.syntaxError },
    AerialPackageIcon = { fg = colorscheme.syntaxNamespace },
    AerialPropertyIcon = { fg = colorscheme.syntaxProperty },
    AerialStringIcon = { fg = colorscheme.stringText },
    AerialStructIcon = { fg = colorscheme.syntaxType },
    AerialTypeParameterIcon = { fg = colorscheme.syntaxType },
    AerialVariableIcon = { fg = colorscheme.syntaxVariable },
  }
end

return M
