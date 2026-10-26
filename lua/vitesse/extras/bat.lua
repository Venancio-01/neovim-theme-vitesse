local M = {}

function M.template(c, variant)
  local lines = {
    '# Vitesse ' .. variant .. ' for bat',
    'name = "Vitesse ' .. variant .. '"',
    '',
    '[colors]',
    'foreground = "' .. c.mainText .. '"',
    'background = "' .. c.editorBackground .. '"',
    'selection-background = "' .. c.selectionBackground .. '"',
  }

  local scopes = {
    { name = 'Comment', scope = 'comment', fg = c.commentText },
    { name = 'String', scope = 'string', fg = c.stringText },
    { name = 'Number', scope = 'constant.numeric', fg = c.syntaxNumber },
    { name = 'Keyword', scope = 'keyword', fg = c.syntaxKeyword },
    {
      name = 'Function',
      scope = 'entity.name.function',
      fg = c.syntaxFunction,
    },
    { name = 'Type', scope = 'entity.name.type', fg = c.syntaxType },
    { name = 'Operator', scope = 'keyword.operator', fg = c.syntaxError },
  }

  for _, s in ipairs(scopes) do
    table.insert(lines, '')
    table.insert(lines, '[[colors.scopes]]')
    table.insert(lines, 'name = "' .. s.name .. '"')
    table.insert(lines, 'scope = "' .. s.scope .. '"')
    table.insert(lines, 'style = { fg = "' .. s.fg .. '" }')
  end

  return table.concat(lines, '\n') .. '\n'
end

return M
