-- nvim --headless --noplugin -u NONE -c "set rtp+=themes/utena" -c "luafile themes/utena/scripts/smoke.lua" -c "qa"
local theme = "utena"

local expected = {
  bg = "#101114",
  surface_alt = "#24272C",
  fg = "#93A389",
  comment = "#929592",
  keyword = "#8BB0A3",
  func = "#559EE4",
  string = "#D2180C",
  accent = "#F4A4DB",
  accent2 = "#559EE4",
  error = "#D63528",
  warning = "#FF9A1A",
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
