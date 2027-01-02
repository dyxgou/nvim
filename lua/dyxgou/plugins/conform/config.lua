return {
	default_format_opts = {
		stop_after_first = true,
	},
	formatters_by_ft = {
		lua = { "stylua" },
		typst = { "typstyle" },
		go = { "goimports", "gofmt", "golines", "gofumpt" },
		astro = { "biome", "prettier" },
		javascript = { "biome", "prettier" },
		typescript = { "biome", "prettier" },
		javascriptreact = { "biome", "prettier" },
		typescriptreact = { "biome", "prettier" },
		nix = { "nixfmt" },
		yaml = { "oxfmt" },
		java = { "google-java-format" },
		css = { "prettierd", "prettier" },
		svelte = { "biome" },
		csharp = { "cshapier" },
		rust = { "rustfmt" },
		sql = { "sql_formatter" },
		json = { "jsonlint" },
		cpp = { "clang-format" },
		godot = { "gdformat" },
		markdown = { "rumdl" },
		python = function(bufnr)
			if require("conform").get_formatter_info("ruff_format", bufnr).available then
				return { "ruff_format" }
			else
				return { "isort", "black" }
			end
		end,
		["*"] = { "codespell" },
		["_"] = { "trim_whitespace" },
	},
	format_on_save = {
		lsp_fallback = true,
		timeout_ms = 500,
	},
	format_after_save = {
		lsp_fallback = true,
	},
}
