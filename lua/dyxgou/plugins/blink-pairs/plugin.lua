return {
	"saghen/blink.pairs",
	dependencies = "saghen/blink.lib",

	version = "*",
	-- download prebuilt binaries from github releases, must be on a versioned release
	build = function()
		require("blink.pairs").download():pwait(60000)
	end,
	-- OR build from source
	-- build = function() require('blink.pairs').build():pwait(60000) end,

	--- @module 'blink.pairs'
	--- @type blink.pairs.Config
	opts = {
		mappings = {
			-- you can call require("blink.pairs.mappings").enable()
			-- and require("blink.pairs.mappings").disable()
			-- to enable/disable mappings at runtime
			enabled = true,
			cmdline = true,
			-- https://github.com/Saghen/blink.pairs/blob/main/lua/blink/pairs/config/mappings.lua#L52
			pairs = {},
		},
		highlights = {
			enabled = true,
			-- requires require('vim._core.ui2').enable({}), otherwise has no effect
			cmdline = true,
			-- set to { 'BlinkPairs' } to disable rainbow highlighting
			groups = { "BlinkPairsOrange", "BlinkPairsPurple", "BlinkPairsBlue" },
			-- -- pairs whose nesting is counted separately from the rest, or `true` for every pair
			-- separate = { "<" },
			unmatched_group = "BlinkPairsUnmatched",

			-- highlights matching pairs under the cursor
			matchparen = {
				-- optionally only for the given token types, e.g. 'delimiter'
				enabled = true,
				-- known issue where typing won't update matchparen highlight, disabled by default
				cmdline = false,
				-- also include pairs not on top of the cursor, but surrounding the cursor
				-- optionally only for the given token types, which must be a subset of `enabled`,
				-- if defined
				include_surrounding = true,
				group = "BlinkPairsMatchParen",
				priority = 250,
			},
		},
		debug = false,
	},

	config = function(_, opts)
		require("vim._core.ui2").enable({})
		require("blink.pairs").setup(opts)
	end,
}
