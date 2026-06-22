return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup()

    -- Parser names (main branch installs into stdpath('data')/site by default).
    require("nvim-treesitter").install({
      "lua", "go", "gomod", "gosum", "python", "sql",
      "zig", "typescript", "tsx", "javascript",
    })

    -- Enable highlighting + treesitter indentation per filetype.
    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "lua", "go", "gomod", "gosum", "python", "sql",
        "zig", "typescript", "typescriptreact", "javascript",
      },
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
