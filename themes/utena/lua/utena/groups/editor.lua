local M = {}

function M.get(C, opts)
  local normal_bg = opts.transparent and nil or C.bg
  local float_bg = opts.transparent and nil or C.surface
  local inactive_bg = opts.dim_inactive and C.bg_alt or normal_bg
  local errors_bold = opts.has_style(opts.styles, "errors", "bold")

  return {
    Normal = { fg = C.fg, bg = normal_bg },
    NormalNC = { fg = C.fg, bg = inactive_bg },
    NormalFloat = { fg = C.fg, bg = float_bg },
    FloatBorder = { fg = C.line, bg = float_bg },
    FloatTitle = { fg = C.fg_bright, bg = float_bg, bold = true },
    Title = { fg = C.accent, bold = true },

    Cursor = { fg = C.bg, bg = C.cursor },
    lCursor = { fg = C.bg, bg = C.cursor },
    TermCursor = { fg = C.bg, bg = C.cursor },
    TermCursorNC = { fg = C.muted, bg = C.surface_alt },

    CursorLine = { bg = opts.transparent and nil or C.highlight },
    CursorColumn = { bg = opts.transparent and nil or C.highlight },
    ColorColumn = { bg = opts.transparent and nil or C.highlight },
    CursorLineNr = { fg = C.accent, bg = opts.transparent and nil or C.highlight, bold = true },
    CursorLineFold = { fg = C.comment, bg = opts.transparent and nil or C.highlight },
    CursorLineSign = { fg = C.comment, bg = opts.transparent and nil or C.highlight },
    QuickFixLine = { bg = C.surface_alt },

    LineNr = { fg = C.linenr, bg = normal_bg },
    SignColumn = { fg = C.muted, bg = normal_bg },
    FoldColumn = { fg = C.comment, bg = normal_bg },
    EndOfBuffer = { fg = C.line, bg = normal_bg },
    NonText = { fg = C.line },
    Whitespace = { fg = C.line },
    Conceal = { fg = C.comment },
    Folded = { fg = C.comment, bg = opts.transparent and nil or C.surface },

    StatusLine = { fg = C.fg, bg = C.surface },
    StatusLineNC = { fg = C.comment, bg = C.bg_alt },
    WinBar = { fg = C.fg, bg = normal_bg },
    WinBarNC = { fg = C.comment, bg = normal_bg },
    TabLine = { fg = C.muted, bg = C.surface },
    TabLineFill = { fg = C.muted, bg = C.surface },
    TabLineSel = { fg = C.fg, bg = C.bg },
    WildMenu = { fg = C.dark, bg = C.accent, bold = true },

    VertSplit = { fg = C.line },
    WinSeparator = { fg = C.line },

    Search = { fg = C.dark, bg = C.search },
    IncSearch = { fg = C.dark, bg = C.accent, bold = true },
    CurSearch = { fg = C.dark, bg = C.accent, bold = true },
    Substitute = { fg = C.dark, bg = C.accent2 },
    Visual = { bg = C.selection },
    VisualNOS = { bg = C.selection },
    MatchParen = { fg = C.accent, bg = C.surface_alt, bold = true },

    Pmenu = { fg = C.fg, bg = C.surface },
    PmenuSel = { fg = C.dark, bg = C.accent, bold = true },
    PmenuSbar = { bg = C.surface_alt },
    PmenuThumb = { bg = C.muted },
    PmenuKind = { fg = C.func, bg = C.surface },
    PmenuKindSel = { fg = C.dark, bg = C.accent },
    PmenuExtra = { fg = C.muted, bg = C.surface },
    PmenuExtraSel = { fg = C.dark, bg = C.accent },

    DiffAdd = { fg = C.diff_add, bg = C.surface },
    DiffChange = { fg = C.diff_change, bg = C.surface },
    DiffDelete = { fg = C.diff_delete, bg = C.surface },
    DiffText = { fg = C.dark, bg = C.diff_change, bold = true },
    Added = { fg = C.diff_add },
    Changed = { fg = C.diff_change },
    Removed = { fg = C.diff_delete },

    MsgArea = { fg = C.fg, bg = normal_bg },
    ErrorMsg = { fg = C.error, bold = errors_bold },
    WarningMsg = { fg = C.warning },
    ModeMsg = { fg = C.accent, bold = true },
    MoreMsg = { fg = C.info },
    Question = { fg = C.info },
    Directory = { fg = C.func },

    SpellBad = { undercurl = true, sp = C.error },
    SpellCap = { undercurl = true, sp = C.warning },
    SpellRare = { undercurl = true, sp = C.accent2 },
    SpellLocal = { undercurl = true, sp = C.info },

    HealthError = { fg = C.error },
    HealthWarning = { fg = C.warning },
    HealthOk = { fg = C.diff_add },
  }
end

return M
