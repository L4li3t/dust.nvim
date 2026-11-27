-- Palette audited against lostnthought/dust_themes: themes/utena.toml
-- Upstream leaves ui.background unset; #101114 is an inferred dark canvas for Neovim.
local M = {
  bg = "#101114",
  bg_alt = "#0B0C0E",
  surface = "#1A1C20",
  surface_alt = "#24272C",
  line = "#2F3338",

  fg = "#93A389",
  fg_bright = "#FCF1DA",
  muted = "#84939F",
  comment = "#929592",

  keyword = "#8BB0A3",
  func = "#559EE4",
  type_ = "#8BB0A3",
  string = "#D2180C",
  number = "#D63528",
  constant = "#F4A4DB",
  boolean = "#559EE4",
  variable = "#ECE2B5",
  param = "#ECE2B5",
  member = "#F6EACD",
  attribute = "#D2180C",
  operator = "#91926B",
  tag = "#8BB0A3",
  namespace = "#8BB0A3",
  special = "#8BB0A3",
  label = "#8BB0A3",
  punctuation = "#84939F",
  constructor = "#8BB0A3",
  storage = "#8BB0A3",

  selection = "#3A463B",
  search = "#475345",
  highlight = "#3A463B",
  linenr = "#5C6B77",
  bufferline_active = "#D2180C",
  accent = "#F4A4DB",
  accent2 = "#559EE4",
  cursor = "#7B7873",
  dark = "#0F1110",

  error = "#D63528",
  warning = "#FF9A1A",
  info = "#8BB0A3",
  hint = "#84939F",

  diff_add = "#93A389",
  diff_change = "#E3B341",
  diff_delete = "#D2180C",

  term = {
    "#101114", "#D2180C", "#93A389", "#E3B341",
    "#559EE4", "#C3375C", "#2E9599", "#FCF1DA",
    "#5C6B77", "#D63528", "#8BB0A3", "#FF9A1A",
    "#84939F", "#F4A4DB", "#905CBC", "#F6EACD",
  },
}

return M
