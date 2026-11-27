-- Palette audited against lostnthought/dust_themes: themes/rest2.toml
-- rest2 deliberately tints strings and keywords with near-black backgrounds; those are kept.
local M = {
  bg = "#040309",
  bg_alt = "#000000",
  surface = "#0D0B14",
  surface_alt = "#1C1A25",
  line = "#1C1A25",

  fg = "#FFE9E9",
  fg_bright = "#FFFFFF",
  muted = "#B0A9C6",
  comment = "#1E5F0B",

  keyword = "#FFE9E9",
  keyword_bg = "#1F0303",
  func = "#9FAAFF",
  type_ = "#FF173A",
  string = "#FFE9E9",
  string_bg = "#071F03",
  number = "#FF3939",
  constant = "#FF7BCC",
  boolean = "#FF7BCC",
  variable = "#FFE9E9",
  param = "#FFE9E9",
  member = "#BDF1FF",
  attribute = "#FF173A",
  operator = "#C9C1E2",
  tag = "#BDF1FF",
  namespace = "#BDF1FF",
  special = "#BDF1FF",
  label = "#FFE9E9",
  punctuation = "#C9C1E2",
  constructor = "#FFE9E9",
  storage = "#BDF1FF",

  selection = "#3B3F91",
  search = "#C6C3D5",
  highlight = "#3A463B",
  linenr = "#9C3C3C",
  bufferline_active = "#FF173A",
  accent = "#9FAAFF",
  accent2 = "#FF7BCC",
  cursor = "#DDDBE6",
  dark = "#0F1110",

  error = "#FF173A",
  warning = "#FFC58E",
  info = "#FFE9E9",
  hint = "#B0A9C6",

  diff_add = "#64E369",
  diff_change = "#9FAAFF",
  diff_delete = "#FF173A",

  term = {
    "#040309", "#FF173A", "#64E369", "#FFC58E",
    "#9FAAFF", "#FF7BCC", "#2E9599", "#FFE9E9",
    "#9C3C3C", "#FF3939", "#64E369", "#EDF7B5",
    "#BDF1FF", "#FF9AD8", "#8E94F2", "#FFFFFF",
  },
}

return M
