local M = {}

function M.highlights(c, config, utils)
  local resolve = utils.resolve_style
  local comment_style = resolve(config, 'comments')
  local keyword_style = resolve(config, 'keywords')
  local function_style = resolve(config, 'functions')
  local string_style = resolve(config, 'strings')
  local number_style = resolve(config, 'numbers')
  local boolean_style = resolve(config, 'booleans')
  local type_style = resolve(config, 'types')
  local operator_style = resolve(config, 'operators')
  local property_style = resolve(config, 'properties')
  local variable_style = resolve(config, 'variables')

  return {
    Comment = vim.tbl_extend('force', { fg = c.commentText }, comment_style),
    Constant = { fg = c.syntaxConstant },
    String = vim.tbl_extend('force', { fg = c.stringText }, string_style),
    Character = { fg = c.stringText },
    Number = vim.tbl_extend('force', { fg = c.syntaxNumber }, number_style),
    Boolean = vim.tbl_extend('force', { fg = c.syntaxKeyword }, boolean_style),
    Float = { link = 'Number' },
    Identifier = vim.tbl_extend('force', { fg = c.mainText }, variable_style),
    Function = vim.tbl_extend(
      'force',
      { fg = c.syntaxFunction },
      function_style
    ),
    Method = vim.tbl_extend('force', { fg = c.syntaxFunction }, function_style),
    Property = vim.tbl_extend(
      'force',
      { fg = c.syntaxProperty },
      property_style
    ),
    Field = { link = 'Property' },
    Parameter = vim.tbl_extend('force', { fg = c.mainText }, variable_style),
    Statement = { fg = c.syntaxKeyword },
    Conditional = { fg = c.syntaxKeyword },
    Repeat = { fg = c.syntaxKeyword },
    Label = { fg = c.syntaxFunction },
    Operator = vim.tbl_extend('force', { fg = c.syntaxError }, operator_style),
    Keyword = vim.tbl_extend('force', { fg = c.syntaxKeyword }, keyword_style),
    Exception = { fg = c.syntaxKeyword },
    PreProc = { link = 'Keyword' },
    Define = { fg = c.syntaxKeyword },
    Macro = { link = 'Define' },
    PreCondit = { fg = c.syntaxKeyword },
    Include = { link = 'Keyword' },
    Type = vim.tbl_extend('force', { fg = c.syntaxType }, type_style),
    Struct = vim.tbl_extend('force', { fg = c.syntaxType }, type_style),
    Class = vim.tbl_extend('force', { fg = c.syntaxClass }, type_style),
    Interface = vim.tbl_extend('force', { fg = c.syntaxInterface }, type_style),
    Attribute = { fg = c.syntaxVariable },
    Punctuation = { fg = c.syntaxOperator },
    Special = { fg = c.syntaxOperator },
    SpecialChar = { fg = c.stringText },
    Tag = { fg = c.syntaxKeyword },
    Regex = { fg = c.syntaxRegex },
    Delimiter = { fg = c.syntaxOperator },
    Debug = { fg = c.specialKeyword },
    Underlined = { underline = not config.no_underline },
    Bold = { bold = not config.no_bold },
    Italic = { italic = not config.no_italic },
    Ignore = { fg = c.editorBackground },
    Error = { link = 'ErrorMsg' },
    Todo = { fg = c.warningText, bold = not config.no_bold },
  }
end

return M
