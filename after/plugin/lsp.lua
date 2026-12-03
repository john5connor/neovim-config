local cmp = require('cmp')
local capabilities = require('cmp_nvim_lsp').default_capabilities()

cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "luasnip" },
  },
})

vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
})

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      border = "rounded",
      source = true,
      prefix = "",
    })
  end,
})

-- Navigation keymaps mirror ~/.ideavimrc and are set only in buffers with a language server.
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local builtin = require('telescope.builtin')
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    local function map(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
    end

    map('gd', vim.lsp.buf.definition, 'Go to definition')
    map('gi', builtin.lsp_implementations, 'Go to implementation')
    map('gD', builtin.lsp_implementations, 'Go to implementation')
    map('gr', builtin.lsp_references, 'Find usages')
    map('gy', builtin.lsp_type_definitions, 'Go to type definition')
    map('K', vim.lsp.buf.hover, 'Hover docs')
    map('<leader>h', vim.lsp.buf.hover, 'Hover docs')
    map('<leader>fs', builtin.lsp_document_symbols, 'File structure')
    map('<leader>fS', builtin.lsp_dynamic_workspace_symbols, 'Go to symbol/class in project')
    map('<leader>rn', vim.lsp.buf.rename, 'Rename')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action')

    if client and client.name == 'jdtls' then
      map('gs', require('jdtls').super_implementation, 'Go to super method')
    end
  end,
})

vim.lsp.config('*', { capabilities = capabilities })

-- jdtls is started by ftplugin/java.lua (nvim-jdtls), not here.
vim.lsp.enable({ 'lemminx', 'ts_ls', 'cssls', 'html', 'pyright' })
