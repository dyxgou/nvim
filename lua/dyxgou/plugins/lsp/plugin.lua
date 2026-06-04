return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{
			"mason-org/mason.nvim",
			cmd = { "Mason", "MasonInstall", "MasonUpdate" },
		},
	},

	config = function()
		require("dyxgou.plugins.lsp.config").defaults()
		require("dyxgou.plugins.lsp.servers")
	end,
}
