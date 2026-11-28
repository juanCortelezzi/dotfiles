---@type LazySpec
return {
  {
    "saghen/blink.cmp",
    version = "*",
    enabled = true,
    dependencies = {
      "rafamadriz/friendly-snippets",
      {
        "folke/lazydev.nvim",
        optional = true,
      },
    },
    opts_extend = { "sources.default" },
    opts = {
      keymap = {
        preset = "default",
        ["<Tab>"] = false,
      },
      -- signature = { enabled = true },
      completion = {
        menu = {
          border = "rounded",
        },
        documentation = {
          window = {
            border = "rounded",
          },
        },
      },
      sources = {
        default = {
          "lazydev",
          "lsp",
          "path",
          "snippets",
          "buffer",
        },
        providers = {
          buffer = {
            min_keyword_length = 5,
          },
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            -- make lazydev completions top priority (see `:h blink.cmp`)
            score_offset = 100,
          },
        },
      },
    },
  },
}
