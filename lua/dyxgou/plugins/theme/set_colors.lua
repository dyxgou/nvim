local M = {}

local function setup_colors()
	vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = "#212234" })
	vim.api.nvim_set_hl(0, "BlinkPairsOrange", { fg = "#d19a66" })
	vim.api.nvim_set_hl(0, "BlinkPairsPurple", { fg = "#c678dd" })
	vim.api.nvim_set_hl(0, "BlinkPairsBlue", { fg = "#61afef" })
	vim.api.nvim_set_hl(0, "Visual", { bg = "#2f3043" })
end

M.setup_colors = setup_colors

return M
