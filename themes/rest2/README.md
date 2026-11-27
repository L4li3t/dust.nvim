# rest2

A Neovim port of **rest2** from
[`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes/blob/main/themes/rest2.toml).

Black canvas, blood-red types, periwinkle functions, pink constants, and tinted string
and keyword backgrounds. Part of the [dust.nvim collection](../..).

![rest2 preview](../../assets/previews/rest2.png)

## Credit

Original Helix theme and palette by **dustmite** ([@lostnthought](https://github.com/lostnthought)).
Upstream does not declare a license. This Neovim port is by
[L4li3t](https://github.com/L4li3t). The MIT license covers the port's Lua code and
documentation, not the original palette.

## Install

lazy.nvim:

```lua
{
  "L4li3t/dust.nvim",
  priority = 1000,
  config = function()
    require("rest2").setup({})
    vim.cmd.colorscheme("rest2")
  end,
}
```

packer.nvim:

```lua
use({
  "L4li3t/dust.nvim",
  config = function()
    require("rest2").setup({})
    vim.cmd.colorscheme("rest2")
  end,
})
```

vim-plug:

```vim
Plug 'L4li3t/dust.nvim'
colorscheme rest2
```

Use only this theme from a manual clone:

```lua
{
  dir = vim.fn.expand("~/dust.nvim/themes/rest2"),
  name = "rest2",
  priority = 1000,
  config = function()
    require("rest2").setup({})
    vim.cmd.colorscheme("rest2")
  end,
}
```

`setup()` is optional. A bare `:colorscheme rest2` loads the defaults.

## Configuration

```lua
require("rest2").setup({
  transparent = false,
  dim_inactive = false,
  terminal_colors = true,
  undercurl = true,
  italic_inlay = false,
  styles = {
    comments = "italic",
    keywords = "bold,italic",
    functions = "bold",
    types = "none",
    strings = "italic",
    constants = "bold",
    errors = "bold",
  },
})
vim.cmd.colorscheme("rest2")
```

## Palette

| Role | Hex | Used for |
|---|---|---|
| `bg` | `#040309` | Editor background |
| `bg_alt` | `#000000` | Inactive windows |
| `surface` | `#0D0B14` | Floats, statusline |
| `fg` | `#FFE9E9` | Text |
| `comment` | `#1E5F0B` | Comments, italic |
| `linenr` | `#9C3C3C` | Line numbers |
| `keyword` | `#FFE9E9` on `#1F0303` | Keywords, bold + italic |
| `func` | `#9FAAFF` | Functions, bold |
| `type_` | `#FF173A` | Types, attributes |
| `string` | `#FFE9E9` on `#071F03` | Strings, italic |
| `number` | `#FF3939` | Numbers |
| `constant` | `#FF7BCC` | Constants, booleans, bold |
| `member` | `#BDF1FF` | Members, tags, namespaces |
| `operator` | `#C9C1E2` | Operators, punctuation |
| `selection` | `#3B3F91` | Visual selection |
| `highlight` | `#3A463B` | Cursor line, color column |
| `bufferline_active` | `#FF173A` | Active bufferline entry |
| `accent` | `#9FAAFF` | Cursor line number, menus |
| `error` | `#FF173A` | Errors |
| `warning` | `#FFC58E` | Warnings (upstream `yellow`) |

Full table: [`lua/rest2/palette.lua`](lua/rest2/palette.lua).

## Integrations

```lua
require("lualine").setup({ options = { theme = "rest2" } })
require("bufferline").setup({ highlights = require("rest2").bufferline })
```

Groups are included for Tree-sitter, LSP, Telescope, nvim-cmp, blink.cmp, gitsigns,
lazy.nvim, mason, which-key, indent-blankline, nvim-tree, neo-tree, bufferline,
nvim-notify, dashboard, trouble, vim-illuminate, and rainbow-delimiters.

## Design notes

- Upstream gives strings a very dark green background (`#071F03`) and keywords a very
  dark red background (`#1F0303`). The port keeps both. If that is too loud, set
  `styles.keywords = "none"`; the string/keyword backgrounds still come from the palette.
- Comments are the upstream dark green `#1E5F0B`; raise `fg` contrast if your display
  struggles with it.
- Upstream's commented-out `yellow` is preserved as `#FFC58E` for warnings and terminal
  color 3.

## Smoke test

```bash
nvim --headless --noplugin -u NONE \
  -c "set rtp+=themes/rest2" \
  -c "luafile themes/rest2/scripts/smoke.lua" \
  -c "qa"
```

Expected output: `rest2 smoke OK`.
