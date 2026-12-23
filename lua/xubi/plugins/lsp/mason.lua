local tools = { 'codespell', 'csharpier', 'gdtoolkit', 'prettier', 'roslyn', 'stylua' }

return {
  {
    'mason-org/mason.nvim',
    opts = {
      registries = {
        'github:mason-org/mason-registry',
        'github:Crashdummyy/mason-registry',
      },
    },
    config = function(_, opts)
      require('mason').setup(opts)
      local registry = require 'mason-registry'
      registry.refresh(function()
        for _, name in ipairs(tools) do
          if not registry.has_package(name) then
            vim.notify('Mason has no package named ' .. name, vim.log.levels.WARN)
          elseif not registry.is_installed(name) then
            registry.get_package(name):install()
          end
        end
      end)
    end,
  },
  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = { 'mason-org/mason.nvim', 'neovim/nvim-lspconfig' },
    opts = {
      ensure_installed = {
        'cssls',
        'docker_compose_language_service',
        'dockerls',
        'gopls',
        'html',
        'lua_ls',
      },
      -- conform.nvim already runs stylua.
      automatic_enable = { exclude = { 'stylua' } },
    },
  },
}
