# utena

A Neovim port of **utena** from
[`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes/blob/main/themes/utena.toml).

Charcoal canvas, steel-green keywords, blue functions, oxblood strings, pink accents,
and a gold operator. Part of the [dust.nvim collection](../..).

![utena preview](../../assets/previews/utena.png)

## Credit

Original Helix theme and palette by **dustmite** ([@lostnthought](https://github.com/lostnthought)).
Upstream does not declare a license. This Neovim port is by
[L4li3t](https://github.com/L4li3t). The MIT license covers the port's Lua code and
documentation, not the original palette.

Upstream leaves `ui.background` unset. This port uses `#101114`, a neutral charcoal
derived from the theme's steel palette, as the canvas.

## Install

lazy.nvim:

```lua
{
  "L4li3t/dust.nvim",
  priority = 1000,
  config = function()
    require("utena").setup({})
    vim.cmd.colorscheme("utena")
  end,
}
```

packer.nvim:

```lua
use({
  "L4li3t/dust.nvim",
  config = function()
    require("utena").setup({})
    vim.cmd.colorscheme("utena")
  end,
})
```

vim-plug:

```vim
Plug 'L4li3t/dust.nvim'
colorscheme utena
```

Use only this theme from a manual clone:

```lua
{
  dir = vim.fn.expand("~/dust.nvim/themes/utena"),
  name = "utena",
  priority = 1000,
  config = function()
    require("utena").setup({})
    vim.cmd.colorscheme("utena")
  end,
}
```

`setup()` is optional. A bare `:colorscheme utena` loads the defaults.

## Configuration

```lua
require("utena").setup({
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
vim.cmd.colorscheme("utena")
```

## Palette

| Role | Hex | Used for |
|---|---|---|
| `bg` | `#101114` | Editor background |
| `bg_alt` | `#0B0C0E` | Inactive windows |
| `surface` | `#1A1C20` | Floats, statusline |
| `line` | `#2F3338` | Splits, borders |
| `fg` | `#93A389` | Text (`ui.text`) |
| `fg_bright` | `#FCF1DA` | Titles, bright text |
| `muted` | `#84939F` | Dim text |
| `linenr` | `#5C6B77` | Line numbers |
| `comment` | `#929592` | Comments, italic |
| `keyword` | `#8BB0A3` | Keywords, types, tags |
| `func` | `#559EE4` | Functions, constructors |
| `string` | `#D2180C` | Strings, attributes, italic |
| `number` | `#D63528` | Numbers |
| `constant` | `#F4A4DB` | Constants, booleans |
| `variable` | `#ECE2B5` | Variables, parameters |
| `member` | `#F6EACD` | Members, enum variants |
| `operator` | `#91926B` | Operators |
| `selection` | `#3A463B` | Visual selection |
| `highlight` | `#3A463B` | Cursor line, color column |
| `bufferline_active` | `#D2180C` | Active bufferline entry |
| `accent` | `#F4A4DB` | Cursor line number, menus |
| `error` | `#D63528` | Errors |
| `warning` | `#FF9A1A` | Warnings |

Full table: [`lua/utena/palette.lua`](lua/utena/palette.lua).

## Integrations

```lua
require("lualine").setup({ options = { theme = "utena" } })
require("bufferline").setup({ highlights = require("utena").bufferline })
```

Groups are included for Tree-sitter, LSP, Telescope, nvim-cmp, blink.cmp, gitsigns,
lazy.nvim, mason, which-key, indent-blankline, nvim-tree, neo-tree, bufferline,
nvim-notify, dashboard, trouble, vim-illuminate, and rainbow-delimiters.

## Design notes

- Upstream uses a rapid-blinking block cursor, which Neovim does not expose as a
  highlight option. The port keeps the block colors without the blink.
- Comments are `#929592`, a neutral gray, while strings are oxblood red; both italic.
- The upstream statusline normal mode is pink; the port uses that pink as `accent`, so
  cursor-line numbers, menus, and search follow the same family.

## Smoke test

```bash
nvim --headless --noplugin -u NONE \
  -c "set rtp+=themes/utena" \
  -c "luafile themes/utena/scripts/smoke.lua" \
  -c "qa"
```

Expected output: `utena smoke OK`.
