# dust

A Neovim port of **dust**, the flagship Helix theme from
[`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes/blob/main/themes/dust.toml).

Plum-black canvas, orchid strings, powder-blue functions, indigo selection, and a
warm terminal palette. Part of the [dust.nvim collection](../..).

![dust preview](../../assets/previews/dust.png)

## Credit

Original Helix theme and palette by **dustmite** ([@lostnthought](https://github.com/lostnthought)).
Upstream does not declare a license. This Neovim port is by
[L4li3t](https://github.com/L4li3t). The MIT license covers the port's Lua code and
documentation, not the original palette.

## Install

The collection repo adds every theme directory to `runtimepath`, so one install gives
you all five colorschemes.

lazy.nvim:

```lua
{
  "L4li3t/dust.nvim",
  priority = 1000,
  config = function()
    require("dust").setup({})
    vim.cmd.colorscheme("dust")
  end,
}
```

packer.nvim:

```lua
use({
  "L4li3t/dust.nvim",
  config = function()
    require("dust").setup({})
    vim.cmd.colorscheme("dust")
  end,
})
```

vim-plug:

```vim
Plug 'L4li3t/dust.nvim'
colorscheme dust
```

Use only this theme from a manual clone:

```lua
{
  dir = vim.fn.expand("~/dust.nvim/themes/dust"),
  name = "dust",
  priority = 1000,
  config = function()
    require("dust").setup({})
    vim.cmd.colorscheme("dust")
  end,
}
```

`setup()` is optional. A bare `:colorscheme dust` loads the defaults.

## Configuration

```lua
require("dust").setup({
  transparent = false,      -- clear editor backgrounds
  dim_inactive = false,     -- darken inactive windows
  terminal_colors = true,   -- set g:terminal_color_0..15
  undercurl = true,         -- undercurl diagnostics; false uses underline
  italic_inlay = false,     -- italic LspInlayHint
  styles = {
    comments = "none",      -- "italic" | "bold" | "bold,italic" | false
    keywords = "none",
    functions = "none",
    types = "none",
    strings = "italic",
    constants = "none",
    errors = "bold",
  },
})
vim.cmd.colorscheme("dust")
```

`setup()` stores options. Call `colorscheme dust` (or `require("dust").load()`) after it
to apply them.

## Palette

Core colors. Full table: [`lua/dust/palette.lua`](lua/dust/palette.lua).

| Role | Hex | Used for |
|---|---|---|
| `bg` | `#241623` | Editor background |
| `bg_alt` | `#191019` | Inactive windows, gutter |
| `surface` | `#2F1E2E` | Floats, statusline |
| `fg` | `#FFE9F3` | Text and keywords |
| `muted` | `#B0A9C6` | Dim text, hints |
| `linenr` | `#777184` | Line numbers |
| `comment` | `#777184` | Comments |
| `keyword` | `#FFE9F3` | Keywords (upstream maps keyword to foreground) |
| `func` | `#B1E5F2` | Functions and methods |
| `type_` | `#FFD6E9` | Types, builtins |
| `string` | `#D5E1B7` | Strings, italic |
| `number` | `#F9D8C8` | Numbers |
| `constant` | `#D6E7C6` | Constants |
| `boolean` | `#E36397` | Booleans, builtin constants |
| `attribute` | `#E6A79E` | Attributes, errors |
| `operator` | `#FFC2DE` | Operators, punctuation |
| `selection` | `#3B3F91` | Visual selection |
| `highlight` | `#3A463B` | Cursor line, color column |
| `bufferline_active` | `#B1E5F2` | Active bufferline entry |
| `accent` | `#8E94F2` | Cursor line number, menus, search |
| `error` | `#E6A79E` | Diagnostics |
| `warning` | `#FFEF9F` | Warnings |
| `search` | `#C6C3D5` | Search background |

The terminal palette matches the upstream Ghostty configuration.

## Integrations

lualine picks up the theme by name:

```lua
require("lualine").setup({ options = { theme = "dust" } })
```

bufferline:

```lua
require("bufferline").setup({ highlights = require("dust").bufferline })
```

The colorscheme defines groups for Tree-sitter, LSP, Telescope, nvim-cmp, blink.cmp,
gitsigns, lazy.nvim, mason, which-key, indent-blankline, nvim-tree, neo-tree,
bufferline, nvim-notify, dashboard, trouble, vim-illuminate, and rainbow-delimiters.

## Design notes

- Upstream `dust` leaves keywords at the foreground color; functions, strings, numbers,
  constants, and booleans carry the syntax color. The port keeps that balance.
- Strings use the upstream orchid with italic. Comments are plain by default; enable
  italics in `styles.comments` if you want them.
- `ui.highlight` (`#3A463B`) is reused as `surface_alt` for cursor/menu selections.
- Upstream leaves floats and some UI surfaces implicit; `surface` is a subtle lift of
  the background for Neovim windows.

## Smoke test

```bash
nvim --headless --noplugin -u NONE \
  -c "set rtp+=themes/dust" \
  -c "luafile themes/dust/scripts/smoke.lua" \
  -c "qa"
```

Expected output: `dust smoke OK`.
