local M = {}

function M.get(C, opts)
  local comments_italic = opts.has_style(opts.styles, "comments", "italic")
  local strings_italic = opts.has_style(opts.styles, "strings", "italic")
  local keywords_bold = opts.has_style(opts.styles, "keywords", "bold")
  local keywords_italic = opts.has_style(opts.styles, "keywords", "italic")
  local functions_bold = opts.has_style(opts.styles, "functions", "bold")
  local functions_italic = opts.has_style(opts.styles, "functions", "italic")
  local types_bold = opts.has_style(opts.styles, "types", "bold")
  local types_italic = opts.has_style(opts.styles, "types", "italic")
  local constants_bold = opts.has_style(opts.styles, "constants", "bold")
  local errors_bold = opts.has_style(opts.styles, "errors", "bold")

  local function with_bg(hl, bg)
    if bg then
      hl.bg = bg
    end
    return hl
  end

  return {
    Comment = { fg = C.comment, italic = comments_italic },
    Constant = { fg = C.constant, bold = constants_bold },
    String = with_bg({ fg = C.string, italic = strings_italic }, C.string_bg),
    Character = with_bg({ fg = C.string, italic = strings_italic }, C.string_bg),
    Number = { fg = C.number },
    Boolean = { fg = C.boolean },
    Float = { fg = C.number },

    Identifier = { fg = C.variable },
    Function = { fg = C.func, bold = functions_bold, italic = functions_italic },

    Statement = with_bg({ fg = C.keyword, bold = keywords_bold, italic = keywords_italic }, C.keyword_bg),
    Conditional = with_bg({ fg = C.keyword, italic = keywords_italic }, C.keyword_bg),
    Repeat = with_bg({ fg = C.keyword, italic = keywords_italic }, C.keyword_bg),
    Label = { fg = C.label },
    Operator = { fg = C.operator },
    Keyword = with_bg({ fg = C.keyword, bold = keywords_bold, italic = keywords_italic }, C.keyword_bg),
    Exception = with_bg({ fg = C.keyword, italic = keywords_italic }, C.keyword_bg),

    PreProc = { fg = C.keyword },
    Include = with_bg({ fg = C.keyword, italic = keywords_italic }, C.keyword_bg),
    Define = { fg = C.keyword },
    Macro = { fg = C.special },
    PreCondit = { fg = C.keyword },

    Type = { fg = C.type_, bold = types_bold, italic = types_italic },
    StorageClass = { fg = C.storage },
    Structure = { fg = C.type_ },
    Typedef = { fg = C.type_ },

    Special = { fg = C.special },
    SpecialChar = { fg = C.special },
    Tag = { fg = C.tag },
    Delimiter = { fg = C.punctuation },
    SpecialComment = { fg = C.comment, italic = comments_italic },
    Debug = { fg = C.diff_delete },

    Underlined = { fg = C.accent, underline = true },
    Ignore = { fg = C.comment },
    Error = { fg = C.error, bold = errors_bold },
    Todo = { fg = C.dark, bg = C.warning, bold = true },
  }
end

return M
