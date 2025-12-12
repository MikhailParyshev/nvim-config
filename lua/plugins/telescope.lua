return {
  -- Telescope (fuzzy finder)
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",  -- стабильная версия
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",  -- обязательная зависимость
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      
      telescope.setup({
        defaults = {
          layout_strategy = "horizontal",
          layout_config = { prompt_position = "top" },
          mappings = {
            i = {
              -- ["<C-k>"] = actions.move_selection_previous,
              -- ["<C-j>"] = actions.move_selection_next,
              -- ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
            },
          },
        },
      })
      
      -- Горячие клавиши
      local keymap = vim.keymap.set
      keymap("n", "<C-n>", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
      keymap("n", "<C-f>", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
      -- keymap("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
      -- keymap("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })
      keymap("n", "<A-i>", "<cmd>Telescope lsp_definitions<cr>", { desc = "LSP definitions" })
      keymap("n", "<A-u>", "<cmd>Telescope lsp_references<cr>", { desc = "LSP references" })
      keymap("n", "<A-y>", "<cmd>Telescope lsp_implementations<cr>", { desc = "LSP implementations" })
      keymap("n", "<A-o>", "<cmd>Telescope lsp_type_definitions<cr>", { desc = "LSP type definitions" })
      -- vim.keymap.set("n", "<A-i>", vim.lsp.buf.definition, opts)
      -- vim.keymap.set("n", "<A-o>", vim.lsp.buf.declaration, opts)
      -- vim.keymap.set("n", "<A-u>", vim.lsp.buf.references, opts)
      -- vim.keymap.set("n", "<A-y>", vim.lsp.buf.implementation, opts)
    end,
  },
}

