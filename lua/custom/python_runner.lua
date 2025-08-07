local M = {}

-- Function to run the current Python file in ToggleTerm
function M.run_curr_python_file()
  local file_name = vim.api.nvim_buf_get_name(0)

  if file_name == '' then
    print 'No file is open!'
    return
  end

  -- Define the terminal
  local Terminal = require('toggleterm.terminal').Terminal

  -- Create a new terminal instance (or reuse an existing one)
  local py_terminal = Terminal:new {
    cmd = 'python3 ' .. vim.fn.shellescape(file_name), -- Run Python file
    direction = 'horizontal', -- Open in horizontal split
    close_on_exit = false, -- Keep terminal open after execution
    hidden = true, -- Keeps it from showing until toggled
  }

  -- Toggle the terminal
  py_terminal:toggle()
end

-- Keybinding to run Python file
vim.keymap.set('n', '<leader><cr>', M.run_curr_python_file, { desc = 'Run .py file in ToggleTerm' })

return M
