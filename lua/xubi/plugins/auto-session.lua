return {
  'rmagatti/auto-session',
  lazy = false,
  keys = {
    { '<leader>wr', '<cmd>AutoSession restore<CR>', desc = 'Restore session for cwd' },
    { '<leader>ww', '<cmd>AutoSession save<CR>', desc = 'Save session for auto session root dir' },
  },
  init = function()
    vim.o.sessionoptions = 'blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions'
  end,
  opts = {
    auto_restore = false,
    suppressed_dirs = { '~/', '~/Dev/', '~/Downloads', '~/Documents', '~/Desktop/' },
  },
}
