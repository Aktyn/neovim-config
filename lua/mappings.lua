require("nvchad.mappings")

local map = vim.keymap.set
local nomap = vim.keymap.del

nomap("n", "<leader>cm")
nomap("n", "<leader>gt")
nomap("n", "<leader>h")
nomap("n", "<leader>n") -- Unmap "toggle line number" mapping
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down" })
map("n", "<C-Up>", "<C-u>", { desc = "Scroll up" })
map("n", "<C-Down>", "<C-d>", { desc = "Scroll down" })

map("i", "<C-c>", "<Esc>", { desc = "Exit insert mode" })

-- Window navigation
map("n", "<C-w>Left", "<C-w>h", { desc = "Window left" })
map("n", "<C-w>Down", "<C-w>j", { desc = "Window down" })
map("n", "<C-w>Up", "<C-w>k", { desc = "Window up" })
map("n", "<C-w>Right", "<C-w>l", { desc = "Window right" })

-- nomap("n", "<C-h>")
-- nomap("n", "<C-j>")
-- nomap("n", "<C-k>")
-- nomap("n", "<C-l>")
map("n", "<C-l>", function()
  vim.diagnostic.open_float()
end, { desc = "Show diagnostics" })

-- Remap delete and change motions to use black hole register
map("n", "x", "d", { noremap = true, silent = true })
map("n", "xx", "dd", { noremap = true, silent = true })
map("n", "X", "D", { noremap = true, silent = true })
map("n", "d", '"_d', { noremap = true, silent = true })
map("n", "D", '"_D', { noremap = true, silent = true })
map("n", "c", '"_c', { noremap = true, silent = true })
map("n", "C", '"_C', { noremap = true, silent = true })
map("v", "x", "d", { noremap = true, silent = true })
map("v", "X", "D", { noremap = true, silent = true })
map("v", "d", '"_d', { noremap = true, silent = true })
map("v", "D", '"_D', { noremap = true, silent = true })
map("v", "c", '"_c', { noremap = true, silent = true })
map("v", "C", '"_C', { noremap = true, silent = true })

-- map("n", ";", ":", { desc = "CMD enter command mode" })
map("n", "<leader>go", function()
  require("snacks").gitbrowse()
end, { desc = "Open file on remote" })

map("n", "<leader>to", function()
  local base46 = require("base46")
  base46.toggle_transparency()
end, { desc = "Toggle transparency" })

map("n", "<leader><leader>", ":Telescope find_files hidden=false<cr>", { desc = "Find files within open project" })
map("n", "<leader>bb", ":buffer #<cr>", { desc = "Select previous buffer" })
-- map("i", "<C-v>", '<ESC>l"+Pli') -- Paste insert mode
map("i", "<C-v>", "<ESC>pa") -- Paste insert mode
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map("n", "<C-s>", ":wa<CR>") -- Save
map("n", "<C-M-a>", "ggVG", { desc = "Select all" })
map("i", "<C-s>", "<C-o>:wa<CR>", { noremap = true, desc = "Save all in insert mode" })
map("i", "<C-z>", "<C-o>u", { noremap = true, silent = true })
map("i", "<C-u>", "<Esc><C-r>a", { noremap = true, silent = true })

-- Remove current line or selected lines
map("n", "<C-S-k>", '"_dd', { noremap = true, silent = true })
map("v", "<C-S-k>", '"_d', { noremap = true, silent = true })
map("i", "<C-S-k>", '<Esc>"_ddi', { noremap = true, silent = true })

-- Duplicate current/selected line(s) below
map("n", "<C-S-d>", "yyp", { noremap = true, silent = true })
map("v", "<C-S-d>", ":t '>+1<CR>gv", { noremap = true, silent = true })
map("i", "<C-S-d>", "<Esc>yypgi", { noremap = true, silent = true })

-- Move selected lines up/down
map("n", "<C-S-Up>", ":move .-2<CR>==", { noremap = true, silent = true })
map("n", "<C-S-Down>", ":move .+1<CR>==", { noremap = true, silent = true })
map("v", "<C-S-Up>", ":move '<-2<CR>gv=gv", { noremap = true, silent = true })
map("v", "<C-S-Down>", ":move '>+1<CR>gv=gv", { noremap = true, silent = true })
map("i", "<C-S-Up>", "<Esc>:move .-2<CR>==gi", { noremap = true, silent = true })
map("i", "<C-S-Down>", "<Esc>:move .+1<CR>==gi", { noremap = true, silent = true })

