local C = require("dark_magic.palette")

local function h(fg, bg, extra)
  local value = { fg = fg, bg = bg }
  if extra then
    for k, v in pairs(extra) do
      value[k] = v
    end
  end
  return value
end

return {
  fill = { bg = C.bg_alt },
  background = h(C.muted, C.surface),
  buffer_selected = h(C.bufferline_active, C.bg, { bold = true }),
  buffer_visible = h(C.fg, C.surface),
  tab_selected = h(C.dark, C.accent, { bold = true }),
  tab = h(C.muted, C.surface),
  tab_close = h(C.error, C.surface),
  indicator_selected = h(C.bufferline_active, C.bg),
  modified = h(C.warning, C.surface),
  modified_selected = h(C.warning, C.bg),
  separator = h(C.line, C.surface),
  separator_selected = h(C.line, C.bg),
  separator_visible = h(C.line, C.surface),
  close_button = h(C.muted, C.surface),
  close_button_visible = h(C.fg, C.surface),
  close_button_selected = h(C.error, C.bg),
  pick = h(C.accent2, C.surface, { bold = true }),
  pick_selected = h(C.accent2, C.bg, { bold = true }),
  pick_visible = h(C.accent2, C.surface, { bold = true }),
  diagnostic = h(C.info, C.surface),
  diagnostic_selected = h(C.info, C.bg, { bold = true }),
  diagnostic_visible = h(C.info, C.surface),
  error = h(C.error, C.surface),
  error_selected = h(C.error, C.bg, { bold = true }),
  error_visible = h(C.error, C.surface),
  warning = h(C.warning, C.surface),
  warning_selected = h(C.warning, C.bg, { bold = true }),
  warning_visible = h(C.warning, C.surface),
  info = h(C.info, C.surface),
  info_selected = h(C.info, C.bg, { bold = true }),
  info_visible = h(C.info, C.surface),
  hint = h(C.hint, C.surface),
  hint_selected = h(C.hint, C.bg, { bold = true }),
  hint_visible = h(C.hint, C.surface),
  numbers = h(C.muted, C.surface),
  numbers_selected = h(C.accent, C.bg, { bold = true }),
  duplicate = h(C.comment, C.surface, { italic = true }),
  duplicate_selected = h(C.comment, C.bg, { italic = true }),
  duplicate_visible = h(C.comment, C.surface, { italic = true }),
  offset = h(C.muted, C.surface),
  offset_selected = h(C.accent, C.bg, { bold = true }),
}
