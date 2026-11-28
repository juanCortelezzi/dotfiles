---@param mode string|string[]
---@param lhs string
---@param rhs string|function
---@param opts? vim.keymap.set.Opts
local function map(mode, lhs, rhs, opts)
  local free_modes = {}
  for _, m in ipairs(type(mode) == "table" and mode or { mode }) do
    if vim.fn.maparg(lhs, m) == "" then
      table.insert(free_modes, m)
    else
      vim.notify(
        ("keymap '%s' in mode '%s' is already in use"):format(lhs, m),
        vim.log.levels.WARN
      )
    end
  end

  if #free_modes == 0 then
    return
  end

  opts = opts or {}
  opts.silent = opts.silent ~= false
  vim.keymap.set(free_modes, lhs, rhs, opts)
end

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
map(
  "n",
  "<C-Left>",
  "<cmd>vertical resize -2<cr>",
  { desc = "Decrease window width" }
)
map(
  "n",
  "<C-Right>",
  "<cmd>vertical resize +2<cr>",
  { desc = "Increase window width" }
)

map(
  { "i", "n" },
  "<esc>",
  "<cmd>noh<cr><esc>",
  { desc = "Escape and clear hlsearch" }
)

-- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
map(
  { "n", "x", "o" },
  "n",
  "'Nn'[v:searchforward]",
  { expr = true, desc = "Next search result" }
)
map(
  { "n", "x", "o" },
  "N",
  "'nN'[v:searchforward]",
  { expr = true, desc = "Prev search result" }
)

-- better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

map("n", "<leader>x", ":source %<CR>")
