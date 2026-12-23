local no_format_on_save = { cs = true, dockerfile = true, markdown = true }
local no_lsp_fallback = { c = true, cpp = true }

local function format()
  require('conform').format { async = true }
end

return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd = 'ConformInfo',
  keys = {
    { '=', format, mode = 'x', desc = 'Format selected block' },
    { '<leader>f', format, desc = 'Format whole file' },
  },
  opts = {
    default_format_opts = { lsp_format = 'fallback' },
    format_on_save = function(buf)
      local filetype = vim.bo[buf].filetype
      if vim.g.disable_autoformat or vim.b[buf].disable_autoformat or no_format_on_save[filetype] then
        return
      end
      return { timeout_ms = 500, lsp_format = no_lsp_fallback[filetype] and 'never' or 'fallback' }
    end,
    formatters = {
      csharpier = {
        command = 'csharpier',
        -- A stale CSharpier cache makes formatting silently do nothing.
        args = { 'format', '--no-cache', '--stdin-path', '$FILENAME' },
      },
    },
    formatters_by_ft = {
      lua = { 'stylua' },
      javascript = { 'prettier' },
      css = { 'prettier' },
      html = { 'prettier' },
      json = { 'prettier' },
      yaml = { 'prettier' },
      markdown = { 'prettier' },
      cs = { 'csharpier' },
      go = { 'gofmt' },
      gdscript = { 'gdformat' },
      ['*'] = { 'codespell' },
      ['_'] = { 'trim_whitespace' },
    },
  },
}
