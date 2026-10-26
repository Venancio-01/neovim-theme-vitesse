local M = {}

function M.highlights(c, config, utils)
  local type_style = utils.resolve_style(config, 'types')
  local property_style = utils.resolve_style(config, 'properties')
  local variable_style = utils.resolve_style(config, 'variables')
  local heading = { fg = c.linkText, bold = not config.no_bold }
  local changed_bg = utils.mix(c.blue, c.editorBackground, 0.18)

  return {
    ['@text'] = { fg = c.mainText },
    ['@markup.strong'] = { link = 'Bold' },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.italic'] = { link = 'Italic' },
    ['@markup.heading'] = heading,
    ['@markup.heading.1'] = heading,
    ['@markup.heading.2'] = heading,
    ['@markup.heading.3'] = heading,
    ['@markup.heading.4'] = heading,
    ['@markup.heading.5'] = heading,
    ['@markup.heading.6'] = heading,
    ['@markup.link.url'] = {
      fg = c.linkText,
      sp = c.linkText,
      underline = not config.no_underline,
    },
    ['@markup.underline'] = { link = 'Underlined' },
    ['@markup.link'] = { fg = c.linkText, underline = not config.no_underline },
    ['@markup.list'] = { fg = c.warningText },
    ['@markup.quote'] = { fg = c.syntaxInterface },
    ['@markup.raw'] = { fg = c.linkText, bg = 'NONE' },
    ['@markup.raw.block'] = { fg = c.linkText, bg = 'NONE' },
    ['@symbol'] = { fg = c.syntaxOperator },
    ['@comment.todo'] = { link = 'Todo' },
    ['@comment.error'] = { fg = c.errorText },
    ['@comment.warning'] = { fg = c.warningText },
    ['@comment.note'] = { fg = c.syntaxFunction },
    ['@comment'] = { link = 'Comment' },
    ['@punctuation'] = { link = 'Punctuation' },
    ['@punctuation.bracket'] = { fg = c.syntaxOperator },
    ['@punctuation.delimiter'] = { fg = c.syntaxOperator },
    ['@punctuation.terminator.statement'] = { link = 'Delimiter' },
    ['@punctuation.special'] = { fg = c.syntaxKeyword },
    ['@punctuation.separator.keyvalue'] = { fg = c.syntaxOperator },
    ['@diff.plus'] = { bg = c.diffInsertedBackground, fg = c.successText },
    ['@diff.minus'] = { bg = c.diffRemovedBackground, fg = c.syntaxError },
    ['@diff.delta'] = { bg = changed_bg, fg = c.blue },
    ['@constant'] = { link = 'Constant' },
    ['@constant.builtin'] = { fg = c.syntaxBuiltin },
    ['@constant.macro'] = { fg = c.syntaxConstant },
    ['@string'] = { link = 'String' },
    ['@string.escape'] = { fg = utils.shade(c.stringText, 0.45) },
    ['@string.special'] = { fg = utils.shade(c.syntaxFunction, 0.45) },
    ['@string.regexp'] = { fg = c.syntaxRegex },
    ['@number'] = { link = 'Number' },
    ['@boolean'] = { link = 'Boolean' },
    ['@function'] = { link = 'Function' },
    ['@function.call'] = { link = 'Function' },
    ['@function.builtin'] = { link = 'Function' },
    ['@parameter'] = { link = 'Parameter' },
    ['@method'] = { link = 'Function' },
    ['@field'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxProperty },
      property_style
    ),
    ['@property'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxProperty },
      property_style
    ),
    ['@constructor'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxType },
      type_style
    ),
    ['@label'] = { link = 'Label' },
    ['@operator'] = { link = 'Operator' },
    ['@exception'] = { link = 'Exception' },
    ['@variable'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxVariable },
      variable_style
    ),
    ['@variable.builtin'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxConstant },
      variable_style
    ),
    ['@variable.member'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxProperty },
      property_style
    ),
    ['@variable.parameter'] = vim.tbl_extend(
      'force',
      { fg = c.mainText },
      variable_style
    ),
    ['@type'] = { link = 'Type' },
    ['@type.definition'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxType },
      type_style
    ),
    ['@type.builtin'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxBuiltin },
      type_style
    ),
    ['@type.qualifier'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxBuiltin },
      type_style
    ),
    ['@type.class'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxClass },
      type_style
    ),
    ['@type.interface'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxInterface },
      type_style
    ),
    ['@type.enum'] = vim.tbl_extend('force', { fg = c.syntaxType }, type_style),
    ['@type.struct'] = vim.tbl_extend(
      'force',
      { fg = c.syntaxType },
      type_style
    ),
    ['@keyword'] = { link = 'Keyword' },
    ['@keyword.import'] = { link = '@keyword' },
    ['@keyword.debug'] = { link = '@debug' },
    ['@keyword.operator'] = { link = 'Operator' },
    ['@keyword.storage'] = { fg = c.syntaxBuiltin },
    ['@namespace'] = { fg = c.syntaxNamespace },
    ['@module'] = { link = '@namespace' },
    ['@module.builtin'] = { link = '@type.builtin' },
    ['@annotation'] = { fg = c.syntaxDecorator },
    ['@debug'] = { fg = c.specialKeyword },
    ['@tag'] = { link = 'Tag' },
    ['@tag.builtin'] = { link = 'Tag' },
    ['@tag.delimiter'] = { fg = c.syntaxOperator },
    ['@tag.attribute'] = { fg = c.syntaxVariable },
    ['@tag.jsx.element'] = { fg = c.syntaxKeyword },
    ['@attribute'] = { fg = c.syntaxDecorator },
    ['@attribute.builtin'] = { link = '@attribute' },
    ['@error'] = { link = 'Error' },
    ['@warning'] = { link = 'WarningMsg' },
    ['@info'] = { fg = c.blue },
    ['@label.json'] = { fg = c.syntaxProperty },
    ['@label.help'] = { link = '@markup.link.url' },
    ['@markup.link.url.html'] = { underline = not config.no_underline },
    ['@text.literal'] = { fg = c.linkText, bg = 'NONE' },
    ['@text.literal.block'] = { fg = c.linkText, bg = 'NONE' },
    markdownCode = { fg = c.linkText, bg = 'NONE' },
    markdownCodeBlock = { fg = c.linkText, bg = 'NONE' },
    markdownCodeDelimiter = { bg = 'NONE' },
    markdownCodeInline = { fg = c.linkText, bg = 'NONE' },
  }
end

return M
