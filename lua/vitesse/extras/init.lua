local M = {}

local palette_keys = {
  'editorBackground',
  'mainText',
  'menuOptionBackground',
  'windowBorder',
  'selectionBackground',
  'searchHighlightBackground',
  'syntaxError',
  'successText',
  'warningEmphasis',
  'syntaxFunction',
  'syntaxKeyword',
  'syntaxNumber',
  'syntaxType',
  'syntaxCyan',
  'syntaxMagenta',
  'linkText',
  'commentText',
  'inactiveText',
  'errorText',
  'stringText',
  'warningText',
  'syntaxOperator',
  'foregroundEmphasis',
  'terminalBrightBlack',
  'terminalBrightWhite',
  'blue',
}

local variants = { 'dark', 'dark-soft', 'black', 'light', 'light-soft' }

function M.get_ansi(colors)
  return {
    black = colors.editorBackground,
    red = colors.syntaxError,
    green = colors.syntaxKeyword,
    yellow = colors.warningEmphasis,
    blue = colors.blue,
    magenta = colors.syntaxMagenta,
    cyan = colors.syntaxCyan,
    -- Opaque composite of the reference alpha foreground.
    white = colors.mainText,
    brightBlack = colors.terminalBrightBlack,
    brightRed = colors.syntaxError,
    brightGreen = colors.syntaxKeyword,
    brightYellow = colors.warningEmphasis,
    brightBlue = colors.blue,
    brightMagenta = colors.syntaxMagenta,
    brightCyan = colors.syntaxCyan,
    brightWhite = colors.terminalBrightWhite,
  }
end

function M.get_palette(variant)
  -- load colorscheme fresh for each variant
  local config = require 'vitesse.config'
  setmetatable(config, { __index = config.defaults })
  config.theme = variant
  local colorscheme = require 'vitesse.colorscheme'
  colorscheme.refresh()
  local colors = {}
  for _, k in ipairs(palette_keys) do
    colors[k] = colorscheme[k]
  end
  colors.ansi = M.get_ansi(colors)
  return colors
end

function M.generate(name, template_fn)
  for _, variant in ipairs(variants) do
    local colors = M.get_palette(variant)
    local content = template_fn(colors, variant)
    local suffix = variant == 'dark' and '' or ('-' .. variant)
    local dir = 'extras/' .. name
    vim.fn.mkdir(dir, 'p')
    local path = dir .. '/' .. name .. suffix
    local file = io.open(path, 'w')
    if file then
      file:write(content)
      file:close()
      print('Generated: ' .. path)
    end
  end
end

function M.generate_all()
  local extras = {
    'alacritty',
    'kitty',
    'wezterm',
    'foot',
    'ghostty',
    'tmux',
    'fish',
    'starship',
    'fzf',
    'bat',
    'delta',
    'lazygit',
    'windows-terminal',
  }
  for _, name in ipairs(extras) do
    local ok, mod = pcall(require, 'vitesse.extras.' .. name)
    if ok and mod.template then
      M.generate(name, mod.template)
    else
      print('Skip: ' .. name .. ' (no template)')
    end
  end
end

return M
