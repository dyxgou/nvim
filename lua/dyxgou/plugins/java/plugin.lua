return {
	"nvim-java/nvim-java",
	ft = "java",
	config = function()
		require("java").setup({
			spring_boot_tools = {
				enable = false,
				version = "1.55.1",
				path = nil,
				auto_install = false,
			},
			jdk = {
				auto_install = false,
				version = "25",
				path = nil,
			},
		})

		vim.lsp.config("jdtls", {
			settings = {
				java = {
					name = "jdtls",
					cmd = { "jdtls" },
					root_dir = vim.fs.root(0, { "gradlew", ".git", "mvnw" }),

					init_options = {
						bundles = {},
					},
				},
			},
		})
	end,
}
