local C = require("dark_magic.palette")

local function mode(accent)
  return {
    a = { fg = C.dark, bg = accent, gui = "bold" },
    b = { fg = C.fg, bg = C.surface },
    c = { fg = C.muted, bg = C.bg_alt },
  }
end

return {
  normal = mode(C.accent),
  insert = mode(C.info),
  visual = mode(C.accent2),
  replace = mode(C.warning),
  command = mode(C.func),
  terminal = mode(C.special),
  inactive = {
    a = { fg = C.comment, bg = C.bg_alt, gui = "bold" },
    b = { fg = C.comment, bg = C.bg_alt },
    c = { fg = C.comment, bg = C.bg_alt },
  },
}
