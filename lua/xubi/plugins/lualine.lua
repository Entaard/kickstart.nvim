local bg, fg = '#112638', '#c3ccdc'
local inactive = { bg = '#2c3043', fg = '#5c6370' }

local function mode(accent)
  return {
    a = { bg = accent, fg = bg, gui = 'bold' },
    b = { bg = bg, fg = fg },
    c = { bg = bg, fg = fg },
  }
end

return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = 'VeryLazy',
  opts = function()
    local lazy_status = require 'lazy.status'
    return {
      options = {
        theme = {
          normal = mode '#65D1FF',
          insert = mode '#3EFFDC',
          visual = mode '#FF61EF',
          command = mode '#FFDA7B',
          replace = mode '#FF4A4A',
          inactive = { a = inactive, b = inactive, c = inactive },
        },
      },
      sections = {
        lualine_x = {
          { lazy_status.updates, cond = lazy_status.has_updates, color = { fg = '#ff9e64' } },
          'encoding',
          'fileformat',
          'filetype',
        },
      },
    }
  end,
}
