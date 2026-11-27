-- nvim --headless --noplugin -u NONE -c "set rtp+=themes/forest" -c "luafile themes/forest/scripts/smoke.lua" -c "qa"
local theme = "forest"

local expected = {
  bg = "#1B1F1A",
  surface_alt = "#3A463B",
  fg = "#9B8F87",
  comment = "#97715F",
  keyword = "#7F9F8A",
  func = "#6A8CA3",
  string = "#C26E65",
  accent = "#7F9F8A",
  accent2 = "#C26E65",
  error = "#8C534A",
  warning = "#D0B360",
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
