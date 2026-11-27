local themes = { "dust", "dark_magic", "forest", "rest2", "utena" }
local reference = require("dust.palette")

for _, theme in ipairs(themes) do
  local palette = require(theme .. ".palette")
  for key in pairs(reference) do
    assert(palette[key] ~= nil, ("%s palette missing %s"):format(theme, key))
  end
end

for _, theme in ipairs(themes) do
  vim.cmd.colorscheme(theme)
  assert(vim.g.colors_name == theme, ("colors_name after %s was %s"):format(theme, tostring(vim.g.colors_name)))
  assert(vim.fn.hlexists("Normal") == 1, "Normal missing for " .. theme)
  assert(vim.fn.hlexists("@keyword") == 1, "@keyword missing for " .. theme)
  assert(vim.g.terminal_color_0 ~= nil, "terminal colors missing for " .. theme)
  assert(type(require(theme).bufferline) == "table", "bufferline table missing for " .. theme)
  local lualine = require("lualine.themes." .. theme)
  assert(type(lualine) == "table" and lualine.normal and lualine.normal.a, "lualine theme missing for " .. theme)
end

io.stdout:write("collection smoke OK\n")
