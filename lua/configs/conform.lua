local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "biome", "eslint", "prettier" },
    javascriptreact = { "biome", "eslint", "prettier" },
    typescript = { "biome", "eslint", "prettier" },
    typescriptreact = { "biome", "eslint", "prettier" },
    json = { "biome", "prettier" },
    jsonc = { "biome", "prettier" },
    css = { "biome", "prettier" },
    c = { "clang_format" },
    cpp = { "clang_format" },
    cmake = { "cmake_format" },
    rust = { "rustfmt" },
    toml = { "taplo" },
  },
  default_format_opts = {
    lsp_format = "prefer", -- Use LSP formatter if available
  },
  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
