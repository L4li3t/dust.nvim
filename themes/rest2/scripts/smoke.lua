-- nvim --headless --noplugin -u NONE -c "set rtp+=themes/rest2" -c "luafile themes/rest2/scripts/smoke.lua" -c "qa"
local theme = "rest2"

local expected = {
  bg = "#040309",
  surface_alt = "#1C1A25",
  fg = "#FFE9E9",
  comment = "#1E5F0B",
  keyword = "#FFE9E9",
  keyword_bg = "#1F0303",
  func = "#9FAAFF",
  string = "#FFE9E9",
  string_bg = "#071F03",
  accent = "#9FAAFF",
  accent2 = "#FF7BCC",
  error = "#FF173A",
  warning = "#FFC58E",
}

require(theme).setup({})
vim.cmd.colorscheme(theme)

local C = require(theme .. ".palette")
for key, want in pairs(expected) do
  assert(C[key] == want, ("palette %s mismatch: got %s"):format(key, tostring(C[key])))
end

assert(vim.g.colors_name == theme, "colors_name was " .. tostring(vim.g.colors_name))

local function hex(value)
  return tonumber(value:sub(2), 16)
end

local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
assert(normal.fg == hex(C.fg), "Normal fg mismatch")
assert(normal.bg == hex(C.bg), "Normal bg mismatch")

local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
assert(comment.fg == hex(C.comment), "Comment fg mismatch")
assert(comment.italic == true, "Comment should be italic")

local keyword = vim.api.nvim_get_hl(0, { name = "@keyword", link = false })
assert(keyword.fg == hex(C.keyword), "@keyword fg mismatch")
assert(keyword.bg == hex(C.keyword_bg), "@keyword bg mismatch")
assert(keyword.bold == true, "@keyword should be bold")
assert(keyword.italic == true, "@keyword should be italic")

local string = vim.api.nvim_get_hl(0, { name = "String", link = false })
assert(string.bg == hex(C.string_bg), "String bg mismatch")

local telescope = vim.api.nvim_get_hl(0, { name = "TelescopeSelection", link = false })
assert(telescope.bg == hex(C.surface_alt), "TelescopeSelection bg mismatch")
assert(vim.fn.hlexists("DiagnosticUnderlineError") == 1, "diagnostic underline missing")
assert(vim.g.terminal_color_0 == C.term[1], "terminal_color_0 mismatch")
assert(vim.g.terminal_color_15 == C.term[16], "terminal_color_15 mismatch")

io.stdout:write(theme .. " smoke OK\n")
