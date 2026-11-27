# forest

A Neovim port of **forest** from
[`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes/blob/main/themes/forest.toml).

Mossy dark canvas, sage keywords, steel-blue functions, clay strings, and a brass
operator. Part of the [dust.nvim collection](../..).

![forest preview](../../assets/previews/forest.png)

## Credit

Original Helix theme and palette by **dustmite** ([@lostnthought](https://github.com/lostnthought)).
Upstream does not declare a license. This Neovim port is by
[L4li3t](https://github.com/L4li3t). The MIT license covers the port's Lua code and
documentation, not the original palette.

Upstream leaves `ui.background` unset. This port uses `#1B1F1A`, the theme's cursor
foreground, as the canvas.

## Install

lazy.nvim:

```lua
{
  "L4li3t/dust.nvim",
  priority = 1000,
  config = function()
    require("forest").setup({})
    vim.cmd.colorscheme("forest")
  end,
}
```

packer.nvim:

```lua
use({
  "L4li3t/dust.nvim",
  config = function()
    require("forest").setup({})
    vim.cmd.colorscheme("forest")
  end,
})
```

vim-plug:

```vim
Plug 'L4li3t/dust.nvim'
colorscheme forest
```

Use only this theme from a manual clone:

```lua
{
  dir = vim.fn.expand("~/dust.nvim/themes/forest"),
  name = "forest",
  priority = 1000,
  config = function()
    require("forest").setup({})
    vim.cmd.colorscheme("forest")
  end,
}
```

`setup()` is optional. A bare `:colorscheme forest` loads the defaults.

## Configuration

```lua
require("forest").setup({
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
vim.cmd.colorscheme("forest")
```

## Palette

| Role | Hex | Used for |
|---|---|---|
| `bg` | `#1B1F1A` | Editor background |
| `bg_alt` | `#151814` | Inactive windows |
| `surface` | `#252B24` | Floats, statusline |
| `line` | `#3A463B` | Splits, borders |
| `fg` | `#9B8F87` | Text (`ui.text`) |
| `fg_bright` | `#D6DBC8` | Titles, bright text (`ui.foreground`) |
| `muted` | `#6F625A` | Dim text (`ui.dim`) |
| `linenr` | `#4F564F` | Line numbers |
| `comment` | `#97715F` | Comments, italic |
| `keyword` | `#7F9F8A` | Keywords, types, tags |
| `func` | `#6A8CA3` | Functions, constructors |
| `string` | `#C26E65` | Strings, attributes, italic |
| `number` | `#D0B360` | Numbers |
| `constant` | `#8C534A` | Constants |
| `variable` | `#94A976` | Variables, parameters |
| `member` | `#82AE65` | Members, enum variants |
| `operator` | `#C2A25E` | Operators |
| `selection` | `#3A463B` | Visual selection |
| `highlight` | `#3A463B` | Cursor line, color column |
| `bufferline_active` | `#C26E65` | Active bufferline entry |
| `accent` | `#7F9F8A` | Cursor line number, menus |
| `error` | `#8C534A` | Errors |
| `warning` | `#D0B360` | Warnings |

Full table: [`lua/forest/palette.lua`](lua/forest/palette.lua).

## Integrations

```lua
require("lualine").setup({ options = { theme = "forest" } })
require("bufferline").setup({ highlights = require("forest").bufferline })
```

Groups are included for Tree-sitter, LSP, Telescope, nvim-cmp, blink.cmp, gitsigns,
lazy.nvim, mason, which-key, indent-blankline, nvim-tree, neo-tree, bufferline,
nvim-notify, dashboard, trouble, vim-illuminate, and rainbow-delimiters.

## Design notes

- Upstream punctuation uses `#BBCCEE`, a cool blue left over from a neighboring theme.
  The port keeps it as a deliberate cool accent against the warm greens.
- The upstream error color `#8C534A` is low-contrast on the moss canvas; diagnostics are
  bold by default so failures remain visible without changing the palette.
- Members and enum variants use the brighter green `#82AE65`, matching upstream.

## Smoke test

```bash
nvim --headless --noplugin -u NONE \
  -c "set rtp+=themes/forest" \
  -c "luafile themes/forest/scripts/smoke.lua" \
  -c "qa"
```

Expected output: `forest smoke OK`.
