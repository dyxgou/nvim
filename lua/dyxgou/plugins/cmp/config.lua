local cmp = require("cmp")
local luasnip = require("luasnip")

local kind_icons = {
  Text = "",
  Method = "󰆧",
  Function = "󰊕",
  Constructor = "",
  Field = "󰇽",
  Variable = "",
  Class = "󰠱",
  Interface = "",
  Module = "",
  Property = "󰜢",
  Unit = "",
  Value = "󰎠",
  Enum = "",
  Keyword = "󰌋",
  Snippet = "",
  Color = "󰏘",
  File = "󰈙",
  Reference = "",
  Folder = "󰉋",
  EnumMember = "",
  Constant = "󰏿",
  Struct = "",
  Event = "",
  Operator = "󰆕",
  TypeParameter = "󰅲",
}

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  sources = cmp.config.sources({
    { name = "path" },
    { name = "nvim_lsp" },
    { name = "buffer" },
    { name = "luasnip" },
    { name = "vim-dadbod-completion" },
  }),
  window = {
    completion = {
      border = {
        "╭",
        "─",
        "╮",
        "│",
        "╯",
        "─",
        "╰",
        "│",
      },
      winhighlight = "Normal:CmpNormal,FloatBorder:CmpBorder",
      col_offset = 0,
      side_padding = 1,
    },
    documentation = {
      border = "rounded",
      winhighlight = "Normal:CmpDoc,FloatBorder:CmpDocBorder",
    },
  },
  formatting = {
    format = function(entry, vim_item)
      local highlights_info = require("colorful-menu").cmp_highlights(entry)

      if highlights_info ~= nil then
        vim_item.abbr_hl_group = highlights_info.highlights
        vim_item.abbr = highlights_info.text
      end

      return vim_item
    end,
  },
  mapping = {
    ["<C-d>"] = cmp.mapping.scroll_docs(-4),
    ["<C-u>"] = cmp.mapping.scroll_docs(4),
    ["<C-m>"] = cmp.mapping.complete(),

    ["<CR>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        if luasnip.expandable() then
          luasnip.expand()
        else
          cmp.confirm({
            select = true,
          })
        end
      else
        fallback()
      end
    end),

    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.locally_jumpable(1) then
        luasnip.jump(1)
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.locally_jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  },
})

local cmp_autopairs = require("nvim-autopairs.completion.cmp")

local hl = vim.api.nvim_set_hl

cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
