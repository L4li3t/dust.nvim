-- nvim --headless --noplugin -u NONE -c "set rtp+=themes/dark_magic" -c "luafile themes/dark_magic/scripts/smoke.lua" -c "qa"
local theme = "dark_magic"

local expected = {
  bg = "#0F0F17",
  surface_alt = "#313244",
  fg = "#BBCCEE",
  comment = "#7A8AA6",
  keyword = "#CFA3F5",
  func = "#6BC7F5",
  string = "#DB6797",
  accent = "#66EEAA",
  accent2 = "#CFA3F5",
  error = "#F38BA8",
  warning = "#FAB387",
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
local plain_keyword = vim.api.nvim_get_hl(0, { name = "Keyword", link = false })
assert(plain_keyword.bold ~= true, "Keyword should not be bold")

local telescope = vim.api.nvim_get_hl(0, { name = "TelescopeSelection", link = false })
assert(telescope.bg == hex(C.surface_alt), "TelescopeSelection bg mismatch")
assert(vim.fn.hlexists("DiagnosticUnderlineError") == 1, "diagnostic underline missing")
assert(vim.g.terminal_color_0 == C.term[1], "terminal_color_0 mismatch")
assert(vim.g.terminal_color_15 == C.term[16], "terminal_color_15 mismatch")

io.stdout:write(theme .. " smoke OK\n")
