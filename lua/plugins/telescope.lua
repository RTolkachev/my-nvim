return {
  "nvim-telescope/telescope.nvim",
  branch = "master",
  dependencies = {
    "nvim-lua/plenary.nvim", -- required utility library
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- native fzf sorter
  },
  config = function()
    require("telescope").setup({
      extensions = {
        fzf = {}, -- use native fzf sorter for faster/better fuzzy matching
      },
    })
    require("telescope").load_extension("fzf")

    local builtin = require("telescope.builtin")

    -- File finders
    vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Grep text" })
    vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
    vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Find help" })
    vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })

    -- Spelling: fuzzy-pick a suggestion for the word under the cursor
    vim.keymap.set("n", "z=", builtin.spell_suggest, { desc = "Spelling suggestions" })
  end,
}
