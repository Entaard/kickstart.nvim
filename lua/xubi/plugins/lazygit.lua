-- toggleterm hides the terminal instead of killing it, so lazygit reopens at the same hunk.
local lazygit

-- Called by scripts/lazygit-edit.sh when `e` is pressed inside lazygit.
function _G.LazygitEdit(file, line)
  vim.schedule(function()
    if lazygit then
      pcall(lazygit.close, lazygit)
    end
    vim.cmd.edit(vim.fn.fnameescape(file))
    pcall(vim.api.nvim_win_set_cursor, 0, { tonumber(line) or 1, 0 })
    vim.cmd 'normal! zz'
  end)
  return ''
end

local function toggle_lazygit()
  if not lazygit then
    local config = vim.fs.joinpath(vim.fn.stdpath 'config', 'lazygit', 'config.yml')
    lazygit = require('toggleterm.terminal').Terminal:new {
      cmd = 'lazygit --use-config-file ' .. vim.fn.shellescape(config),
      hidden = true,
      direction = 'float',
      float_opts = { border = 'rounded' },
      on_open = function(term)
        vim.cmd 'startinsert!'
        vim.keymap.set('t', '<C-q>', function()
          term:toggle()
        end, { buf = term.bufnr, desc = 'Hide lazygit (keep running)' })
      end,
    }
  end
  lazygit:toggle()
end

return {
  'akinsho/toggleterm.nvim',
  version = '*',
  keys = {
    { '<leader>lg', toggle_lazygit, desc = 'Toggle lazygit' },
  },
  opts = {},
}
