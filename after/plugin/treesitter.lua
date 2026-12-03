local parsers = {
  "java", "xml", "html", "css", "scss", "javascript", "typescript", "tsx", "json", "yaml",
  "sql", "properties", "python", "bash", "lua", "vim", "vimdoc", "query", "markdown",
  "markdown_inline", "diff", "git_config", "gitcommit",
}

-- Async and idempotent: only missing parsers are built.
require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    -- pcall: filetypes without an installed parser (e.g. jsp) keep regex syntax highlighting.
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
