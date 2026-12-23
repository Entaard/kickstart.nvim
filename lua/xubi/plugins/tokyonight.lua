return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000,
  opts = {
    styles = { comments = { italic = false } },
    on_highlights = function(hl, c)
      hl.VirtColumn = { fg = c.bg_highlight }
    end,
  },
  config = function(_, opts)
    require('tokyonight').setup(opts)
    vim.cmd.colorscheme 'tokyonight-night'
  end,
}
