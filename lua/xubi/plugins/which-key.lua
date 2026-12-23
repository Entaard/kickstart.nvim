return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    spec = {
      { '<leader>b', group = '[B]readcrumb / Git blame' },
      { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
      { '<leader>d', group = '[D]ocument' },
      { '<leader>e', group = '[E]xplorer' },
      { '<leader>j', group = '[J]ump' },
      { '<leader>r', group = '[R]ename' },
      { '<leader>s', group = '[S]earch' },
      { '<leader>t', group = '[T]oggle / Tabs' },
      { '<leader>w', group = '[W]orkspace / Windows' },
    },
  },
}
