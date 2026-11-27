-- Palette audited against lostnthought/dust_themes: themes/forest.toml
-- Upstream leaves ui.background unset; #1B1F1A is the cursor foreground, used here as the canvas.
local M = {
  bg = "#1B1F1A",
  bg_alt = "#151814",
  surface = "#252B24",
  surface_alt = "#3A463B",
  line = "#3A463B",

  fg = "#9B8F87",
  fg_bright = "#D6DBC8",
  muted = "#6F625A",
  comment = "#97715F",

  keyword = "#7F9F8A",
  func = "#6A8CA3",
  type_ = "#7F9F8A",
  string = "#C26E65",
  number = "#D0B360",
  constant = "#8C534A",
  boolean = "#6A8CA3",
  variable = "#94A976",
  param = "#94A976",
  member = "#82AE65",
  attribute = "#C26E65",
  operator = "#C2A25E",
  tag = "#7F9F8A",
  namespace = "#7F9F8A",
  special = "#7F9F8A",
  label = "#7F9F8A",
  punctuation = "#BBCCEE",
  constructor = "#7F9F8A",
  storage = "#7F9F8A",

  selection = "#3A463B",
  search = "#475345",
  highlight = "#3A463B",
  linenr = "#4F564F",
  bufferline_active = "#C26E65",
  accent = "#7F9F8A",
  accent2 = "#C26E65",
  cursor = "#7B7873",
  dark = "#0F1110",

  error = "#8C534A",
  warning = "#D0B360",
  info = "#7F9F8A",
  hint = "#6A8CA3",

  diff_add = "#94A976",
  diff_change = "#D0B360",
  diff_delete = "#8C534A",

  term = {
    "#1B1F1A", "#8C534A", "#94A976", "#D0B360",
    "#6A8CA3", "#C26E65", "#7F9F8A", "#D6DBC8",
    "#4F564F", "#C26E65", "#82AE65", "#E3C77A",
    "#84975C", "#C26E65", "#9BBFAA", "#F0F4E6",
  },
}

return M
