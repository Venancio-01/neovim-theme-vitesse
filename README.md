# Vitesse Neovim Theme

A Neovim colorscheme port of [antfu/vscode-theme-vitesse](https://github.com/antfu/vscode-theme-vitesse), featuring a green/teal-accented palette with 5 variants.

## Features

- 5 theme variants: `dark`, `dark-soft`, `black`, `light`, `light-soft`
- Each variant has a direct entry: `:colorscheme vitesse`, `vitesse-dark`, `vitesse-dark-soft`, `vitesse-black`, `vitesse-light`, or `vitesse-light-soft`
- 400+ highlight groups covering core Neovim UI, Treesitter, LSP semantic tokens, and diagnostics
- 31+ plugin integrations (telescope, gitsigns, neo-tree, nvim-cmp, blink.cmp, dropbar.nvim, nvim-tree, fzf-lua, glance, diffview, rainbow-delimiters, which-key, trouble, noice, flash, nvim-notify, render-markdown, indent-blankline, lspsaga, lazy.nvim, mason.nvim, dashboard-nvim, oil.nvim, nvim-dap, mini.nvim, fidget.nvim, nvim-navic, vim-illuminate, hop/leap, copilot, aerial.nvim, snacks.nvim)
- Terminal colors (16 ANSI colors matching the VS Code theme)
- 13 terminal/tool export templates use the same ANSI mapping for all 5 variants
- tiny-inline-diagnostic inherits the `Diagnostic*` colors; it needs no separate toggle
- Lualine theme
- Treesitter query extensions for 15 languages (C, C++, Elixir, Go, Java, JavaScript, Kotlin, Lua, PHP, Python, Ruby, Rust, Swift, TypeScript, Zig)

## Requirements

- Neovim 0.9+

## Installation

### lazy.nvim

```lua
{
  'qshan-li/neovim-theme-vitesse',
  lazy = false,
  priority = 1000,
  config = function()
    require('vitesse').setup({
      -- optional config
    })
    vim.cmd.colorscheme 'vitesse'
  end,
}
```

### packer.nvim

```lua
use {
  'qshan-li/neovim-theme-vitesse',
  config = function()
    require('vitesse').setup({})
    vim.cmd.colorscheme 'vitesse'
  end,
}
```

## Configuration

All keys are optional. The following shows every available option with its default:

```lua
require('vitesse').setup({
  theme = 'auto',           -- 'auto' | 'dark' | 'dark-soft' | 'black' | 'light' | 'light-soft'
  transparent = false,      -- enable transparent background
  dim_inactive = false,     -- false | true | number between 0 and 1
  terminal_colors = true,   -- set terminal colors
  no_italic = false,        -- disable generated italics
  no_bold = false,          -- disable generated bold styles
  no_underline = false,     -- disable generated underlines
  no_undercurl = false,     -- disable generated undercurls

  italics = {               -- per-category italic control
    comments = false,
    keywords = false,
    functions = false,
    strings = false,
    variables = false,
    bufferline = false,
  },

  styles = {                -- per-category style control
    comments = {},
    keywords = {},
    functions = {},
    strings = {},
    variables = {},
    numbers = {},
    booleans = {},
    types = {},
    operators = {},
    properties = {},
  },

  on_colors = nil,          -- function(colors) callback to modify palette
  on_highlights = nil,      -- function(highlights, colors) callback to modify highlights
  overrides = {},           -- table or function returning highlight overrides

  integrations = {          -- enable/disable integrations
    telescope = true,
    gitsigns = true,
    which_key = true,
    neo_tree = true,
    trouble = true,
    noice = true,
    flash = true,
    notify = true,
    render_markdown = true,
    indent_blankline = true,
    lspsaga = true,
    lazy = true,
    mason = true,
    dashboard = true,
    oil = true,
    dap = true,
    mini = true,
    fidget = true,
    navic = true,
    illuminate = true,
    hop = true,
    copilot = true,
    aerial = true,
    snacks = true,
    blink_cmp = true,
    dropbar = true,
    nvim_tree = true,
    fzf_lua = true,
    glance = true,
    diffview = true,
    rainbow_delimiters = true,
  },
})
```

Each `styles` entry accepts Neovim highlight attributes such as `italic`,
`bold`, `underline`, and `undercurl`. Explicit `styles` values override the
legacy `italics` table. `overrides` and `on_highlights` run last, so they can
intentionally re-enable a style disabled by a global switch.

The defaults follow VS Code: comments, keywords, functions, strings, and
variables are upright. Numbers are upright and not bold. Set `italics` or
`styles` explicitly to restore a style.

### Bufferline.nvim

To use the theme with [bufferline.nvim](https://github.com/akinsho/bufferline.nvim):

```lua
require('bufferline').setup({
  highlights = require('vitesse').bufferline.highlights,
})
```

### Lualine

The lualine theme is auto-discovered by path convention. No extra configuration needed -- just set your lualine theme to `'vitesse'`.

## Palette

The palette defines 55 semantic color keys. Values follow the VS Code theme
for both dark and light variants. Some keys use 9-character hex
(`#RRGGBBAA`) and are alpha-blended against the variant background at load
time.

### UI keys

| Key | Description |
|-----|-------------|
| `editorBackground` | Main editor background |
| `sidebarBackground` | Sidebar background |
| `popupBackground` | Popup menu background |
| `floatingWindowBackground` | Floating window background |
| `menuOptionBackground` | Selected menu option background |
| `mainText` | Primary text color |
| `emphasisText` | Emphasized text and active line number |
| `commandText` | Command-line text |
| `inactiveText` | Inactive/dimmed text |
| `disabledText` | Disabled text |
| `lineNumberText` | Line numbers |
| `selectedText` | Selected text |
| `inactiveSelectionText` | Inactive selection text |
| `selectionBackground` | Visual selection background |
| `selectionBackgroundInactive` | Inactive visual selection background |
| `searchBackground` | Current search match background |
| `searchHighlightBackground` | Other search match background |
| `matchParenBackground` | Matched bracket background |
| `windowBorder` | Window borders |
| `focusedBorder` | Focused window border |
| `emphasizedBorder` | Emphasized border |
| `errorText` | Error text |
| `warningText` | Warning text |
| `linkText` | Links and Markdown primary accent (teal) |
| `commentText` | Comments |
| `stringText` | Strings |
| `successText` | Success indicators |
| `warningEmphasis` | Warning emphasis (yellow) |
| `specialKeyword` | Special keywords (pink) |
| `syntaxOperator` | Operators, punctuation, inlay hints (gray) |
| `foregroundEmphasis` | Foreground emphasis |
| `terminalGray` | Terminal gray |
| `blue` | Blue accent and information diagnostics |
| `diffInsertedBackground` | Inserted diff background |
| `diffRemovedBackground` | Removed diff background |

### Syntax keys

| Key | Description |
|-----|-------------|
| `syntaxFunction` | Functions, methods (green) |
| `syntaxError` | Errors, operators, builtins (red) |
| `syntaxKeyword` | Keywords, booleans, tags (teal) |
| `syntaxVariable` | Variables, tag attributes (gold-brown) |
| `syntaxNumber` | Numbers (cyan) |
| `syntaxConstant` | Constants, enum members (orange-brown) |
| `syntaxClass` | Classes (blue-purple) |
| `syntaxInterface` | Interfaces and LSP `type` (cyan-blue) |
| `syntaxType` | Types, structs, enums (teal-green) |
| `syntaxBuiltin` | Builtins, storage qualifiers (red) |
| `syntaxProperty` | Properties, fields, keys (gold) |
| `syntaxNamespace` | Namespaces, modules (pink) |
| `syntaxDecorator` | Decorators, annotations (gray-pink) |
| `syntaxRegex` | Regular expressions (orange-brown) |
| `syntaxCyan` | ANSI cyan accent |
| `syntaxMagenta` | ANSI magenta accent |

### Terminal keys

| Key | Description |
|-----|-------------|
| `terminalBlack` | ANSI black (`#393a34` dark, `#121212` light) |
| `terminalWhite` | ANSI white (`#dbd7ca`) |
| `terminalBrightBlack` | ANSI bright black |
| `terminalBrightWhite` | ANSI bright white |

Terminal red, green, yellow, blue, magenta, and cyan reuse
`syntaxError`, `syntaxKeyword`, `warningEmphasis`, `blue`, `syntaxMagenta`,
and `syntaxCyan`. Bright variants reuse the same six keys.

## Integrations

**Built-in** (always active): bufferline.nvim, nvim-cmp

**Toggleable** via `config.integrations` (all enabled by default):

| Plugin | Key |
|--------|-----|
| telescope.nvim | `telescope` |
| gitsigns.nvim | `gitsigns` |
| which-key.nvim | `which_key` |
| neo-tree.nvim | `neo_tree` |
| trouble.nvim | `trouble` |
| noice.nvim | `noice` |
| flash.nvim | `flash` |
| nvim-notify | `notify` |
| render-markdown.nvim | `render_markdown` |
| indent-blankline.nvim | `indent_blankline` |
| lspsaga.nvim | `lspsaga` |
| lazy.nvim | `lazy` |
| mason.nvim | `mason` |
| dashboard-nvim | `dashboard` |
| oil.nvim | `oil` |
| nvim-dap | `dap` |
| mini.nvim | `mini` |
| fidget.nvim | `fidget` |
| nvim-navic | `navic` |
| vim-illuminate | `illuminate` |
| hop.nvim / leap.nvim | `hop` |
| copilot.vim | `copilot` |
| aerial.nvim | `aerial` |
| snacks.nvim | `snacks` |
| blink.cmp | `blink_cmp` |
| dropbar.nvim | `dropbar` |
| nvim-tree.lua | `nvim_tree` |
| fzf-lua | `fzf_lua` |
| glance.nvim | `glance` |
| diffview.nvim | `diffview` |
| rainbow-delimiters.nvim | `rainbow_delimiters` |

tiny-inline-diagnostic is supported through the `Diagnostic*` groups. It has
no separate toggle because the plugin derives its colors from those groups.

## API

```lua
local theme = require('vitesse')

-- Setup configuration (call before colorscheme)
theme.setup({ ... })

-- Apply colorscheme
theme.colorscheme()

-- Get resolved palette colors
local colors = theme.get_colors()
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Format code with StyLua: `stylua .`
4. Test all 5 variants load without errors
5. Submit a pull request

The dev environment uses [direnv](https://direnv.net/) + Nix. Entering the project directory activates an isolated `NVIM_APPNAME=vitesse` shell. Run `nvim -u init.lua` to bootstrap lazy.nvim and load the theme for live testing.

## Acknowledgements

This project is a Neovim port of [antfu/vscode-theme-vitesse](https://github.com/antfu/vscode-theme-vitesse), a Visual Studio Code theme created by [Anthony Fu](https://github.com/antfu). The color palette and design language are derived from his original work.

## License

[MIT](LICENSE)
