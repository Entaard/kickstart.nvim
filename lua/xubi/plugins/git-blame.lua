return {
  'f-person/git-blame.nvim',
  event = 'VeryLazy',
  keys = {
    { '<leader>bt', '<cmd>GitBlameToggle<CR>', desc = 'Git [B]lame [T]oggle' },
    { '<leader>boc', '<cmd>GitBlameOpenCommitURL<CR>', desc = 'Git [B]lame [O]pen [C]ommit URL' },
    { '<leader>bcc', '<cmd>GitBlameCopyCommitURL<CR>', desc = 'Git [B]lame [C]opy [C]ommit URL' },
    { '<leader>bcs', '<cmd>GitBlameCopySHA<CR>', desc = 'Git [B]lame [C]opy [S]HA' },
    { '<leader>bof', '<cmd>GitBlameOpenFileURL<CR>', desc = 'Git [B]lame [O]pen [F]ile URL' },
    { '<leader>bcf', '<cmd>GitBlameCopyFileURL<CR>', desc = 'Git [B]lame [C]opy [F]ile URL' },
  },
  opts = {
    message_template = '<author>, <date> • <summary>',
    message_when_not_committed = '',
    date_format = '%d-%m-%Y %H:%M:%S',
    virtual_text_column = 120,
  },
}
