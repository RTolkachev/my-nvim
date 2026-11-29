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
      "rust", "toml", "markdown", "markdown_inline",
    })

    -- Enable highlighting + treesitter indentation per filetype.
    local code = {
      "lua", "go", "gomod", "gosum", "python", "sql",
      "zig", "typescript", "typescriptreact", "javascript",
      "rust", "toml",
    }
    vim.api.nvim_create_autocmd("FileType", {
      pattern = code,
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        -- Spell check comments/strings only (treesitter marks code @nospell).
        vim.opt_local.spell = true
      end,
    })

    -- Markdown: treesitter highlighting so fenced code blocks aren't spell
    -- checked (spell itself is turned on in core/spell.lua).
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "markdown",
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
}
