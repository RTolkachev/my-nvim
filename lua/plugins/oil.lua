return {
  "stevearc/oil.nvim",
  config = function()
    require("oil").setup({
      view_options = {
        show_hidden = true, -- show dotfiles
      },
    })
    -- Open file explorer with Space+o
    vim.keymap.set("n", "<leader>o", "<cmd>Oil<cr>", { desc = "Open file explorer" })
  end,
}
