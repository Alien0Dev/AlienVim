return {
	{
		"Exafunction/codeium.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			require("codeium").setup({})
		end,
	},

	{
		'saghen/blink.cmp',

		opts = {
			sources = {
				default = {
					'lsp',
					'path',
					'snippets',
					'buffer',
					'codeium',
				},

				providers = {
					codeium = {
						name = "Codeium",
						module = "codeium.blink",
						async = true,
					},
				},
			},
		},
	},
}
