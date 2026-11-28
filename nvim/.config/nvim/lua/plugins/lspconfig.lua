---@param client vim.lsp.Client
---@param bufnr integer
local function on_attach(client, bufnr)
  if
    client:supports_method("textDocument/codeLens", bufnr)
    and vim.bo[bufnr].buftype == ""
  then
    vim.lsp.codelens.enable(true, { bufnr = bufnr })
  end

  local keymap = vim.keymap.set

  keymap(
    "n",
    "gd",
    vim.lsp.buf.definition,
    { buffer = bufnr, desc = "Go to definition" }
  )
  keymap("n", "K", function()
    vim.lsp.buf.hover({
      max_width = math.max(math.floor(vim.o.columns * 0.4), 60),
      border = "rounded",
    })
  end, {
    buffer = bufnr,
    desc = "Hover",
  })
  keymap("n", "grn", vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename" })
  keymap(
    "n",
    "grr",
    "<cmd>Telescope lsp_references<CR>",
    { buffer = bufnr, desc = "Get references" }
  )
  keymap(
    "n",
    "gra",
    vim.lsp.buf.code_action,
    { buffer = bufnr, desc = "Code action" }
  )
  keymap(
    "i",
    "<C-s>",
    vim.lsp.buf.signature_help,
    { buffer = bufnr, desc = "Signature help" }
  )
  keymap("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
  end, { buffer = bufnr, desc = "Jump to previous diagnostic" })
  keymap("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
  end, { buffer = bufnr, desc = "Jump to next diagnostic" })
end

---@type LazySpec
return {
  {
    "neovim/nvim-lspconfig",
    lazy = true,
    config = function()
      vim.lsp.enable("ocamllsp")
    end,
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    cmd = "LazyDev",
    opts = {
      library = {
        "lazy.nvim",
        -- See the configuration section for more details
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    build = ":MasonUpdate",
    lazy = false,
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "neovim/nvim-lspconfig",
      "mason-org/mason.nvim",
      { "saghen/blink.cmp", optional = true },
    },
    opts = {
      ensure_installed = { "tsc", "lua_ls", "oxlint", "stylua" },
      automatic_enable = { exclude = { "stylua", "ts_ls" } },
    },

    init = function()
      vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
        },
        severity_sort = true,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user.lsp", { clear = true }),
        callback = function(event)
          local client = assert(vim.lsp.get_client_by_id(event.data.client_id))
          on_attach(client, event.buf)
        end,
      })

      vim.lsp.config.nextls = {
        cmd = { "nextls", "--stdio" },
        init_options = {
          extensions = {
            credo = { enable = true },
          },
          experimental = {
            completions = { enable = true },
          },
        },
        root_markers = { "mix.exs", ".git" },
      }

      vim.lsp.config("lua_ls", {
        settings = { Lua = { codeLens = { enable = false } } },
      })

      vim.lsp.config.tailwindcss = {
        settings = {
          tailwindCSS = {
            experimental = {
              classRegex = {
                { "tv\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
              },
            },
          },
        },
      }
    end,
  },
}
