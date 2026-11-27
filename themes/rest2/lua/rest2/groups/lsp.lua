local M = {}

function M.get(C, opts)
  local errors_bold = opts.has_style(opts.styles, "errors", "bold")

  local function underline(color)
    if opts.undercurl then
      return { undercurl = true, sp = color }
    end
    return { underline = true, sp = color }
  end

  local function virtual(color)
    return { fg = color, bg = C.surface }
  end

  return {
    DiagnosticError = { fg = C.error, bold = errors_bold },
    DiagnosticWarn = { fg = C.warning },
    DiagnosticInfo = { fg = C.info },
    DiagnosticHint = { fg = C.hint },
    DiagnosticOk = { fg = C.diff_add },
    DiagnosticDeprecated = { strikethrough = true },
    DiagnosticUnnecessary = { fg = C.comment },

    DiagnosticUnderlineError = underline(C.error),
    DiagnosticUnderlineWarn = underline(C.warning),
    DiagnosticUnderlineInfo = underline(C.info),
    DiagnosticUnderlineHint = underline(C.hint),
    DiagnosticUnderlineOk = underline(C.diff_add),

    DiagnosticVirtualTextError = virtual(C.error),
    DiagnosticVirtualTextWarn = virtual(C.warning),
    DiagnosticVirtualTextInfo = virtual(C.info),
    DiagnosticVirtualTextHint = virtual(C.hint),
    DiagnosticVirtualTextOk = virtual(C.diff_add),

    DiagnosticSignError = { fg = C.error },
    DiagnosticSignWarn = { fg = C.warning },
    DiagnosticSignInfo = { fg = C.info },
    DiagnosticSignHint = { fg = C.hint },
    DiagnosticSignOk = { fg = C.diff_add },

    DiagnosticFloatingError = virtual(C.error),
    DiagnosticFloatingWarn = virtual(C.warning),
    DiagnosticFloatingInfo = virtual(C.info),
    DiagnosticFloatingHint = virtual(C.hint),
    DiagnosticFloatingOk = virtual(C.diff_add),

    LspReferenceText = { bg = C.surface_alt },
    LspReferenceRead = { bg = C.surface_alt },
    LspReferenceWrite = { bg = C.surface_alt, underline = true, sp = C.accent },
    LspSignatureActiveParameter = { fg = C.dark, bg = C.accent, bold = true },
    LspCodeLens = { fg = C.comment },
    LspCodeLensSeparator = { fg = C.line },
    LspInlayHint = { fg = C.comment, italic = opts.italic_inlay },
    LspFloatWinNormal = { fg = C.fg, bg = C.surface },
    LspFloatWinBorder = { fg = C.line, bg = C.surface },

    ["@lsp.type.class"] = { fg = C.type_ },
    ["@lsp.type.interface"] = { fg = C.type_ },
    ["@lsp.type.enum"] = { fg = C.type_ },
    ["@lsp.type.enumMember"] = { fg = C.constant },
    ["@lsp.type.struct"] = { fg = C.type_ },
    ["@lsp.type.typeParameter"] = { fg = C.type_ },
    ["@lsp.type.type"] = { fg = C.type_ },
    ["@lsp.type.function"] = { fg = C.func },
    ["@lsp.type.method"] = { fg = C.func },
    ["@lsp.type.macro"] = { fg = C.special },
    ["@lsp.type.variable"] = { fg = C.variable },
    ["@lsp.type.parameter"] = { fg = C.param },
    ["@lsp.type.property"] = { fg = C.member },
    ["@lsp.type.namespace"] = { fg = C.namespace },
    ["@lsp.type.module"] = { fg = C.namespace },
    ["@lsp.type.decorator"] = { fg = C.attribute },
    ["@lsp.type.event"] = { fg = C.accent2 },
    ["@lsp.type.operator"] = { fg = C.operator },

    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.mod.readonly"] = { fg = C.constant },
    ["@lsp.typemod.variable.readonly"] = { fg = C.constant },
    ["@lsp.typemod.variable.defaultLibrary"] = { fg = C.special },
    ["@lsp.typemod.function.defaultLibrary"] = { fg = C.special },
    ["@lsp.typemod.method.defaultLibrary"] = { fg = C.special },
  }
end

return M
