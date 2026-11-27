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

  local function merge(hl, extra)
    if extra then
      for key, value in pairs(extra) do
        hl[key] = value
      end
    end
    return hl
  end

  local function keyword(extra)
    local hl = { fg = C.keyword, bold = keywords_bold, italic = keywords_italic }
    if C.keyword_bg then
      hl.bg = C.keyword_bg
    end
    return merge(hl, extra)
  end

  local function string(extra)
    local hl = { fg = C.string, italic = strings_italic }
    if C.string_bg then
      hl.bg = C.string_bg
    end
    return merge(hl, extra)
  end

  local function comment(extra)
    return merge({ fg = C.comment, italic = comments_italic }, extra)
  end

  local function func(extra)
    return merge({ fg = C.func, bold = functions_bold, italic = functions_italic }, extra)
  end

  local function type_(extra)
    return merge({ fg = C.type_, bold = types_bold, italic = types_italic }, extra)
  end

  return {
    ["@variable"] = { fg = C.variable },
    ["@variable.builtin"] = { fg = C.special },
    ["@variable.parameter"] = { fg = C.param },
    ["@variable.parameter.builtin"] = { fg = C.special },
    ["@variable.member"] = { fg = C.member },
    ["@parameter"] = { fg = C.param },
    ["@field"] = { fg = C.member },
    ["@property"] = { fg = C.member },

    ["@constant"] = { fg = C.constant, bold = constants_bold },
    ["@constant.builtin"] = { fg = C.boolean },
    ["@constant.macro"] = { fg = C.constant },
    ["@module"] = { fg = C.namespace },
    ["@module.builtin"] = { fg = C.special },
    ["@label"] = { fg = C.label },

    ["@string"] = string(),
    ["@string.documentation"] = comment(),
    ["@string.escape"] = { fg = C.special },
    ["@string.special"] = { fg = C.special },
    ["@string.special.symbol"] = { fg = C.constant },
    ["@string.special.path"] = { fg = C.special },
    ["@string.special.url"] = { fg = C.accent, underline = true },
    ["@string.regexp"] = { fg = C.special },
    ["@character"] = string(),
    ["@character.special"] = { fg = C.special },
    ["@number"] = { fg = C.number },
    ["@number.float"] = { fg = C.number },
    ["@boolean"] = { fg = C.boolean },

    ["@function"] = func(),
    ["@function.call"] = func(),
    ["@function.builtin"] = { fg = C.special },
    ["@function.macro"] = { fg = C.special },
    ["@function.method"] = func(),
    ["@method"] = func(),
    ["@method.call"] = func(),
    ["@constructor"] = { fg = C.constructor },

    ["@operator"] = { fg = C.operator },
    ["@keyword"] = keyword(),
    ["@keyword.function"] = keyword(),
    ["@keyword.operator"] = { fg = C.operator },
    ["@keyword.return"] = keyword(),
    ["@keyword.import"] = keyword(),
    ["@keyword.type"] = { fg = C.storage },
    ["@keyword.modifier"] = keyword(),
    ["@keyword.repeat"] = keyword(),
    ["@keyword.conditional"] = keyword(),
    ["@keyword.exception"] = keyword(),
    ["@keyword.directive"] = keyword(),
    ["@conditional"] = keyword(),
    ["@repeat"] = keyword(),
    ["@include"] = keyword(),
    ["@exception"] = keyword(),
    ["@preproc"] = keyword(),
    ["@define"] = keyword(),

    ["@type"] = type_(),
    ["@type.builtin"] = type_(),
    ["@type.definition"] = type_({ bold = true }),
    ["@type.qualifier"] = { fg = C.storage },
    ["@storageclass"] = { fg = C.storage },

    ["@attribute"] = { fg = C.attribute },
    ["@namespace"] = { fg = C.namespace },
    ["@tag"] = { fg = C.tag },
    ["@tag.builtin"] = { fg = C.tag },
    ["@tag.attribute"] = { fg = C.attribute },
    ["@tag.delimiter"] = { fg = C.punctuation },

    ["@punctuation.delimiter"] = { fg = C.punctuation },
    ["@punctuation.bracket"] = { fg = C.punctuation },
    ["@punctuation.special"] = { fg = C.special },

    ["@comment"] = comment(),
    ["@comment.documentation"] = comment(),
    ["@comment.error"] = { fg = C.error, bold = errors_bold },
    ["@comment.warning"] = { fg = C.warning },
    ["@comment.todo"] = { fg = C.warning, bold = true },
    ["@comment.note"] = { fg = C.info },

    ["@diff.plus"] = { fg = C.diff_add },
    ["@diff.minus"] = { fg = C.diff_delete },
    ["@diff.delta"] = { fg = C.diff_change },

    ["@markup.heading"] = { fg = C.accent, bold = true },
    ["@markup.heading.1"] = { fg = C.accent, bold = true },
    ["@markup.heading.2"] = { fg = C.accent2, bold = true },
    ["@markup.heading.3"] = { fg = C.func, bold = true },
    ["@markup.heading.4"] = { fg = C.type_, bold = true },
    ["@markup.heading.5"] = { fg = C.constant, bold = true },
    ["@markup.heading.6"] = { fg = C.special, bold = true },
    ["@markup.strong"] = { fg = C.fg_bright, bold = true },
    ["@markup.italic"] = { fg = C.fg, italic = true },
    ["@markup.strikethrough"] = { fg = C.comment, strikethrough = true },
    ["@markup.underline"] = { fg = C.fg, underline = true },
    ["@markup.link"] = { fg = C.accent },
    ["@markup.link.url"] = { fg = C.accent, underline = true },
    ["@markup.link.label"] = { fg = C.func },
    ["@markup.raw"] = { fg = C.string },
    ["@markup.raw.block"] = { fg = C.string },
    ["@markup.raw.inline"] = string(),
    ["@markup.list"] = { fg = C.accent2 },
    ["@markup.list.checked"] = { fg = C.diff_add },
    ["@markup.list.unchecked"] = { fg = C.comment },
    ["@markup.quote"] = { fg = C.comment, italic = true },
    ["@markup.math"] = { fg = C.special },
    ["@markup.environment"] = keyword(),
    ["@markup.environment.name"] = type_(),

    ["@text"] = { fg = C.fg },
    ["@text.literal"] = { fg = C.string },
    ["@text.reference"] = { fg = C.accent },
    ["@text.title"] = { fg = C.accent, bold = true },
    ["@text.uri"] = { fg = C.accent, underline = true },
    ["@text.underline"] = { underline = true },
    ["@text.todo"] = { fg = C.warning, bold = true },
  }
end

return M
