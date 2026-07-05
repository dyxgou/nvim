local M = {}

local function setup_colors()
  vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = "#212234" })
end

M.setup_colors = setup_colors

return M
