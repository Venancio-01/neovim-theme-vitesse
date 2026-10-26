local extras = require 'vitesse.extras'

local variants = { 'dark', 'dark-soft', 'black', 'light', 'light-soft' }
local ansi_templates = {
  'alacritty',
  'kitty',
  'wezterm',
  'foot',
  'ghostty',
  'windows-terminal',
}
local all_templates = {
  'alacritty',
  'kitty',
  'wezterm',
  'foot',
  'ghostty',
  'windows-terminal',
  'tmux',
  'fish',
  'starship',
  'fzf',
  'bat',
  'delta',
  'lazygit',
}

local dark_common = {
  red = '#cb7676',
  green = '#4d9375',
  yellow = '#e6cc77',
  blue = '#6394bf',
  magenta = '#d9739f',
  cyan = '#5eaab5',
  brightRed = '#cb7676',
  brightGreen = '#4d9375',
  brightYellow = '#e6cc77',
  brightBlue = '#6394bf',
  brightMagenta = '#d9739f',
  brightCyan = '#5eaab5',
}

local light_common = {
  red = '#ab5959',
  green = '#1e754f',
  yellow = '#bda437',
  blue = '#296aa3',
  magenta = '#a13865',
  cyan = '#2993a3',
  brightRed = '#ab5959',
  brightGreen = '#1e754f',
  brightYellow = '#bda437',
  brightBlue = '#296aa3',
  brightMagenta = '#a13865',
  brightCyan = '#2993a3',
}

local function ansi(base, overrides)
  return vim.tbl_extend('force', base, overrides)
end

-- White is the resolved foreground: the reference alpha is composited on bg.
local expected = {
  dark = ansi(dark_common, {
    black = '#121212',
    white = '#CECABE',
    brightBlack = '#777777',
    brightWhite = '#ffffff',
  }),
  ['dark-soft'] = ansi(dark_common, {
    black = '#222222',
    white = '#CFCBBF',
    brightBlack = '#777777',
    brightWhite = '#ffffff',
  }),
  black = ansi(dark_common, {
    black = '#000000',
    white = '#AFACA2',
    brightBlack = '#777777',
    brightWhite = '#ffffff',
  }),
  light = ansi(light_common, {
    black = '#ffffff',
    white = '#393a34',
    brightBlack = '#aaaaaa',
    brightWhite = '#dddddd',
  }),
  ['light-soft'] = ansi(light_common, {
    black = '#F1F0E9',
    white = '#393a34',
    brightBlack = '#aaaaaa',
    brightWhite = '#dddddd',
  }),
}

local function contains(haystack, needle, label)
  assert.is_true(haystack:find(needle, 1, true) ~= nil, label)
end

describe('vitesse extras', function()
  it('maps ANSI colors to the xterm reference', function()
    for _, variant in ipairs(variants) do
      local colors = extras.get_palette(variant).ansi
      for key, value in pairs(expected[variant]) do
        assert.equals(value, colors[key], variant .. ' ' .. key)
      end
    end
  end)

  it('generates every template for all 5 variants', function()
    for _, name in ipairs(all_templates) do
      local template = require('vitesse.extras.' .. name).template
      for _, variant in ipairs(variants) do
        local colors = extras.get_palette(variant)
        local output = template(colors, variant)
        assert.is_string(output, name .. ' ' .. variant)
        assert.is_true(#output > 0, name .. ' ' .. variant)
      end
    end
  end)

  it(
    'writes ANSI black, white and bright colors into terminal templates',
    function()
      for _, name in ipairs(ansi_templates) do
        local template = require('vitesse.extras.' .. name).template
        for _, variant in ipairs(variants) do
          local colors = extras.get_palette(variant)
          local output = template(colors, variant)
          for key, value in pairs(expected[variant]) do
            contains(output, value, name .. ' ' .. variant .. ' ' .. key)
          end
        end
      end
    end
  )

  it('emits valid Windows Terminal JSON with reference ANSI colors', function()
    local template = require('vitesse.extras.windows-terminal').template
    for _, variant in ipairs(variants) do
      local colors = extras.get_palette(variant)
      local output = vim.json.decode(template(colors, variant))
      assert.equals(colors.ansi.black, output.black)
      assert.equals(colors.ansi.white, output.white)
      assert.equals(colors.ansi.brightBlack, output.brightBlack)
      assert.equals(colors.ansi.brightGreen, output.brightGreen)
      assert.equals(colors.ansi.brightYellow, output.brightYellow)
      assert.equals(colors.ansi.brightWhite, output.brightWhite)
      assert.equals(colors.selectionBackground, output.selectionBackground)
    end
  end)

  it('uses corrected semantic aliases in non-ANSI templates', function()
    local colors = extras.get_palette 'dark'
    local bat = require('vitesse.extras.bat').template(colors, 'dark')
    contains(
      bat,
      'selection-background = "' .. colors.selectionBackground .. '"',
      'bat selection'
    )
    contains(
      bat,
      'name = "Keyword"\nscope = "keyword"\nstyle = { fg = "'
        .. colors.syntaxKeyword
        .. '" }',
      'bat keyword'
    )
    contains(
      bat,
      'name = "Number"\nscope = "constant.numeric"\nstyle = { fg = "'
        .. colors.syntaxNumber
        .. '" }',
      'bat number'
    )

    local fish = require('vitesse.extras.fish').template(colors, 'dark')
    contains(
      fish,
      'fish_color_selection --background=' .. colors.selectionBackground,
      'fish selection'
    )

    local fzf = require('vitesse.extras.fzf').template(colors, 'dark')
    contains(fzf, 'bg+:' .. colors.menuOptionBackground, 'fzf selection')

    local tmux = require('vitesse.extras.tmux').template(colors, 'dark')
    contains(tmux, 'status-left-style "fg=' .. colors.linkText, 'tmux accent')

    local lazygit = require('vitesse.extras.lazygit').template(colors, 'dark')
    contains(
      lazygit,
      'selectedLineBgColor:\n      - "' .. colors.menuOptionBackground,
      'lazygit selection'
    )

    local delta = require('vitesse.extras.delta').template(colors, 'dark')
    contains(delta, colors.successText, 'delta additions')
    contains(delta, colors.syntaxError, 'delta deletions')

    local starship = require('vitesse.extras.starship').template(colors, 'dark')
    contains(starship, colors.linkText, 'starship accent')
  end)
end)
