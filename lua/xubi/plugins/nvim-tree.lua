return {
  'nvim-tree/nvim-tree.lua',
  lazy = false,
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  keys = {
    { '<leader>ee', '<cmd>NvimTreeToggle<CR>', desc = 'Toggle file explorer' },
    { '<leader>ef', '<cmd>NvimTreeFindFileToggle<CR>', desc = 'Toggle file explorer on current file' },
    { '<leader>ec', '<cmd>NvimTreeCollapse<CR>', desc = 'Collapse file explorer' },
    { '<leader>er', '<cmd>NvimTreeRefresh<CR>', desc = 'Refresh file explorer' },
  },
  opts = {
    view = {
      width = 75,
      relativenumber = true,
      side = 'right',
    },
    renderer = {
      indent_markers = { enable = true },
      icons = {
        glyphs = {
          folder = {
            arrow_closed = '',
            arrow_open = '',
          },
        },
      },
    },
    actions = {
      open_file = {
        quit_on_open = true,
        window_picker = { enable = false },
      },
    },
    filters = {
      dotfiles = true,
      custom = { '.DS_Store' },
    },
  },
}
