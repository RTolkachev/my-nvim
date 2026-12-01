-- Spell checking (built-in Vim spell engine; en dictionary ships with Neovim).
--
-- Enabled for prose filetypes below, and for every treesitter-highlighted code
-- filetype (see plugins/treesitter.lua) where only comments and strings are
-- checked — treesitter marks code as @nospell, so identifiers aren't flagged.

local spelldir = vim.fn.stdpath("config") .. "/spell"
local addfile = spelldir .. "/en.utf-8.add"

vim.opt.spelllang = { "en_us" }
vim.opt.spelloptions = { "camel" } -- check camelCase parts separately
vim.opt.spellfile = addfile -- `zg` saves words here (tracked in git)
vim.opt.spellsuggest = { "best", 9 }

-- The .add word list is tracked in git, the compiled .spl isn't. Rebuild it
-- when it's missing or stale (e.g. after pulling new words on another machine).
local add_stat = vim.uv.fs_stat(addfile)
local spl_stat = vim.uv.fs_stat(addfile .. ".spl")
if add_stat and (not spl_stat or spl_stat.mtime.sec < add_stat.mtime.sec) then
  vim.cmd("silent! mkspell! " .. vim.fn.fnameescape(addfile))
end

-- Make misspellings visible: doom-one draws them as a pale pink undercurl that
-- disappears on a dark background. Re-applied whenever a colorscheme loads.
local function spell_highlights()
  vim.api.nvim_set_hl(0, "SpellBad", { undercurl = true, sp = "#ff6c6b", fg = "#ff6c6b" })  -- misspelled
  vim.api.nvim_set_hl(0, "SpellCap", { undercurl = true, sp = "#ecbe7b" })                  -- should be capitalized
  vim.api.nvim_set_hl(0, "SpellRare", { undercurl = true, sp = "#51afef" })                 -- rare word
  vim.api.nvim_set_hl(0, "SpellLocal", { undercurl = true, sp = "#51afef" })                -- other-region spelling
end
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("user_spell_hl", { clear = true }),
  callback = spell_highlights,
})
spell_highlights()

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_spell", { clear = true }),
  pattern = { "markdown", "text", "gitcommit", "tex", "plaintex", "rst", "mail" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.wrap = true      -- soft-wrap long prose lines
    vim.opt_local.linebreak = true -- ...at word boundaries
  end,
})

vim.keymap.set("n", "<leader>ts", function()
  vim.opt_local.spell = not vim.opt_local.spell:get()
  vim.notify("spell " .. (vim.opt_local.spell:get() and "on" or "off"))
end, { desc = "Toggle spell check" })
