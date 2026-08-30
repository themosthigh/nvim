-- List the file types you want to enable Tree-sitter for
local supported_filetypes = { "lua", "php", "javascript", "typescript", "javascriptreact", "typescriptreact", "rust",
  "go", "c", "markdown", "css", "html",
  "svelte", "astro", "regex" }

vim.api.nvim_create_autocmd("FileType", {
  pattern = supported_filetypes,
  callback = function()
    -- Safely attempt to start Tree-sitter for the current buffer
    pcall(vim.treesitter.start)
  end,
})


return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
  },
  {
    'JoosepAlviste/nvim-ts-context-commentstring',
  }
}
