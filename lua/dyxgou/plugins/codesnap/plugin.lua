return {
	"mistricky/codesnap.nvim",
	tag = "v2.0.0-beta.17",
	enabled = false,

	keys = {
		{ "<leader>cc", "<cmd>CodeSnap<cr>", mode = "v", desc = "Save selected code snapshot into clipboard" },
	},

	lazy = false,

	config = function()
		require("codesnap").setup({
			title = "@dyxgou",
			save_path = "~/Pictures",
			watermark = "",
			has_breadcrumbs = true,
			has_line_number = true,
		})
	end,
}
