return {
  'saghen/blink.cmp',
  version = '1.*',
  event = { 'BufReadPre', 'BufNewFile', 'InsertEnter' },
  dependencies = {
    {
      'L3MON4D3/LuaSnip',
      build = 'make install_jsregexp',
      dependencies = { 'rafamadriz/friendly-snippets' },
      config = function()
        require('luasnip.loaders.from_vscode').lazy_load()
      end,
    },
  },
  opts = {
    keymap = {
      preset = 'default',
      ['<C-j>'] = { 'select_next', 'fallback' },
      ['<C-k>'] = { 'select_prev', 'fallback' },
      ['<C-l>'] = {
        function()
          local luasnip = require 'luasnip'
          if luasnip.expand_or_locally_jumpable() then
            vim.schedule(luasnip.expand_or_jump)
          end
          return true
        end,
      },
      ['<C-h>'] = {
        'snippet_backward',
        function()
          return true
        end,
      },
      ['<C-e>'] = {
        function()
          local luasnip = require 'luasnip'
          if luasnip.choice_active() then
            vim.schedule(function()
              luasnip.change_choice(1)
            end)
            return true
          end
        end,
        'hide',
        'fallback',
      },
      ['<Tab>'] = false,
      ['<S-Tab>'] = false,
    },
    snippets = { preset = 'luasnip' },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },
    sources = {
      default = { 'lazydev', 'lsp', 'snippets', 'buffer', 'path' },
      providers = {
        lazydev = { name = 'LazyDev', module = 'lazydev.integrations.blink', score_offset = 100 },
        lsp = { fallbacks = {} },
      },
    },
    cmdline = { enabled = false },
  },
}
