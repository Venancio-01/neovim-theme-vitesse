local function color(hex)
  return tonumber(hex:sub(2), 16)
end

local function highlight(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function assert_fg(name, expected)
  assert.equals(color(expected), highlight(name).fg, name .. ' foreground')
end

local function assert_bg(name, expected)
  assert.equals(color(expected), highlight(name).bg, name .. ' background')
end

local function load(theme)
  require('vitesse').setup { theme = theme }
  require('vitesse').colorscheme()
end

describe('vitesse alignment', function()
  it('maps core syntax semantics in dark', function()
    load 'dark'
    local expected = {
      Function = '#80a665',
      Method = '#80a665',
      Boolean = '#4d9375',
      Keyword = '#4d9375',
      Property = '#b8a965',
      ['@property'] = '#b8a965',
      ['@field'] = '#b8a965',
      Tag = '#4d9375',
      ['@tag.jsx.element'] = '#4d9375',
      ['@tag.delimiter'] = '#666666',
      ['@punctuation.delimiter'] = '#666666',
      ['@markup.heading.1'] = '#4d9375',
      ['@markup.list'] = '#d4976c',
      ['@markup.raw'] = '#4d9375',
      ['@markup.link.url'] = '#4d9375',
      ['@constant.macro'] = '#c99076',
      ['@type.qualifier'] = '#cb7676',
    }
    for name, fg in pairs(expected) do
      assert_fg(name, fg)
    end
    assert.is_true(highlight('@markup.heading.1').bold)
  end)

  it('maps core syntax semantics in light', function()
    load 'light'
    local expected = {
      Function = '#59873a',
      Method = '#59873a',
      Boolean = '#1e754f',
      Keyword = '#1e754f',
      Property = '#998418',
      ['@property'] = '#998418',
      ['@field'] = '#998418',
      Tag = '#1e754f',
      ['@tag.jsx.element'] = '#1e754f',
      ['@tag.delimiter'] = '#999999',
      ['@punctuation.delimiter'] = '#999999',
      ['@markup.heading.1'] = '#1c6b48',
      ['@markup.list'] = '#a65e2b',
      ['@markup.raw'] = '#1c6b48',
      ['@markup.link.url'] = '#1c6b48',
      ['@constant.macro'] = '#a65e2b',
      ['@type.qualifier'] = '#ab5959',
    }
    for name, fg in pairs(expected) do
      assert_fg(name, fg)
    end
  end)

  it(
    'distinguishes LSP type, interface, class, namespace and property',
    function()
      load 'dark'
      assert_fg('@lsp.type.type', '#5d99a9')
      assert_fg('@lsp.type.interface', '#5d99a9')
      assert_fg('@lsp.type.class', '#6872ab')
      assert_fg('@lsp.type.namespace', '#db889a')
      assert_fg('@lsp.type.property', '#b8a965')

      load 'light'
      assert_fg('@lsp.type.type', '#2e808f')
      assert_fg('@lsp.type.interface', '#2e808f')
      assert_fg('@lsp.type.class', '#5a6aa6')
      assert_fg('@lsp.type.namespace', '#b05a78')
      assert_fg('@lsp.type.property', '#998418')
    end
  )

  it('maps Aerial icons to semantic colors', function()
    load 'dark'
    local dark = {
      AerialArrayIcon = '#5da994',
      AerialBooleanIcon = '#4d9375',
      AerialClassIcon = '#6872ab',
      AerialConstantIcon = '#c99076',
      AerialEnumMemberIcon = '#c99076',
      AerialEnumIcon = '#5da994',
      AerialStructIcon = '#5da994',
      AerialObjectIcon = '#5da994',
      AerialTypeParameterIcon = '#5da994',
      AerialFieldIcon = '#b8a965',
      AerialPropertyIcon = '#b8a965',
      AerialKeyIcon = '#b8a965',
      AerialInterfaceIcon = '#5d99a9',
      AerialNumberIcon = '#4c9a91',
      AerialNamespaceIcon = '#db889a',
      AerialModuleIcon = '#db889a',
      AerialPackageIcon = '#db889a',
      AerialNullIcon = '#cb7676',
      AerialVariableIcon = '#bd976a',
    }
    for name, fg in pairs(dark) do
      assert_fg(name, fg)
    end

    load 'light'
    local light = {
      AerialArrayIcon = '#2e8f82',
      AerialBooleanIcon = '#1e754f',
      AerialClassIcon = '#5a6aa6',
      AerialConstantIcon = '#a65e2b',
      AerialEnumMemberIcon = '#a65e2b',
      AerialEnumIcon = '#2e8f82',
      AerialStructIcon = '#2e8f82',
      AerialObjectIcon = '#2e8f82',
      AerialTypeParameterIcon = '#2e8f82',
      AerialFieldIcon = '#998418',
      AerialPropertyIcon = '#998418',
      AerialKeyIcon = '#998418',
      AerialInterfaceIcon = '#2e808f',
      AerialNumberIcon = '#2f798a',
      AerialNamespaceIcon = '#b05a78',
      AerialModuleIcon = '#b05a78',
      AerialPackageIcon = '#b05a78',
      AerialNullIcon = '#ab5959',
      AerialVariableIcon = '#b07d48',
    }
    for name, fg in pairs(light) do
      assert_fg(name, fg)
    end
  end)

  it('maps navigation kind icons to semantic colors', function()
    load 'dark'
    local dark = {
      NavicIconsArray = '#5da994',
      NavicIconsPackage = '#db889a',
      NavicIconsNull = '#cb7676',
      DropBarIconKindArray = '#5da994',
      DropBarIconKindPackage = '#db889a',
      DropBarIconKindNull = '#cb7676',
    }
    for name, fg in pairs(dark) do
      assert_fg(name, fg)
    end

    load 'light'
    local light = {
      NavicIconsArray = '#2e8f82',
      NavicIconsPackage = '#b05a78',
      NavicIconsNull = '#ab5959',
      DropBarIconKindArray = '#2e8f82',
      DropBarIconKindPackage = '#b05a78',
      DropBarIconKindNull = '#ab5959',
    }
    for name, fg in pairs(light) do
      assert_fg(name, fg)
    end
  end)

  it('uses blue info and green hint in plugin integrations', function()
    local function check(fg_info, fg_hint)
      assert_fg('TroubleInformation', fg_info)
      assert_fg('TroubleTextInformation', fg_info)
      assert_fg('TroubleHint', fg_hint)
      assert_fg('TroubleTextHint', fg_hint)
      assert_fg('NotifyINFOIcon', fg_info)
      assert_fg('NotifyINFOTitle', fg_info)
      assert_fg('SnacksNotifierInfo', fg_info)

      local bufferline = require('vitesse').bufferline.highlights
      for _, name in ipairs {
        'info',
        'info_visible',
        'info_selected',
        'info_diagnostic',
        'info_diagnostic_visible',
        'info_diagnostic_selected',
      } do
        assert.equals(fg_info, bufferline[name].fg, name)
      end
      for _, name in ipairs {
        'hint',
        'hint_visible',
        'hint_selected',
        'hint_diagnostic',
        'hint_diagnostic_visible',
        'hint_diagnostic_selected',
      } do
        assert.equals(fg_hint, bufferline[name].fg, name)
      end
    end

    load 'dark'
    check('#6394bf', '#4d9375')

    load 'light'
    check('#296aa3', '#1e754f')
  end)

  it('uses reference UI backgrounds in dark', function()
    load 'dark'
    assert_bg('Pmenu', '#181818')
    assert_bg('PmenuSel', '#181818')
    assert_bg('Visual', '#272727')
    assert_bg('VisualNOS', '#202020')
    assert_bg('Search', '#4b442d')
    assert_bg('CurSearch', '#2e2b1f')
    assert_bg('MatchParen', '#19221e')
    assert_fg('CursorLineNr', '#bfbaaa')
    assert_fg('DiagnosticInfo', '#6394bf')
    assert_fg('DiagnosticHint', '#4d9375')
    assert_fg('LspInlayHint', '#666666')
    assert_bg('LspInlayHint', '#181818')
    assert_bg('LspReferenceText', '#202020')
    assert_bg('DiffAdd', '#253a31')
    assert_bg('DiffDelete', '#422828')
    assert_bg('DiffChange', '#212931')
    assert_bg('DiffText', '#2a3946')
  end)

  it('uses reference UI backgrounds in light', function()
    load 'light'
    assert_bg('Pmenu', '#f7f7f7')
    assert_bg('PmenuSel', '#f7f7f7')
    assert_bg('Visual', '#eaeaea')
    assert_bg('VisualNOS', '#f1f1f1')
    assert_bg('Search', '#f5ebc9')
    assert_bg('CurSearch', '#f8f1db')
    assert_bg('MatchParen', '#e3ece8')
    assert_fg('CursorLineNr', '#4e4f47')
    assert_fg('DiagnosticInfo', '#296aa3')
    assert_fg('DiagnosticHint', '#1e754f')
    assert_fg('LspInlayHint', '#999999')
    assert_bg('LspInlayHint', '#f7f7f7')
    assert_bg('LspReferenceText', '#f1f1f1')
    assert_bg('DiffAdd', '#d4e3dd')
    assert_bg('DiffDelete', '#ead5d5')
    assert_bg('DiffChange', '#d8e4ee')
    assert_bg('DiffText', '#bfd2e3')
  end)

  it('uses reference ANSI colors in dark', function()
    load 'dark'
    local expected = {
      '#393a34',
      '#cb7676',
      '#4d9375',
      '#e6cc77',
      '#6394bf',
      '#d9739f',
      '#5eaab5',
      '#dbd7ca',
      '#777777',
      '#cb7676',
      '#4d9375',
      '#e6cc77',
      '#6394bf',
      '#d9739f',
      '#5eaab5',
      '#ffffff',
    }
    for index, fg in ipairs(expected) do
      assert.equals(fg, vim.g['terminal_color_' .. (index - 1)])
    end
  end)

  it('uses reference ANSI colors in light', function()
    load 'light'
    local expected = {
      '#121212',
      '#ab5959',
      '#1e754f',
      '#bda437',
      '#296aa3',
      '#a13865',
      '#2993a3',
      '#dbd7ca',
      '#aaaaaa',
      '#ab5959',
      '#1e754f',
      '#bda437',
      '#296aa3',
      '#a13865',
      '#2993a3',
      '#dddddd',
    }
    for index, fg in ipairs(expected) do
      assert.equals(fg, vim.g['terminal_color_' .. (index - 1)])
    end
  end)

  it('defaults to no italics and no bold numbers', function()
    load 'dark'
    for _, name in ipairs {
      'Comment',
      'Keyword',
      'Function',
      'String',
      '@variable',
      'Number',
    } do
      assert.is_not_true(highlight(name).italic, name)
      if name == 'Number' then
        assert.is_not_true(highlight(name).bold, name)
      end
    end
  end)

  it('honors explicit styles over VSCode defaults', function()
    require('vitesse').setup {
      theme = 'dark',
      styles = {
        comments = { italic = true },
        numbers = { bold = true },
      },
    }
    require('vitesse').colorscheme()
    assert.is_true(highlight('Comment').italic)
    assert.is_true(highlight('Number').bold)
  end)

  it('loads soft colorscheme entries', function()
    require('vitesse').setup { theme = 'auto' }
    vim.cmd.colorscheme 'vitesse-dark-soft'
    assert.equals('vitesse-dark-soft', vim.g.colors_name)
    assert_bg('Normal', '#222222')

    require('vitesse').setup { theme = 'auto' }
    vim.cmd.colorscheme 'vitesse-light-soft'
    assert.equals('vitesse-light-soft', vim.g.colors_name)
    assert_bg('Normal', '#f1f0e9')
  end)

  it('exposes the 55 palette keys documented in README', function()
    load 'dark'
    local count = 0
    for name, value in pairs(require('vitesse').get_colors()) do
      local is_palette = name ~= 'standardBlack'
        and name ~= 'standardWhite'
        and name ~= 'variant'
      if is_palette and type(value) == 'string' then
        count = count + 1
      end
    end
    assert.equals(55, count)
  end)

  it('defines practical plugin integration colors', function()
    load 'dark'
    assert_bg('BlinkCmpMenu', '#121212')
    assert_fg('BlinkCmpKindClass', '#6872ab')
    assert_bg('NvimTreeNormal', '#121212')
    assert_bg('FzfLuaNormal', '#121212')
    assert_bg('GlanceListNormal', '#121212')
    assert_bg('DiffviewNormal', '#121212')
    assert_fg('RainbowDelimiterRed', '#cb7676')
    assert_fg('DropBarIconKindInterface', '#5d99a9')
    assert_fg('DapUIType', '#5da994')
  end)
end)
