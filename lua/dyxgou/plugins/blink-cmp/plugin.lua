return {
  'saghen/blink.cmp',
  dependencies = {
    'saghen/blink.lib',
    'rafamadriz/friendly-snippets',
  },

  build = function()
    require('blink.cmp').build():pwait()
  end,

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      preset = "none",
      ['<CR>'] = { 'accept', 'fallback' },
      ['<Tab>'] = {
        function(cmp)
          if cmp.snippet_active() then
            return cmp.accept()
          else
            return cmp.select_next()
          end
        end,
        'snippet_forward',
        'fallback'
      },
      ['<S-Tab>'] = { 'select_prev', 'fallback_to_mappings' },

      ['<C-u>'] = { 'scroll_documentation_up', 'fallback' },
      ['<C-d>'] = { 'scroll_documentation_down', 'fallback' },

      ['<C-k>'] = { 'show', 'show_documentation', "hide_documentation", 'fallback' },
    },

    -- (Default) Only show the documentation popup when manually triggered
    completion = {
      trigger = {
        show_on_insert = true
      },
      documentation = { auto_show = false },

      menu = {
        border = "rounded",

        draw = {
          columns = {
            { "label",     gap = 1 },
            { "kind_icon", gap = 1 },
          },
          components = {
            label = {
              text = function(ctx)
                return require("colorful-menu").blink_components_text(ctx)
              end,
              highlight = function(ctx)
                return require("colorful-menu").blink_components_highlight(ctx)
              end,
            },
          },
        }
      },
    },
  },

  sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },

  fuzzy = {
    implementation = "rust",
  }
}
