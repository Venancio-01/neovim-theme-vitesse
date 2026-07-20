describe('vitesse colorscheme', function()
  it('setup does not error', function()
    assert.has_no.errors(function()
      require('vitesse').setup {}
    end)
  end)

  it('colorscheme loads without error', function()
    assert.has_no.errors(function()
      require('vitesse').colorscheme()
    end)
  end)

  it('sets colors_name', function()
    require('vitesse').colorscheme()
    assert.equals('vitesse', vim.g.colors_name)
  end)

  it('highlights import and export keywords', function()
    require('vitesse').colorscheme()
    local keyword_import =
      vim.api.nvim_get_hl(0, { name = '@keyword.import', link = true })
    assert.equals('@keyword', keyword_import.link)
  end)

  it('maps modern treesitter captures to semantic groups', function()
    require('vitesse').colorscheme()
    local expected_links = {
      ['@module'] = '@namespace',
      ['@module.builtin'] = '@type.builtin',
      ['@attribute.builtin'] = '@attribute',
      ['@keyword.debug'] = '@debug',
    }

    for capture, target in pairs(expected_links) do
      local highlight = vim.api.nvim_get_hl(0, { name = capture, link = true })
      assert.equals(target, highlight.link)
    end
  end)

  it('get_colors returns non-empty table', function()
    local colors = require('vitesse').get_colors()
    assert.is_table(colors)
    assert.is_not_nil(colors.mainText)
    assert.is_not_nil(colors.editorBackground)
  end)

  it('all 5 variants load', function()
    for _, variant in ipairs {
      'dark',
      'dark-soft',
      'black',
      'light',
      'light-soft',
    } do
      assert.has_no.errors(function()
        require('vitesse').setup { theme = variant }
        require('vitesse').colorscheme()
      end)
    end
  end)

  it('auto theme follows background through the colorscheme command', function()
    vim.o.background = 'light'
    vim.g.vitesse_theme = nil
    require('vitesse').setup { theme = 'auto' }
    vim.cmd.colorscheme 'vitesse'

    local colors = require('vitesse').get_colors()
    assert.equals('#ffffff', colors.editorBackground)
  end)

  it('transparent mode works', function()
    require('vitesse').setup { transparent = true }
    require('vitesse').colorscheme()
    local normal = vim.api.nvim_get_hl(0, { name = 'Normal' })
    assert.equals('NONE', normal.bg or 'NONE')
  end)

  it('dim_inactive reduces contrast for dark and light themes', function()
    local function distance(color, background)
      local red = math.floor(color / 0x10000) % 0x100
      local green = math.floor(color / 0x100) % 0x100
      local blue = color % 0x100
      local bg_red = math.floor(background / 0x10000) % 0x100
      local bg_green = math.floor(background / 0x100) % 0x100
      local bg_blue = background % 0x100
      return math.abs(red - bg_red)
        + math.abs(green - bg_green)
        + math.abs(blue - bg_blue)
    end

    for _, theme in ipairs { 'dark', 'light' } do
      require('vitesse').setup { theme = theme, dim_inactive = 0.8 }
      require('vitesse').colorscheme()
      local normal = vim.api.nvim_get_hl(0, { name = 'Normal' })
      local normal_nc = vim.api.nvim_get_hl(0, { name = 'NormalNC' })
      assert.is_true(
        distance(normal_nc.fg, normal.bg) < distance(normal.fg, normal.bg)
      )
    end
  end)

  it('global style switches disable generated styles', function()
    require('vitesse').setup {
      no_bold = true,
      no_italic = true,
      no_underline = true,
      no_undercurl = true,
    }
    require('vitesse').colorscheme()

    local cases = {
      { name = 'FloatTitle', attribute = 'bold' },
      { name = '@lsp.mod.defaultLibrary', attribute = 'italic' },
      { name = '@markup.link.url', attribute = 'underline' },
      { name = 'DiagnosticUnderlineError', attribute = 'undercurl' },
    }
    for _, case in ipairs(cases) do
      local highlight = vim.api.nvim_get_hl(0, { name = case.name })
      assert.is_not_true(highlight[case.attribute])
    end
  end)

  it('applies per-category styles', function()
    require('vitesse').setup {
      styles = {
        comments = { bold = true, underline = true },
        booleans = { italic = true },
        properties = { bold = true },
      },
    }
    require('vitesse').colorscheme()

    local comment = vim.api.nvim_get_hl(0, { name = 'Comment' })
    local boolean = vim.api.nvim_get_hl(0, { name = 'Boolean' })
    local property = vim.api.nvim_get_hl(0, { name = '@property' })
    assert.is_true(comment.bold)
    assert.is_true(comment.underline)
    assert.is_true(boolean.italic)
    assert.is_true(property.bold)
  end)

  it('overrides work', function()
    require('vitesse').setup {
      overrides = { Comment = { fg = '#ff0000' } },
    }
    require('vitesse').colorscheme()
    local comment = vim.api.nvim_get_hl(0, { name = 'Comment' })
    assert.equals(0xff0000, comment.fg)
  end)

  it('on_colors callback works', function()
    require('vitesse').setup {
      on_colors = function(colors)
        colors.mainText = '#111111'
      end,
    }
    require('vitesse').colorscheme()
    local colors = require('vitesse').get_colors()
    assert.equals('#111111', colors.mainText)
  end)

  it('builds deterministic cache keys for integration options', function()
    local cache = require 'vitesse.cache'
    local config = require 'vitesse.config'

    require('vitesse').setup {
      integrations = { telescope = { enabled = true } },
    }
    local first = cache.get_key(config)
    require('vitesse').setup {
      integrations = { telescope = { enabled = true } },
    }
    local second = cache.get_key(config)

    assert.equals(first, second)
  end)

  it('includes all style attributes in cache keys', function()
    local cache = require 'vitesse.cache'
    local config = require 'vitesse.config'

    require('vitesse').setup {
      styles = { comments = { underline = false } },
    }
    local without_underline = cache.get_key(config)
    require('vitesse').setup {
      styles = { comments = { underline = true } },
    }
    local with_underline = cache.get_key(config)

    assert.is_not.equals(without_underline, with_underline)
  end)

  it('terminal colors are set', function()
    require('vitesse').setup { terminal_colors = true }
    require('vitesse').colorscheme()
    assert.is_not_nil(vim.g.terminal_color_0)
    assert.is_not_nil(vim.g.terminal_color_15)
  end)
end)
