return {
  'saghen/blink.pairs',
  dependencies = 'saghen/blink.lib',

  version = '*', -- must be on a versioned release to download
  build = function() require('blink.pairs').download():pwait(60000) end,
  opts = {
    mappings = {
      enabled = true,
      cmdline = true,

      disabled_filetypes = {},
      pairs = {},
    },
    highlights = {
      enabled = true,
      -- requires , otherwise has no effect
      cmdline = true,
      groups = { 'BlinkPairsOrange', 'BlinkPairsPurple', 'BlinkPairsBlue' },
      unmatched_group = 'BlinkPairsUnmatched',

      -- highlights matching pairs under the cursor
      matchparen = {
        enabled = true,
        -- known issue where typing won't update matchparen highlight, disabled by default
        cmdline = false,
        -- also include pairs not on top of the cursor, but surrounding the cursor
        include_surrounding = false,
        group = 'BlinkPairsMatchParen',
        priority = 250,
      },
    },
    debug = false,
  },

  config = function(_, opts)
    require('vim._core.ui2').enable({})
    require('blink.pairs').setup(opts)
  end
}
