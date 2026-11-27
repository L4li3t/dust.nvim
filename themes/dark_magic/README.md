# dark_magic

A Neovim port of **dark_magic** from
[`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes/blob/main/themes/dark_magic.toml).

Near-black indigo canvas, lavender keywords, cyan functions, mint variables, and a peach
operator. Part of the [dust.nvim collection](../..).

![dark_magic preview](../../assets/previews/dark_magic.png)

## Credit

Original Helix theme and palette by **dustmite** ([@lostnthought](https://github.com/lostnthought)).
Upstream does not declare a license. This Neovim port is by
[L4li3t](https://github.com/L4li3t). The MIT license covers the port's Lua code and
documentation, not the original palette.

Upstream inherits Helix's default background. This port uses `#0F0F17`, taken from the
theme's own `ui.gutter_background`, as the canvas.

## Install

lazy.nvim:

```lua
{
  "L4li3t/dust.nvim",
  priority = 1000,
  config = function()
    require("dark_magic").setup({})
    vim.cmd.colorscheme("dark_magic")
  end,
}
```

packer.nvim:

```lua
use({
  "L4li3t/dust.nvim",
  config = function()
    require("dark_magic").setup({})
    vim.cmd.colorscheme("dark_magic")
  end,
})
```

vim-plug:

```vim
Plug 'L4li3t/dust.nvim'
colorscheme dark_magic
```

Use only this theme from a manual clone:

```lua
{
  dir = vim.fn.expand("~/dust.nvim/themes/dark_magic"),
  name = "dark_magic",
  priority = 1000,
  config = function()
    require("dark_magic").setup({})
    vim.cmd.colorscheme("dark_magic")
  end,
}
```

`setup()` is optional. A bare `:colorscheme dark_magic` loads the defaults.

## Configuration

```lua
require("dark_magic").setup({
  transparent = false,
  dim_inactive = false,
  terminal_colors = true,
  undercurl = true,
  italic_inlay = false,
  styles = {
    comments = "italic",
    keywords = "none",
    functions = "none",
    types = "none",
    strings = "italic",
    constants = "none",
    errors = "bold",
  },
})
vim.cmd.colorscheme("dark_magic")
```

## Palette

| Role | Hex | Used for |
|---|---|---|
| `bg` | `#0F0F17` | Editor background |
| `bg_alt` | `#0A0A10` | Inactive windows |
| `surface` | `#1B1B28` | Floats, statusline |
| `line` | `#313244` | Splits, borders, indent guides |
| `fg` | `#BBCCEE` | Text |
| `muted` | `#8899BB` | Dim text |
| `linenr` | `#424260` | Line numbers |
| `comment` | `#7A8AA6` | Comments |
| `keyword` | `#CFA3F5` | Keywords, types, attributes |
| `func` | `#6BC7F5` | Functions, constructors, labels |
| `string` | `#DB6797` | Strings, italic |
| `number` | `#B4F09E` | Numbers |
| `constant` | `#F5C2E7` | Constants, parameters, members |
| `boolean` | `#6BC7F5` | Booleans, builtin constants |
| `variable` | `#66EEAA` | Variables, tags |
| `operator` | `#FF9D62` | Operators |
| `selection` | `#424260` | Visual selection |
| `highlight` | `#313244` | Cursor line, color column |
| `bufferline_active` | `#6BC7F5` | Active bufferline entry |
| `accent` | `#66EEAA` | Cursor line number, menus |
| `error` | `#F38BA8` | Errors |
| `warning` | `#FAB387` | Warnings |

Full table: [`lua/dark_magic/palette.lua`](lua/dark_magic/palette.lua).

## Integrations

```lua
require("lualine").setup({ options = { theme = "dark_magic" } })
require("bufferline").setup({ highlights = require("dark_magic").bufferline })
```

Groups are included for Tree-sitter, LSP, Telescope, nvim-cmp, blink.cmp, gitsigns,
lazy.nvim, mason, which-key, indent-blankline, nvim-tree, neo-tree, bufferline,
nvim-notify, dashboard, trouble, vim-illuminate, and rainbow-delimiters.

## Design notes

- The upstream theme inherits Helix defaults and only overrides selected scopes. The
  port fills in the missing Neovim UI groups from the same palette.
- Variables and tags are mint; keywords and types are lavender; functions are cyan.
- Comments are italic by default, matching upstream `comment = { modifiers = ["italic"] }`.

## Smoke test

```bash
nvim --headless --noplugin -u NONE \
  -c "set rtp+=themes/dark_magic" \
  -c "luafile themes/dark_magic/scripts/smoke.lua" \
  -c "qa"
```

Expected output: `dark_magic smoke OK`.
