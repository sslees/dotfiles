-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Ghostty sends Option+Left/Right as <M-b>/<M-f>
map({ "n", "x" }, "<M-b>", "b", { desc = "Start of word" })
map({ "n", "x" }, "<M-f>", "e", { desc = "End of word" })
-- Insert mode: skip punctuation and stop just after the word, like macOS
map("i", "<M-b>", function() vim.fn.search([[\<]], "bW") end, { desc = "Start of word" })
map("i", "<M-f>", function() vim.fn.search([[\>]], "W") end, { desc = "End of word" })

-- Ghostty sends Cmd+Left as <Home>: go to the first non-blank, then column 0 if already there
map({ "i", "n", "x" }, "<Home>", function()
  local col = vim.fn.col(".")
  vim.cmd("normal! ^")
  if vim.fn.col(".") == col then vim.cmd("normal! 0") end
end, { desc = "Start of text / line" })

map("i", "<M-BS>", "<C-w>", { remap = true, desc = "Delete previous word" })

-- Ghostty sends Cmd+S as CSI-u so Neovim sees <D-s>
map({ "i", "n", "x", "s" }, "<D-s>", "<cmd>update<cr>", { desc = "Save File" })
