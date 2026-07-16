return {
  {
    "echasnovski/mini.nvim",
    dependencies = { 'echasnovski/mini.icons', version = false },
    version = "*",
    config = function()
      -- HIGHLIGHT WORD UNDER CURSOR
      require("mini.cursorword").setup()


      -- AUTOPAIRS
      require('mini.pairs').setup()

      -- COMPLETIONS
      -- require("mini.completion").setup()

      require("mini.icons").setup()

      -- NOTIFICATIONS
      -- require("mini.notify").setup()


      -- SURROUND
      -- require("mini.surround").setup()

      -- COMPLETION
      require("mini.completion").setup({
        autocomplete = false,
        lsp_completion = {
          source_func = "omnifunc",
        }
      })
      -- Ctrl-Space to trigger completion
      vim.keymap.set('i', '<M-Space>', '<C-x><C-o>', { desc = 'Trigger LSP Completion', remap = true })

      vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
        callback = function()
          local is_source_file = vim.bo.buftype == "" and vim.fn.expand("%") ~= ""
          vim.b.minicompletion_disable = not is_source_file
        end,
      })
    end,
  },
}
