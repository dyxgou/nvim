local colors = require("dyxgou.plugins.theme.set_colors")

return {
	"tiagovla/tokyodark.nvim",
	opts = {
		transparent_background = false, -- set background to transparent
		gamma = 1.00, -- adjust the brightness of the theme
		styles = {
			comments = { italic = true }, -- style for comments
			keywords = { italic = true }, -- style for keywords
			identifiers = { italic = true }, -- style for identifiers
			functions = {}, -- style for functions
			variables = {}, -- style for variables
		},
		custom_highlights = {},
		custom_palette = {},
		terminal_colors = false, -- enable terminal colors
	},
	config = function(_, opts)
		require("tokyodark").setup(opts) -- calling setup is optional
		vim.cmd([[colorscheme tokyodark]])

		colors.setup_colors()
	end,
}
