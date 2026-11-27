-- nvim --headless --noplugin -u NONE -c "set rtp+=themes/dust" -c "luafile themes/dust/scripts/smoke.lua" -c "qa"
local theme = "dust"

local expected = {
  bg = "#241623",
  bg_alt = "#191019",
  surface = "#2F1E2E",
  surface_alt = "#3A463B",
  line = "#3A463B",
  fg = "#FFE9F3",
  fg_bright = "#FFFFFF",
  muted = "#B0A9C6",
  comment = "#777184",
  keyword = "#FFE9F3",
  func = "#B1E5F2",
  type_ = "#FFD6E9",
  string = "#D5E1B7",
  number = "#F9D8C8",
  constant = "#D6E7C6",
  boolean = "#E36397",
  variable = "#FFE9F3",
  param = "#FFE9F3",
  member = "#FFE9F3",
  attribute = "#E6A79E",
  operator = "#FFC2DE",
  tag = "#FFE9F3",
  namespace = "#FFE9F3",
  special = "#FFE9F3",
  label = "#FFE9F3",
  punctuation = "#FFC2DE",
  constructor = "#FFE9F3",
  storage = "#FFD6E9",
  selection = "#3B3F91",
  search = "#C6C3D5",
  highlight = "#3A463B",
  linenr = "#777184",
  bufferline_active = "#B1E5F2",
  accent = "#8E94F2",
  accent2 = "#E36397",
  cursor = "#DDDBE6",
  dark = "#0F1110",
  error = "#E6A79E",
  warning = "#FFEF9F",
  info = "#FFE9F3",
  hint = "#B0A9C6",
  diff_add = "#D6E7C6",
  diff_change = "#B1E5F2",
  diff_delete = "#E6A79E",
  term = {
    "#141414", "#FE5F55", "#D7FCD4", "#FFEF9F",
    "#B1E5F2", "#E36397", "#8E94F2", "#EDF7B5",
    "#788585", "#FE5F55", "#D7FCD4", "#FFEF9F",
    "#B1E5F2", "#E36397", "#8E94F2", "#EDF7B5",
  },
}

require(theme).setup({})
vim.cmd.colorscheme(theme)

local C = require(theme .. ".palette")
for key, want in pairs(expected) do
  if type(want) == "table" then
    assert(type(C[key]) == "table", "palette missing table " .. key)
    for i, value in ipairs(want) do
      assert(C[key][i] == value, ("palette %s[%d] mismatch"):format(key, i))
    end
  else
    assert(C[key] == want, ("palette %s mismatch: got %s"):format(key, tostring(C[key])))
  end
end
for key in pairs(C) do
  assert(expected[key] ~= nil, "unexpected palette key: " .. key)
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

local keyword = vim.api.nvim_get_hl(0, { name = "@keyword", link = false })
assert(keyword.fg == hex(C.keyword), "@keyword fg mismatch")

local function_hl = vim.api.nvim_get_hl(0, { name = "Function", link = false })
assert(function_hl.fg == hex(C.func), "Function fg mismatch")

local telescope = vim.api.nvim_get_hl(0, { name = "TelescopeSelection", link = false })
assert(telescope.bg == hex(C.surface_alt), "TelescopeSelection bg mismatch")

assert(vim.fn.hlexists("DiagnosticUnderlineError") == 1, "diagnostic underline missing")
assert(vim.g.terminal_color_0 == C.term[1], "terminal_color_0 mismatch")
assert(vim.g.terminal_color_15 == C.term[16], "terminal_color_15 mismatch")

io.stdout:write(theme .. " smoke OK\n")
