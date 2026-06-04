return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  event = {
    -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
    -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
    -- refer to `:h file-pattern` for more examples
    "BufReadPre /development/obsidian/*.md",
    "BufNewFile /development/obsidian/*.md",
  },

  mappings = {
    -- Smart action depending on context, either follow link or toggle checkbox.
    ["<cr>"] = {
      action = function()
        return require("obsidian").util.gf_passthrough()
      end,
      opts = { buffer = true, expr = true },
    }
  },

  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = {
    legacy_commands = false,
    workspaces = {
      {
        name = "personal",
        path = "/development/obsidian/",
      },
    },

    templates = {
      folder = "templates",
    },
  },

  completion = {
    nvim_cmp = true,
    blink = false,
    min_chars = 2,
  },
}
