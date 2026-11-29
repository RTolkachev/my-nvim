return {
  "lewis6991/gitsigns.nvim",
  event = "BufReadPre", -- load when opening a file
  config = function()
    require("gitsigns").setup({
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local opts = { buffer = bufnr }

        -- Navigation between hunks
        vim.keymap.set("n", "]h", function() gs.nav_hunk("next") end, opts) -- next changed hunk
        vim.keymap.set("n", "[h", function() gs.nav_hunk("prev") end, opts) -- previous changed hunk

        -- Actions
        vim.keymap.set("n", "<leader>hp", gs.preview_hunk, opts) -- preview change
        vim.keymap.set("n", "<leader>hs", gs.stage_hunk, opts)   -- stage hunk (on a staged hunk: unstage)
        vim.keymap.set("n", "<leader>hu", gs.stage_hunk, opts)   -- unstage hunk (stage_hunk toggles)
        vim.keymap.set("n", "<leader>hb", gs.blame_line, opts)   -- git blame line
      end,
    })
  end,
}
