local M = {}

local defaults = {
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
}

local style_keys = {
  "comments",
  "keywords",
  "functions",
  "types",
  "strings",
  "constants",
  "errors",
}

local function has_style(styles, key, want)
  local value = styles[key]
  if value == true then
    return true
  end
  if type(value) ~= "string" then
    return false
  end
  for option in value:gmatch("[^,%s]+") do
    if option == want then
      return true
    end
  end
  return false
end

M.has_style = has_style
M.config = vim.deepcopy(defaults)

function M.setup(opts)
  local merged = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
  for _, key in ipairs(style_keys) do
    local value = merged.styles[key]
    if value == true then
      merged.styles[key] = "bold"
    elseif value ~= nil and type(value) ~= "string" then
      error(("dark_magic: styles.%s must be a string or boolean, got %s"):format(key, type(value)))
    end
  end
  M.config = merged
  return M.config
end

local group_modules = {
  "dark_magic.groups.editor",
  "dark_magic.groups.syntax",
  "dark_magic.groups.treesitter",
  "dark_magic.groups.lsp",
  "dark_magic.groups.plugins",
}

local transparent_groups = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "SignColumn",
  "FoldColumn",
  "EndOfBuffer",
  "MsgArea",
  "Folded",
  "CursorLine",
  "CursorColumn",
  "ColorColumn",
}

function M.load()
  vim.o.termguicolors = true
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.g.colors_name = "dark_magic"

  local C = require("dark_magic.palette")
  local opts = M.config
  opts.has_style = has_style

  for _, mod in ipairs(group_modules) do
    local groups = require(mod).get(C, opts)
    for name, hl in pairs(groups) do
      if type(hl) == "table" then
        vim.api.nvim_set_hl(0, name, hl)
      end
    end
  end

  if opts.terminal_colors then
    for i = 0, 15 do
      vim.g["terminal_color_" .. i] = C.term[i + 1]
    end
  end

  if opts.transparent then
    for _, name in ipairs(transparent_groups) do
      vim.api.nvim_set_hl(0, name, { bg = "NONE" })
    end
  end
end

M.palette = require("dark_magic.palette")
M.bufferline = require("dark_magic.bufferline")

return M