-- Delete word backward (Ctrl+Backspace)
map("i", "<C-BS>", "<C-W>", { desc = "Delete word backward" })
map("i", "<C-H>", "<C-W>", { desc = "Delete word backward" })

-- Delete word forward (Ctrl+Delete)
map("i", "<C-DEL>", "<C-O>dw", { desc = "Delete word forward" })

-- Linting
-- nomap("n", "<leader>fm")
-- map("n", "<C-S-l>", ":LspEslintFixAll<cr>", { silent = true, noremap = true, desc = "Fix all linter issues" })
-- map("i", "<C-S-l>", "<Esc>:LspEslintFixAll<CR>i", { silent = true, noremap = true, desc = "Fix all linter issues" })

--- Project management
map(
  "n",
  "<leader>qS",
  "<cmd>NeovimProjectHistory<cr>",
  { desc = "Show recent sessions", noremap = true, silent = true }
)
map("n", "<leader>qd", "<cmd>NeovimProjectDiscover<cr>", { desc = "Discover sessions", noremap = true, silent = true })

--- Better definitions jumping
-- Go to definition
map("n", "<F12>", function(arg)
  local params = vim.lsp.util.make_position_params(0, "utf-8")
  vim.lsp.buf_request(0, "textDocument/definition", params, function(_, result, _, _)
    local function location_equal(loc)
      -- Support both Location and LocationLink
      local uri
      local range
      if loc.uri then
        uri = loc.uri
        range = loc.range
      elseif loc.targetUri then
        uri = loc.targetUri
        range = loc.targetRange
      end
      if not uri or not range then
        return false
      end
      -- Compare with current buffer/position
      local bufnr = vim.api.nvim_get_current_buf()
      local curr_uri = vim.uri_from_bufnr(bufnr)
      local curr_row, curr_col = unpack(vim.api.nvim_win_get_cursor(0))
      -- LSP is zero-based, Neovim is one-based
      if
        uri == curr_uri
        and curr_row - 1 >= range.start.line
        and curr_row - 1 <= range["end"].line
        and curr_col >= range.start.character
        and curr_col <= range["end"].character
      then
        return true
      end
      return false
    end

    local found = false
    if result and not vim.tbl_isempty(result) then
      local first = result[1] or result
      if not location_equal(first) then
        found = true
        vim.lsp.buf.definition(arg)
      end
    end
    if not found then
      vim.cmd("Telescope lsp_references")
    end
  end)
end, { noremap = true, silent = true })

map("n", "<F11>", function()
  vim.cmd("Telescope lsp_references")
end, { noremap = true, silent = true })

--- Advanced search
-- Find in current buffer
map({ "n", "i" }, "<C-f>", function()
  require("telescope.builtin").current_buffer_fuzzy_find()
end, { desc = "Find in current buffer" })

map("v", "<C-f>", function()
  vim.cmd('normal! "vy')
  local selection = vim.fn.getreg("v")
  selection = selection:gsub("\n", " ")
  if selection ~= "" then
    require("telescope.builtin").current_buffer_fuzzy_find({
      default_text = selection,
    })
  else
    require("telescope.builtin").current_buffer_fuzzy_find()
  end
end, { noremap = true, silent = true, desc = "Telescope search for selected text in current buffer" })

map("n", "<C-S-f>", function()
  require("telescope.builtin").grep_string({
    search = "",
    only_sort_text = true,
  })
end, { desc = "Search in workspace (fuzzy)" })

map("v", "<C-S-f>", function()
  vim.cmd('normal! "vy')
  local selection = vim.fn.getreg("v")
  selection = selection:gsub("\n", " ")
  if selection ~= "" then
    require("telescope.builtin").grep_string({
      search = selection,
      only_sort_text = true,
    })
  else
    require("telescope.builtin").grep_string({
      search = "",
      only_sort_text = true,
    })
  end
end, { noremap = true, silent = true, desc = "Telescope search for selected text in workspace (fuzzy)" })

nomap("n", "<leader>fb")
map("n", "<leader>fb", function()
  require("telescope.builtin").buffers({
    sort_mru = true, -- Sort by most recently used
    ignore_current_buffer = true,
  })
end, { desc = "Recent buffers" })
map(
  "n",
  "<Leader><Leader>",
  [[<cmd>lua require('telescope').extensions.recent_files.pick()<CR>]],
  { noremap = true, silent = true, desc = "Recent files" }
)

