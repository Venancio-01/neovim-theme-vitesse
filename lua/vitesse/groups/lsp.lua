local M = {}

function M.highlights(c, config, utils)
  local type_style = utils.resolve_style(config, 'types')
  return {
    LspReferenceText = { bg = c.selectionBackgroundInactive },
    LspReferenceRead = { bg = c.selectionBackgroundInactive },
    LspReferenceWrite = { bg = c.selectionBackgroundInactive },
    LspCodeLens = { fg = c.commentText },
    LspCodeLensSeparator = { fg = c.commentText },
    LspSignatureActiveParameter = {
      bg = utils.shade(c.warningEmphasis, 0.5, c.editorBackground),
      bold = true,
    },
    LspInlayHint = { fg = c.syntaxOperator, bg = c.menuOptionBackground },
    LspInfoTip = { fg = c.commentText },
    LspInfoList = { fg = c.mainText },
    LspInfoFiletype = { fg = c.syntaxKeyword },
    LspInfoBorder = { fg = c.windowBorder },
    ['@lsp.type.namespace'] = { fg = c.syntaxNamespace },
    ['@lsp.type.type'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxInterface },
      type_style
    ),
    ['@lsp.type.class'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxClass },
      type_style
    ),
    ['@lsp.type.enum'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxType },
      type_style
    ),
    ['@lsp.type.enumMember'] = { fg = c.syntaxConstant },
    ['@lsp.type.interface'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxInterface },
      type_style
    ),
    ['@lsp.type.struct'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxType },
      type_style
    ),
    ['@lsp.type.typeParameter'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxType },
      type_style
    ),
    ['@lsp.type.parameter'] = { link = '@parameter' },
    ['@lsp.type.property'] = { link = '@property' },
    ['@lsp.type.function'] = { link = '@function' },
    ['@lsp.type.method'] = { link = '@method' },
    ['@lsp.type.macro'] = { link = '@function' },
    ['@lsp.type.decorator'] = { link = '@annotation' },
    ['@lsp.type.variable'] = { link = '@variable' },
    ['@lsp.type.event'] = { link = '@function' },
    ['@lsp.type.keyword'] = { link = '@keyword' },
    ['@lsp.type.modifier'] = { fg = c.syntaxBuiltin },
    ['@lsp.type.comment'] = { link = 'Comment' },
    ['@lsp.type.string'] = { link = '@string' },
    ['@lsp.type.number'] = { link = '@number' },
    ['@lsp.type.boolean'] = { link = '@boolean' },
    ['@lsp.type.regexp'] = { link = '@string.regexp' },
    ['@lsp.type.operator'] = { link = '@operator' },
    ['@lsp.typemod.function.declaration'] = { link = '@function' },
    ['@lsp.typemod.function.readonly'] = { link = '@function' },
    ['@lsp.typemod.function.defaultLibrary'] = { link = '@function.builtin' },
    ['@lsp.typemod.variable.readonly'] = { link = '@constant' },
    ['@lsp.typemod.variable.global'] = { link = '@variable.builtin' },
    ['@lsp.typemod.variable.defaultLibrary'] = {
      link = '@variable.builtin',
    },
    ['@lsp.typemod.variable.declaration'] = { link = '@variable' },
    ['@lsp.typemod.property.readonly'] = { link = '@constant' },
    ['@lsp.typemod.property.declaration'] = { link = '@property' },
    ['@lsp.typemod.parameter.readonly'] = { link = '@constant' },
    ['@lsp.typemod.parameter.declaration'] = { link = '@parameter' },
    ['@lsp.typemod.type.defaultLibrary'] = { link = '@type.builtin' },
    ['@lsp.typemod.class.declaration'] = { link = '@lsp.type.class' },
    ['@lsp.typemod.interface.declaration'] = {
      link = '@lsp.type.interface',
    },
    ['@lsp.typemod.namespace.declaration'] = {
      link = '@lsp.type.namespace',
    },
    ['@lsp.typemod.method.declaration'] = { link = '@function' },
    ['@lsp.mod.deprecated'] = { strikethrough = true },
    ['@lsp.mod.readonly'] = { link = '@constant' },
  }
end

return M
