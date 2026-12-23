vim.lsp.log.set_level(vim.log.levels.OFF)

vim.lsp.enable 'gdscript'

local severity = vim.diagnostic.severity
vim.diagnostic.config {
  signs = {
    text = {
      [severity.ERROR] = ' ',
      [severity.WARN] = ' ',
      [severity.HINT] = '󰠠 ',
      [severity.INFO] = ' ',
    },
  },
}

local function telescope(picker)
  return function()
    require('telescope.builtin')[picker]()
  end
end

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('XubiLspConfig', { clear = true }),
  callback = function(event)
    local function map(keys, func, desc, opts)
      opts = opts or {}
      vim.keymap.set(opts.mode or 'n', keys, func, { buf = event.buf, nowait = opts.nowait, desc = 'LSP: ' .. desc })
    end

    map('gd', telescope 'lsp_definitions', '[G]oto [D]efinition')
    -- nowait: otherwise `gr` stalls for 'timeoutlen' because of the default grn/gra/grr/... mappings.
    map('gr', telescope 'lsp_references', '[G]oto [R]eferences', { nowait = true })
    map('gI', telescope 'lsp_implementations', '[G]oto [I]mplementation')
    map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
    map('gh', vim.lsp.buf.hover, 'show [H]ints')
    map('<leader>D', telescope 'lsp_type_definitions', 'Type [D]efinition')
    map('<leader>ds', telescope 'lsp_document_symbols', '[D]ocument [S]ymbols')
    map('<leader>ws', telescope 'lsp_dynamic_workspace_symbols', '[W]orkspace [S]ymbols')
    map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
    map('<leader>rl', '<cmd>lsp restart<CR>', '[R]estart [L]anguage Server')
    map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { mode = { 'n', 'x' } })
    map('<leader>sd', vim.diagnostic.open_float, '[S]earch line [D]iagnostic', { mode = { 'n', 'x' } })

    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/inlayHint', event.buf) then
      map('<leader>th', function()
        local filter = { bufnr = event.buf }
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
      end, '[T]oggle Inlay [H]ints')
    end
  end,
})