-- Buffertabs navigation
map({ "n" }, "<C-M-Right>", function()
  require("bufferline").move(1)
end, { desc = "move buffer to the right" })
map({ "n" }, "<C-M-Left>", function()
  require("bufferline").move(-1)
end, { desc = "move buffer to the left" })

map({ "n" }, "<S-tab>", function()
  require("bufferline").cycle(-1)
end, { desc = "cycle to previous buffer" })

map({ "n" }, "<leader>x", "<cmd>BufferLineCyclePrev<cr><cmd>bdelete! #<cr>", { desc = "close current buffer" })

-- Todo comments
map(
  "n",
  "<leader>ft",
  "<cmd>TodoTelescope keywords=TODO,FIX<cr>",
  { desc = "Discover TODOs", noremap = true, silent = true }
)
map("n", "<leader>tt", "<cmd>TodoLocList<cr>", { desc = "Localize TODOs", noremap = true, silent = true })

-- Inlay hints
map("n", "<leader>uh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(), nil)
end, { desc = "Toggle Inlay Hints" })

-- CursorTab / Buffer navigation conflict resolution
map("n", "<tab>", function()
  local has_cursortab, cursortab = pcall(require, "cursortab")
  local has_cursortab_ui, cursortab_ui = pcall(require, "cursortab.ui")
  local has_supermaven, supermaven = pcall(require, "supermaven-nvim.completion_preview")

  if has_cursortab and has_cursortab_ui and (cursortab_ui.has_completion() or cursortab_ui.has_cursor_prediction()) then
    cursortab.accept()
  elseif has_supermaven and supermaven.has_suggestion() then
    supermaven.on_accept_suggestion()
  else
    require("bufferline").cycle(1)
  end
end, { desc = "Accept suggestion or goto next buffer" })

-- Codecompletion mappings
map("n", "<leader>aci", "<cmd>CodeCompanion<cr>", { desc = "Inline prompt" })
map("n", "<leader>aca", "<cmd>CodeCompanionChat<cr>", { desc = "Toggle code companion chat" })

map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Toggle pinned buffer" })

-- Neotest mappings
map("n", "<leader>tn", function()
  require("neotest").run.run()
end, { desc = "Run nearest test" })

map("n", "<leader>tf", function()
  require("neotest").run.run(vim.fn.expand("%"))
end, { desc = "Run test file" })

map("n", "<leader>ts", function()
  require("neotest").summary.toggle()
end, { desc = "Toggle test summary" })

map("n", "<leader>tp", function()
  require("neotest").output.open({ enter = true })
end, { desc = "Show test output" })

map(
  "n",
  "<leader>twr",
  "<cmd>lua require('neotest').run.run({ vitestCommand = 'vitest --watch' })<cr>",
  { desc = "Run Watch" }
)

map(
  "n",
  "<leader>twf",
  "<cmd>lua require('neotest').run.run({ vim.fn.expand('%'), vitestCommand = 'vitest --watch' })<cr>",
  { desc = "Run Watch File" }
)

-- DiffBandit mappings
map(
  "n",
  "<leader>gdc",
  ":DiffBanditGitCurrent<cr>",
  { silent = true, noremap = true, desc = "Diff current file with Git" }
)

-- Overseer mappings
map("n", "<leader>oo", ":OverseerToggle<cr>", { silent = true, noremap = true, desc = "Toggle overseer panel" })
map("n", "<leader>or", ":OverseerRun<cr>", { silent = true, noremap = true, desc = "Run overseer task template" })
map("n", "<leader>ot", ":OverseerTaskAction<cr>", { silent = true, noremap = true, desc = "Select overseer task" })

-- Scaled Markdown mappings
map("n", "<leader>mt", "<cmd>ScaledMarkdown toggle<cr>", { desc = "Toggle Scaled Markdown" })
map("n", "<leader>me", "<cmd>ScaledMarkdown enable<cr>", { desc = "Enable Scaled Markdown" })
map("n", "<leader>md", "<cmd>ScaledMarkdown disable<cr>", { desc = "Disable Scaled Markdown" })
map("n", "<leader>mr", "<cmd>ScaledMarkdown refresh<cr>", { desc = "Refresh Scaled Markdown" })

-- Override NvChad's broken <leader>ra rename mapping with native LSP rename (same as grn)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    map("n", "<leader>ra", function()
      vim.lsp.buf.rename()
    end, { buffer = args.buf, desc = "LSP: Rename symbol" })
  end,
})
