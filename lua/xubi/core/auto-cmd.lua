vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight yanked text',
  group = vim.api.nvim_create_augroup('xubi-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})
