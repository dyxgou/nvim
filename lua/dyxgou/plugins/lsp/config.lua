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
			M.on_attach(args.buf)
		end,
	})

	local lua_lsp_settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = {
				library = {
					vim.fn.expand("$VIMRUNTIME/lua"),
					vim.fn.stdpath("data") .. "/lazy/lazy.nvim/lua/lazy",
					"${5rd}/luv/library",
				},
			},
		},
	}

	-- Use new vim.lsp.config API for Neovim 3.11+
	vim.lsp.config("*", { capabilities = M.capabilities, on_init = M.on_init })
	vim.lsp.config("lua_ls", { settings = lua_lsp_settings })
	vim.lsp.enable("lua_ls")

	vim.lsp.config("gopls", {
		settings = {
			gopls = {
				analyses = {
					fieldalignment = true,
				},
				staticcheck = true,
				semanticTokens = false,
				completeUnimported = true,
				annotations = {
					escape = true,
					inline = true,
					bounds = true,
				},
			},
		},
	})

	vim.lsp.enable("gopls")

	vim.lsp.config("astro", {
		before_init = function(_, config)
			local util = require("lspconfig.util")
			local tsdk = util.get_typescript_server_path(config.root_dir)
			if tsdk == "" then
				local npm_root = vim.fn.systemlist("npm root -g")
				if vim.v.shell_error == 0 and npm_root[1] then
					tsdk = npm_root[1] .. "/typescript/lib"
				end
			end
			config.init_options = config.init_options or {}
			config.init_options.typescript = config.init_options.typescript or {}
			config.init_options.typescript.tsdk = tsdk
		end,
	})
	vim.lsp.enable("astro")

	vim.lsp.config("nixd", {
		cmd = { vim.fn.expand("~/.local/bin/nixd") },
		filetypes = { "nix" },
		root_markers = { "flake.nix", ".git" },
	})

	vim.lsp.enable("nixd")

	vim.filetype.add({
		filename = {
			Caddyfile = "caddy",
		},
	})

	vim.lsp.config("caddy_ls", {
		cmd = { "caddy-language-server" },
		filetypes = { "caddy" },
		root_markers = { "Caddyfile" },
	})

	vim.lsp.enable("caddy_ls")
end

return M
