local opts = { noremap = true, silent = true }
local fzf = require("fzf-lua")

vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>")
vim.keymap.set("n", "<leader>r", "<Cmd>Neotree reveal<CR>")
vim.keymap.set("n", "<leader>f", "<Cmd>lua vim.lsp.buf.format()<CR>")
vim.keymap.set("n", "<leader>d", "<Cmd>lua vim.lsp.buf.definition()<CR>", opts)
vim.keymap.set("n", "<leader>q", "<Cmd>q<CR>")
vim.keymap.set("n", "<leader>Q", "<Cmd>q!<CR>")
vim.keymap.set("n", "<leader>w", "<Cmd>w<CR>")
vim.keymap.set("n", "<leader>W", "<Cmd>w!<CR>")
vim.keymap.set("n", "<leader><leader>", fzf.files)
vim.keymap.set("n", "<leader>/", fzf.live_grep)
