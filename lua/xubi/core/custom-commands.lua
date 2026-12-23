vim.api.nvim_create_user_command('GetFullPath', function()
  vim.notify(vim.fn.expand '%:p')
end, { desc = 'Show the full path of the current file' })

vim.api.nvim_create_user_command('CopyFullPath', function()
  vim.fn.setreg('+', vim.fn.expand '%:p')
end, { desc = 'Copy the full path of the current file to the clipboard' })
