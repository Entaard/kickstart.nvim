local parsers = {
  'bash',
  'c',
  'c_sharp',
  'diff',
  'gdscript',
  'html',
  'json',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'toml',
  'vim',
  'vimdoc',
  'yaml',
}

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  keys = {
    {
      '<C-space>',
      function()
        vim.treesitter.select 'parent'
      end,
      mode = { 'n', 'x' },
      desc = 'Expand treesitter selection',
    },
    {
      '<BS>',
      function()
        vim.treesitter.select 'child'
      end,
      mode = 'x',
      desc = 'Shrink treesitter selection',
    },
  },
  config = function()
    require('nvim-treesitter').install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      desc = 'Enable treesitter highlighting and indentation',
      group = vim.api.nvim_create_augroup('xubi-treesitter', { clear = true }),
      pattern = vim.iter(parsers):map(vim.treesitter.language.get_filetypes):flatten():totable(),
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
