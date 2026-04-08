return {
	{
		"dgox16/oldworld.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("oldworld")
		end
	},
	{
		"MunifTanjim/nui.nvim",
		lazy = false,
	},
	{
		"nvim-lua/plenary.nvim",
		lazy = false,
	},
	{
		"rcarriga/nvim-notify",
		lazy = false,
	},
	{
		"nvim-tree/nvim-web-devicons",
		lazy = false,
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			filesystem = {
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
		},
	},
	{
		"antosha417/nvim-lsp-file-operations",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-neo-tree/neo-tree.nvim"
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		lazy = false,
		dependencies = {
			'nvim-tree/nvim-web-devicons'
		},
		opts = {
			options = {
				always_divide_middle = true,
				always_show_tabline = true,
				globalstatus = true,
			},
			sections = {
				lualine_a = { 'mode' },
				lualine_b = { 'branch', 'lsp_status' },
				lualine_c = { '' },
				lualine_x = { '' },
				lualine_y = { 'filename', 'encoding' },
				lualine_z = { 'location' },
			},
		},
	},
	{
		"mason-org/mason.nvim",
		lazy = false,
		opts = {}
	},
	{
		"neovim/nvim-lspconfig"
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {},
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
	},
	{
		"ibhagwan/fzf-lua",
		lazy = false,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			local actions = require('fzf-lua.actions')
			require('fzf-lua').setup {
				winopts = { backdrop = 85 },
				keymap = {
					builtin = {
						["<C-f>"] = "preview-page-down",
						["<C-b>"] = "preview-page-up",
						["<C-p>"] = "toggle-preview",
					},
					fzf = {
						["ctrl-a"] = "toggle-all",
						["ctrl-t"] = "first",
						["ctrl-g"] = "last",
						["ctrl-d"] = "half-page-down",
						["ctrl-u"] = "half-page-up",
					}
				},
				actions = {
					files = {
						["ctrl-q"] = actions.file_sel_to_qf,
						["ctrl-n"] = actions.toggle_ignore,
						["ctrl-h"] = actions.toggle_hidden,
						["enter"]  = actions.file_edit_or_qf,
					}
				}
			}
		end
	},
	{
		"folke/noice.nvim",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify"
		},
		opts = {}
	},
	{
		"saghen/blink.cmp",
		version = '1.*',
		opts = {
			fuzzy = { implementation = 'lua' },
			keymap = {
				preset = 'none',
				['<M-d>'] = { 'show_documentation', 'hide_documentation' },
				['<M-h>'] = { 'hide', 'fallback' },
				['<CR>'] = { 'select_and_accept', 'fallback' },
				['<Up>'] = { 'select_prev', 'fallback' },
				['<Down>'] = { 'select_next', 'fallback' },
				['<M-k>'] = { 'scroll_documentation_up', 'fallback' },
				['<M-j>'] = { 'scroll_documentation_down', 'fallback' },
			}
		}
	},
}
