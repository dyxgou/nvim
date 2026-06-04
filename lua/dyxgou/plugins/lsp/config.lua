require("mason").setup()

local on_attach = require("dyxgou.plugins.lsp.on_attach")
local M = {}

M.on_attach = on_attach.on_attach
M.on_init = on_attach.on_init

M.capabilities = vim.lsp.protocol.make_client_capabilities()

M.capabilities.textDocument.completion.completionItem = {
	documentationFormat = { "markdown", "plaintext" },
	snippetSupport = true,
	preselectSupport = true,
	insertReplaceSupport = true,
	labelDetailsSupport = true,
	deprecatedSupport = true,
	commitCharactersSupport = true,
	tagSupport = { valueSet = { 1 } },
	resolveSupport = {
		properties = {
			"documentation",
			"detail",
			"additionalTextEdits",
		},
	},
}

M.defaults = function()
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(args)
			M.on_attach(_, args.buf)
		end,
	})

	local lua_lsp_settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = {
				library = {
					vim.fn.expand("$VIMRUNTIME/lua"),
					vim.fn.stdpath("data") .. "/lazy/lazy.nvim/lua/lazy",
					"${3rd}/luv/library",
				},
			},
		},
	}

	-- Use new vim.lsp.config API for Neovim 0.11+
	vim.lsp.config("*", { capabilities = M.capabilities, on_init = M.on_init })
	vim.lsp.config("lua_ls", { settings = lua_lsp_settings })
	vim.lsp.enable("lua_ls")
end

return M
