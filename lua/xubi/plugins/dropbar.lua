return {
  'Bekaboo/dropbar.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = { 'BufReadPost', 'BufNewFile' },
  keys = {
    {
      '<leader>b',
      function()
        require('dropbar.api').pick()
      end,
      desc = '[B]readcrumb pick (focus & select)',
    },
    {
      'gm',
      function()
        require('dropbar.api').goto_context_start()
      end,
      desc = '[G]oto enclosing [M]ethod/symbol start',
    },
  },
  opts = {},
}
