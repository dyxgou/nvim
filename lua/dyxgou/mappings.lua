local map = vim.keymap.set
local nomap = vim.keymap.del

-- Nvim Keybindings
map({ "n", "i", "v" }, "<C-z>", "<cmd>u<CR>", { desc = "Go back in the file" })
map({ "n", "i", "v" }, "<C-s>", "<cmd>wa<cr>", { desc = "Save all files" })
map("n", "Q", "<nop>")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "<leader>x", "<cmd>q<CR>", { desc = "Close and save the buffer" })
map("n", "J", "m`o<Esc>``", { desc = "Create a line under", silent = true })

map("n", "+", "<C-a>", { desc = "Increment a number" })
map("n", "-", "<C-x>", { desc = "Decrement a number" })

--Normal Keybindings
map("n", "<leader>e", "$a", { desc = "Go to the end of the line" })
map("n", "<leader>j", "_", { desc = "Go to the beginning of the line" })
map("n", "<C-a>", "ggVG")

-- Quick fix list
map("n", "<M-j>", "<cmd>cnext<CR>", { desc = "Go to the next qf list item" })
map("n", "<M-k>", "<cmd>cprev<CR>", { desc = "Go to the prev qf list item" })

-- Copy Stuff around
map("v", "<leader>y", '"+y', { desc = "Use pc clipboard" })

-- Windows
map("n", "<leader>a", "<C-w><Left>", { desc = "Move between windows" })
map("n", "<leader>d", "<C-w><Right>", { desc = "Move to the window in the right" })
map("n", "<leader>w", "<C-w><Up>", { desc = "Move to the window in the up" })
map("n", "<leader>s", "<C-w><Down>", { desc = "Move to the window in the down" })
-- Move code
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move a line of code upwards" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move a line of code downwards" })

-- Neotree
map("n", "<C-b>", "<cmd>NvimTreeToggle right<CR>", { desc = "Open up neotree" })
--Telescope

local builtin = require("telescope.builtin")

map("n", "<leader>pf", builtin.find_files, { desc = "Find files in Telescope" })
map("n", "<leader>ps", builtin.live_grep, { desc = "Find words in Telescope" })
map("n", "<leader>pm", builtin.marks, { desc = "Find marks in all buffers" })
map("n", "<leader>pd", builtin.lsp_document_symbols, { desc = "Find symbols in the current file" })
map("i", "<C-i>", function()
	print("hello")
	builtin.quickfix()
end, { desc = "Opens the results on a quick fix list" })
--- Obsidian

map("n", "<leader>oo", "<cmd>ObsidianOpen<CR>", { desc = "Open Obsidian" })
map("n", "<leader>op", function()
	return require("obsidian").util.gf_passthrough()
end, { desc = "Open obisidian wiki link" })

map("n", "<leader>ot", function()
	return require("obsidian").util.toggle_checkbox()
end, { desc = "Toggle obsidian checkbox" })

map("n", "<cr>", function()
	return require("obsidian").util.smart_action()
end, { desc = "Toggle obsidian checkbox" })

map("n", "G", "Gzz", { desc = "Go to the bottom of the file and center it" })

function toggleZenMode()
	local is_zen = false

	return function()
		if is_zen then
			vim.cmd("close")
		else
			vim.cmd("ZenMode")
		end

		is_zen = not is_zen
	end
end

map("n", "<leader>z", toggleZenMode(), { desc = "Toggle zen mode" })

map("n", "<leader>t", "<cmd>DBUIToggle<CR>", { desc = "Toggle DB UI" })
map("n", "<leader>n", "<cmd>tabnew<CR>", { desc = "Creates a new tab" })
