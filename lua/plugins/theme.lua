return {
  -- Классический Solarized Dark (svrana/neosolarized.nvim)
  {
    "svrana/neosolarized.nvim",
    lazy = false,        -- Загружать первой
    priority = 1000,
    dependencies = {
      "tjdevries/colorbuddy.nvim",
    },
    config = function()
      require("neosolarized").setup({
        comment_italics = true,
        background_set = true,  -- Тёмный фон
      })
      vim.cmd.colorscheme("neosolarized")
    end,
  },
}

