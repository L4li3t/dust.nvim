local C = require("dust.palette")

local M = {
  normal = {
    a = { fg = C.dark, bg = C.accent, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  },
  insert = {
    a = { fg = C.dark, bg = C.info, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  },
  visual = {
    a = { fg = C.dark, bg = C.accent2, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  },
  replace = {
    a = { fg = C.dark, bg = C.warning, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  },
  command = {
    a = { fg = C.dark, bg = C.func, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  },
  terminal = {
    a = { fg = C.dark, bg = C.special, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  },
  inactive = {
    a = { fg = C.comment, bg = C.bg_alt, gui = "bold" },
    b = { fg = C.comment, bg = C.bg_alt },
    c = { fg = C.comment, bg = C.bg_alt },
  },
}

return M
