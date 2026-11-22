return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{
			"mason-org/mason.nvim",
			cmd = { "Mason", "MasonInstall", "MasonUpdate" },
			ensure_installed = {
				"tinymist",
			},
			npm = {
				install_args = {
					{ "--registry", "https://registry.npmjs.org/" },
				},
			},
		},
	},

	config = function()
		require("dyxgou.plugins.lsp.config").defaults()
		require("dyxgou.plugins.lsp.servers")
	end,
}
