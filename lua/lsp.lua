local cmp_nvim_lsp = require("cmp_nvim_lsp")
local capabilities = cmp_nvim_lsp.default_capabilities()

-- LspAttach для клавиш
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local opts = { buffer = bufnr, silent = true, noremap = true }

    vim.keymap.set("n", "<A-a>", "<cmd>copen<cr>", opts)
    vim.keymap.set("n", "<A-z>", "<cmd>cclose<cr>", opts)

    -- vim.keymap.set("n", "<A-i>", vim.lsp.buf.definition, opts)
    -- vim.keymap.set("n", "<A-o>", vim.lsp.buf.declaration, opts)
    -- vim.keymap.set("n", "<A-u>", vim.lsp.buf.references, opts)
    -- vim.keymap.set("n", "<A-y>", vim.lsp.buf.implementation, opts)

    -- vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<A-r>", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<A-CR>", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<C-l>", function()
      vim.lsp.buf.format { async = true }
    end, opts)
  end,
})

-- PHP LSP через новый API
vim.lsp.config("intelephense", {
  capabilities = capabilities,
  settings = {
    intelephense = {
      files = { maxSize = 5000000 },
    },
  },
})

