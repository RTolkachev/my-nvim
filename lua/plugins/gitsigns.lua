return {
  "lewis6991/gitsigns.nvim",
  event = "BufReadPre", -- load when opening a file
  config = function()
    require("gitsigns").setup({
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local opts = { buffer = bufnr }

        -- Navigation between hunks
        vim.keymap.set("n", "]h", gs.next_hunk, opts)     -- next changed hunk
        vim.keymap.set("n", "[h", gs.prev_hunk, opts)     -- previous changed hunk

        -- Actions
        vim.keymap.set("n", "<leader>hp", gs.preview_hunk, opts) -- preview change
        vim.keymap.set("n", "<leader>hs", gs.stage_hunk, opts)   -- stage hunk
        vim.keymap.set("n", "<leader>hu", gs.undo_stage_hunk, opts) -- undo stage
        vim.keymap.set("n", "<leader>hb", gs.blame_line, opts)   -- git blame line
      end,
    })
  end,
}
