require("mason").setup()

local on_attach = require("dyxgou.plugins.lsp.on_attach").on_attach
local lsp = require("lspconfig")
local lsp_capabilities = require("cmp_nvim_lsp").default_capabilities()

local languages = {
	"lua_ls",
	"ts_ls",
	"tailwindcss",
	"astro",
	"pyright",
	"eslint",
	"docker_compose_language_service",
	"dockerls",
	"cssls",
	"kotlin_language_server",
	"jsonls",
	"svelte",
	"gopls",
	"jdtls",
	"html",
	"dockerls",
	"docker_compose_language_service",
	"clangd",
}

for _, language in ipairs(languages) do
	lsp[language].setup({
		on_attach = on_attach,
		capabilities = lsp_capabilities,
	})
end

lsp.emmet_language_server.setup({
	ft = { "typescript", "javascript", "javascriptreact", "typescriptreact", "css" },
	on_attach = on_attach,
	capabilities = lsp_capabilities,
})

lsp.markdown_oxide.setup({
	cmd = { "markdown-oxide" },
	filetypes = { "markdown" },
	root_dir = lsp.util.root_pattern(".git", "."),
})

lsp.omnisharp.setup({
	cmd = { "omnisharp", "--languageserver" },
	on_attach = on_attach,
	capabilities = lsp_capabilities,
})
