-- Markdown rendering for Neovim with scaled headings
return {
  "ETieppo/scaled_markdown.nvim",
  priority = 1000,
  ft = "markdown",
  opts = {
    enabled = false,
    gradient = {
      colors = "#f0f0f0",
    },
    reveal = {
      cursor_line = false,
      visual_selection = true,
    },
  },
}
