-- Palette derived from lostnthought/dust_themes: themes/dark_magic.toml
-- Upstream inherits Helix's default background; #0F0F17 is taken from its gutter background.
local M = {
  bg = "#0F0F17",
  bg_alt = "#0A0A10",
  surface = "#1B1B28",
  surface_alt = "#313244",
  line = "#313244",

  fg = "#BBCCEE",
  fg_bright = "#E6ECFF",
  muted = "#8899BB",
  comment = "#7A8AA6",

  keyword = "#CFA3F5",
  func = "#6BC7F5",
  type_ = "#CFA3F5",
  string = "#DB6797",
  number = "#B4F09E",
  constant = "#F5C2E7",
  boolean = "#6BC7F5",
  variable = "#66EEAA",
  param = "#F5C2E7",
  member = "#F5C2E7",
  attribute = "#CFA3F5",
  operator = "#FF9D62",
  tag = "#66EEAA",
  namespace = "#CFA3F5",
  special = "#CFA3F5",
  label = "#6BC7F5",
  punctuation = "#BBCCEE",
  constructor = "#6BC7F5",
  storage = "#CFA3F5",

  selection = "#424260",
  search = "#66EEAA",
  highlight = "#313244",
  linenr = "#424260",
  bufferline_active = "#6BC7F5",
  accent = "#66EEAA",
  accent2 = "#CFA3F5",
  cursor = "#CFA3F5",
  dark = "#0A0A10",

  error = "#F38BA8",
  warning = "#FAB387",
  info = "#6BC7F5",
  hint = "#CFA3F5",

  diff_add = "#A6E3A1",
  diff_change = "#FAB387",
  diff_delete = "#F38BA8",

  term = {
    "#0F0F17", "#F38BA8", "#A6E3A1", "#FAB387",
    "#6BC7F5", "#F5C2E7", "#CFA3F5", "#BBCCEE",
    "#585B70", "#F38BA8", "#A6E3A1", "#FAB387",
    "#6BC7F5", "#F5C2E7", "#CFA3F5", "#E6ECFF",
  },
}

return M
