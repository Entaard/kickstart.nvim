return {
  'smoka7/hop.nvim',
  version = '*',
  keys = {
    { '<leader>jw', '<cmd>HopWord<CR>', desc = '[J]ump to [W]ord' },
    { '<leader>jl', '<cmd>HopLine<CR>', desc = '[J]ump to [L]ine' },
    { '<leader>jc', '<cmd>HopChar2<CR>', desc = '[J]ump to [C]har' },
    { '<leader>jn', '<cmd>HopNodes<CR>', desc = '[J]ump to [N]odes' },
  },
  opts = { keys = 'etovxqpdygfblzhckisuran' },
}
