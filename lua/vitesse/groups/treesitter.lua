local M = {}

function M.highlights(c, config, utils)
  local type_style = utils.resolve_style(config, 'types')
  local property_style = utils.resolve_style(config, 'properties')
  local variable_style = utils.resolve_style(config, 'variables')

  return {
    ['@text'] = { fg = c.mainText },
    ['@markup.strong'] = { link = 'Bold' },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.italic'] = { link = 'Italic' },
    ['@markup.heading'] = { link = 'Keyword' },
    ['@markup.link.url'] = {
      fg = c.syntaxFunction,
      sp = c.syntaxFunction,
      underline = true,
    },
    ['@markup.underline'] = { link = 'Underlined' },
    ['@markup.link'] = { fg = c.linkText, underline = not config.no_underline },
    ['@markup.list'] = { fg = c.syntaxOperator },
    ['@markup.quote'] = { fg = c.syntaxInterface },
    ['@markup.heading.1'] = { fg = c.syntaxFunction, bold = true },
    ['@markup.heading.2'] = { fg = c.syntaxKeyword, bold = true },
    ['@markup.heading.3'] = { fg = c.linkText, bold = true },
    ['@markup.heading.4'] = { fg = c.warningText, bold = true },
    ['@markup.heading.5'] = { fg = c.specialKeyword, bold = true },
    ['@markup.heading.6'] = { fg = c.syntaxError, bold = true },
    ['@symbol'] = { fg = c.syntaxOperator },
    ['@comment.todo'] = { link = 'Todo' },
    ['@comment.error'] = { fg = c.errorText },
    ['@comment.warning'] = { fg = c.warningText },
    ['@comment.note'] = { fg = c.syntaxFunction },
    ['@comment'] = { link = 'Comment' },
    ['@punctuation'] = { link = 'Punctuation' },
    ['@punctuation.bracket'] = { fg = c.syntaxOperator },
    ['@punctuation.delimiter'] = { fg = c.syntaxError },
    ['@punctuation.terminator.statement'] = { link = 'Delimiter' },
    ['@punctuation.special'] = { fg = c.syntaxError },
    ['@punctuation.separator.keyvalue'] = { fg = c.syntaxError },
    ['@diff.plus'] = {
      bg = utils.mix(c.successText, c.editorBackground, 0.15),
      fg = c.successText,
    },
    ['@diff.minus'] = {
      bg = utils.mix(c.syntaxError, c.editorBackground, 0.15),
      fg = c.syntaxError,
    },
    ['@diff.delta'] = {
      bg = utils.mix(c.syntaxFunction, c.editorBackground, 0.10),
      fg = c.syntaxFunction,
    },
    ['@constant'] = { link = 'Constant' },
    ['@constant.builtin'] = { fg = c.syntaxBuiltin },
    ['@constant.macro'] = { link = 'Keyword' },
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
      { fg = c.syntaxVariable },
      variable_style
    ),
    ['@variable.member'] = vim.tbl_extend(
      'force',
      { fg = c.mainText },
      variable_style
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
      { fg = c.syntaxFunction },
      type_style
    ),
    ['@keyword'] = { link = 'Keyword' },
    ['@keyword.import'] = { link = '@keyword' },
    ['@keyword.debug'] = { link = '@debug' },
    ['@namespace'] = { fg = c.syntaxNamespace },
    ['@module'] = { link = '@namespace' },
    ['@module.builtin'] = { link = '@type.builtin' },
    ['@annotation'] = { fg = c.syntaxDecorator },
    ['@debug'] = { fg = c.specialKeyword },
    ['@tag'] = { link = 'Tag' },
    ['@tag.builtin'] = { link = 'Tag' },
    ['@tag.delimiter'] = { fg = c.syntaxOperator },
    ['@tag.attribute'] = { fg = c.syntaxVariable },
    ['@tag.jsx.element'] = { fg = c.syntaxFunction },
    ['@attribute'] = { fg = c.syntaxDecorator },
    ['@attribute.builtin'] = { link = '@attribute' },
    ['@error'] = { link = 'Error' },
    ['@warning'] = { link = 'WarningMsg' },
    ['@info'] = { fg = c.syntaxFunction },
    ['@label.json'] = { fg = c.syntaxFunction },
    ['@label.help'] = { link = '@markup.link.url' },
    ['@markup.link.url.html'] = { underline = true },
    ['@markup.raw'] = { bg = 'NONE' },
    ['@markup.raw.block'] = { bg = 'NONE' },
    ['@text.literal'] = { bg = 'NONE' },
    ['@text.literal.block'] = { bg = 'NONE' },
    markdownCode = { bg = 'NONE' },
    markdownCodeBlock = { bg = 'NONE' },
    markdownCodeDelimiter = { bg = 'NONE' },
    markdownCodeInline = { bg = 'NONE' },
  }
end

return M
