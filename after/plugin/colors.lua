-- Monokai Pro (Machine), with Java captures remapped to match the IntelliJ Monokai Pro scheme.
local c = {
  fg = "#f2fffc",
  dim1 = "#b8c4c3",
  dim2 = "#8b9798",
  dim3 = "#6b7678",
  red = "#ff6d7e",
  orange = "#ffb270",
  yellow = "#ffed72",
  green = "#a2e57b",
  cyan = "#7cd5f1",
  purple = "#baa0f8",
}

local groups = {
  -- Keywords and modifiers: package, import, public, final, return, new, this
  ["@keyword"] = { fg = c.red },
  ["@keyword.import"] = { fg = c.red },
  ["@keyword.modifier"] = { fg = c.red },
  ["@keyword.return"] = { fg = c.red },
  ["@keyword.operator"] = { fg = c.red },
  ["@keyword.type"] = { fg = c.red },
  ["@type.qualifier"] = { fg = c.red },
  ["@variable.builtin"] = { fg = c.red },
  ["@boolean"] = { fg = c.red },
  ["@constant.builtin"] = { fg = c.red },

  -- Types and package names
  ["@type"] = { fg = c.cyan },
  ["@type.builtin"] = { fg = c.cyan },
  ["@type.definition"] = { fg = c.cyan },
  ["@constructor"] = { fg = c.cyan },
  ["@module"] = { fg = c.cyan },

  -- Methods: declarations and calls green, called as italic like IntelliJ's static calls
  ["@function"] = { fg = c.green },
  ["@function.method"] = { fg = c.green },
  ["@function.call"] = { fg = c.green, italic = true },
  ["@function.method.call"] = { fg = c.green, italic = true },

  -- Variables, fields, constants
  ["@variable"] = { fg = c.fg },
  ["@variable.member"] = { fg = c.fg },
  ["@property"] = { fg = c.fg },
  ["@constant"] = { fg = c.fg },
  ["@variable.parameter"] = { fg = c.orange, italic = true },

  -- Annotations
  ["@attribute"] = { fg = c.dim1 },
  ["@attribute.java"] = { fg = c.dim1 },

  -- Literals
  ["@string"] = { fg = c.yellow },
  ["@string.escape"] = { fg = c.purple },
  ["@character"] = { fg = c.yellow },
  ["@number"] = { fg = c.purple },
  ["@number.float"] = { fg = c.purple },

  -- Punctuation and comments
  ["@operator"] = { fg = c.red },
  ["@punctuation.bracket"] = { fg = c.dim2 },
  ["@punctuation.delimiter"] = { fg = c.dim2 },
  ["@comment"] = { fg = c.dim2, italic = true },
  ["@comment.documentation"] = { fg = c.dim2, italic = true },

  -- jdtls semantic tokens override treesitter, so they need the same mapping.
  ["@lsp.type.class"] = { link = "@type" },
  ["@lsp.type.interface"] = { link = "@type" },
  ["@lsp.type.enum"] = { link = "@type" },
  ["@lsp.type.record"] = { link = "@type" },
  ["@lsp.type.typeParameter"] = { fg = c.cyan, italic = true },
  ["@lsp.type.namespace"] = { link = "@module" },
  ["@lsp.type.method"] = { fg = c.green },
  ["@lsp.typemod.method.static"] = { fg = c.green, italic = true },
  ["@lsp.type.parameter"] = { link = "@variable.parameter" },
  ["@lsp.type.property"] = { fg = c.fg },
  ["@lsp.type.variable"] = { fg = c.fg },
  ["@lsp.type.enumMember"] = { fg = c.purple },
  ["@lsp.type.annotation"] = { link = "@attribute" },
  ["@lsp.type.annotationMember"] = { fg = c.fg },
  ["@lsp.type.modifier"] = { fg = c.red },
  ["@lsp.type.keyword"] = { fg = c.red },
}

local function apply()
  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", { pattern = "monokai-pro*", callback = apply })
vim.cmd.colorscheme("monokai-pro-machine")
