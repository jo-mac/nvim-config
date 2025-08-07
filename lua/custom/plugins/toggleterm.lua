return {
  {
    'akinsho/toggleterm.nvim',
    tag = '*',
    config = function()
      require('toggleterm').setup {
        start_in_insert = true,
      } -- Ensures the plugin is properly set up

      -- Keybinding to toggle the terminal with Ctrl + t
      vim.keymap.set('n', '<C-t>', '<cmd>ToggleTerm<CR>', { noremap = true, silent = true })
      vim.keymap.set('t', '<C-t>', '<cmd>ToggleTerm<CR>', { noremap = true, silent = true }) -- Works inside the terminal too
    end,
  },
}
