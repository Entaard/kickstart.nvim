return {
  'christoomey/vim-tmux-navigator',
  init = function()
    vim.g.tmux_navigator_preserve_zoom = 1
    -- The plugin's own terminal-mode mappings use Vim-only syntax and type garbage in Neovim terminals.
    vim.g.tmux_navigator_no_mappings = 1
  end,
  keys = {
    { '<C-h>', '<cmd>TmuxNavigateLeft<CR>', desc = 'Go to left window or tmux pane' },
    { '<C-j>', '<cmd>TmuxNavigateDown<CR>', desc = 'Go to lower window or tmux pane' },
    { '<C-k>', '<cmd>TmuxNavigateUp<CR>', desc = 'Go to upper window or tmux pane' },
    { '<C-l>', '<cmd>TmuxNavigateRight<CR>', desc = 'Go to right window or tmux pane' },
    { '<C-\\>', '<cmd>TmuxNavigatePrevious<CR>', desc = 'Go to previous window or tmux pane' },
  },
  cmd = { 'TmuxNavigateLeft', 'TmuxNavigateDown', 'TmuxNavigateUp', 'TmuxNavigateRight', 'TmuxNavigatePrevious' },
}
