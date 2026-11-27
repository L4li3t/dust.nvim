# dust.nvim

Five Neovim colorschemes ported from **dustmite**'s Helix themes:
[`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes).

Each theme is a complete, standalone colorscheme package with Tree-sitter, LSP, terminal
colors, lualine, bufferline, and plugin highlights. One install exposes all five.

> **Credit:** original themes and palettes by **dustmite**
> ([@lostnthought](https://github.com/lostnthought)) in
> [`lostnthought/dust_themes`](https://github.com/lostnthought/dust_themes).
> Upstream does not declare a license. This repository is an independent Neovim port by
> [L4li3t](https://github.com/L4li3t); the MIT license covers the port's Lua code and
> documentation only. See [CREDITS.md](CREDITS.md).

## Previews

Code-only previews, painted from the exact highlight groups each theme resolves in
Neovim (Lua, Python, JavaScript, HTML, and Markdown). No editor chrome.

| dust | dark_magic |
|---|---|
| [![dust preview](assets/previews/dust.png)](themes/dust) | [![dark_magic preview](assets/previews/dark_magic.png)](themes/dark_magic) |
| **forest** | **rest2** |
| [![forest preview](assets/previews/forest.png)](themes/forest) | [![rest2 preview](assets/previews/rest2.png)](themes/rest2) |
| **utena** | |
| [![utena preview](assets/previews/utena.png)](themes/utena) | |

## Themes

| Colorscheme | Directory | Canvas | Character |
|---|---|---|---|
| `dust` | [`themes/dust`](themes/dust) | `#241623` | Plum black, orchid strings, powder-blue functions |
| `dark_magic` | [`themes/dark_magic`](themes/dark_magic) | `#0F0F17` | Near-black indigo, lavender keywords, mint variables |
| `forest` | [`themes/forest`](themes/forest) | `#1B1F1A` | Moss, sage keywords, clay strings, cool punctuation |
| `rest2` | [`themes/rest2`](themes/rest2) | `#040309` | Black, blood-red types, tinted string/keyword backgrounds |
| `utena` | [`themes/utena`](themes/utena) | `#101114` | Charcoal, steel-green keywords, oxblood strings, pink accents |

Each directory has its own README with install snippets, palette, options, and mapping
notes.

## Requirements

- Neovim 0.9 or newer
- `termguicolors` enabled (the colorschemes set it on load)
- No Lua dependencies

## Install

### lazy.nvim (all five)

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

`plugin/dust.lua` appends `themes/*` to `runtimepath`, so after one install you can run
`:colorscheme dust`, `:colorscheme dark_magic`, `:colorscheme forest`,
`:colorscheme rest2`, or `:colorscheme utena`.

### packer.nvim

```lua
use({
  "L4li3t/dust.nvim",
  config = function()
    require("dust").setup({})
    vim.cmd.colorscheme("dust")
  end,
})
```

### vim-plug

```vim
Plug 'L4li3t/dust.nvim'
colorscheme dust
```

### One theme only

Every `themes/<name>` directory is a plugin root. Point lazy.nvim at it directly:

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

`setup()` is optional. A bare `:colorscheme <name>` loads the defaults.

## Configuration

All five themes share the same option shape:

```lua
require("dust").setup({
  transparent = false,      -- clear editor backgrounds
  dim_inactive = false,     -- darken inactive windows
  terminal_colors = true,   -- set g:terminal_color_0..15
  undercurl = true,         -- undercurl diagnostics; false uses underline
  italic_inlay = false,     -- italic LspInlayHint
  styles = {
    comments = "italic",    -- "italic" | "bold" | "bold,italic" | false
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

`setup()` stores options; call `colorscheme <name>` or `require("<name>").load()` after it.

Style defaults differ per theme to match upstream:

| Theme | comments | keywords | functions | strings | constants | errors |
|---|---|---|---|---|---|---|
| `dust` | none | none | none | italic | none | bold |
| `dark_magic` | italic | none | none | italic | none | bold |
| `forest` | italic | none | none | italic | none | bold |
| `rest2` | italic | bold,italic | bold | italic | bold | bold |
| `utena` | italic | none | none | italic | none | bold |

`types` is `none` for every theme.

## Integrations

lualine auto-discovers the theme modules:

```lua
require("lualine").setup({ options = { theme = "dust" } })
```

bufferline:

```lua
require("bufferline").setup({ highlights = require("dust").bufferline })
```

Included group families: Tree-sitter, LSP diagnostics and inlay hints, Telescope,
nvim-cmp, blink.cmp, gitsigns, lazy.nvim, mason, which-key, indent-blankline,
nvim-tree, neo-tree, bufferline, nvim-notify, dashboard, trouble, vim-illuminate,
and rainbow-delimiters. Terminal colors come from the upstream palettes.

## Layout

```text
dust.nvim/
├── assets/previews/                 rendered theme previews
├── plugin/dust.lua                  adds themes/* to runtimepath
├── themes/
│   ├── dust/
│   │   ├── colors/dust.lua
│   │   ├── lua/dust/init.lua        setup + load
│   │   ├── lua/dust/palette.lua     single source of truth for hexes
│   │   ├── lua/dust/lualine.lua
│   │   ├── lua/dust/bufferline.lua
│   │   ├── lua/dust/groups/         editor, syntax, treesitter, lsp, plugins
│   │   ├── lua/lualine/themes/dust.lua
│   │   └── scripts/smoke.lua
│   ├── dark_magic/
│   ├── forest/
│   ├── rest2/
│   └── utena/
├── scripts/collection-smoke.lua
└── scripts/smoke.sh
```

`palette.lua` owns every hex. Group modules are pure `get(C, opts)` tables; only
`init.lua` applies them with `nvim_set_hl`.

## Verification

Run all five theme smokes plus the collection loader:

```bash
bash scripts/smoke.sh
```

Expected output:

```text
dust smoke OK
dark_magic smoke OK
forest smoke OK
rest2 smoke OK
utena smoke OK
collection smoke OK
```

Single theme:

```bash
nvim --headless --noplugin -u NONE \
  -c "set rtp+=themes/dust" \
  -c "luafile themes/dust/scripts/smoke.lua" \
  -c "qa"
```

GitHub Actions runs the same script on push and pull request.

## Design notes

- Themes are faithful ports, not reinterpretations: upstream scope colors and modifiers
  drive the Neovim groups.
- `dark_magic`, `forest`, and `utena` leave `ui.background` unset upstream. Their READMEs
  document the canvas chosen for Neovim.
- `rest2` keeps the upstream tinted string and keyword backgrounds. Disable the style
  modifiers only if you want the weights removed; the tints remain part of the palette.
- All themes keep diagnostics readable with undercurl by default, with an `underline`
  fallback.

## License

MIT for the port's Lua code and documentation. Original theme palettes remain the work
of dustmite; see [CREDITS.md](CREDITS.md) and [LICENSE](LICENSE).
