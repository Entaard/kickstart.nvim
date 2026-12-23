vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = 'yes'
vim.o.scrolloff = 10
vim.o.wrap = false
vim.o.breakindent = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.mouse = 'a'
vim.o.showmode = false
vim.o.splitright = true
vim.o.splitbelow = true

vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = 'split'

vim.o.undofile = true
vim.o.updatetime = 250
vim.o.timeoutlen = 300

-- Deferred because probing for a clipboard provider slows down startup.
vim.schedule(function()
  local headless = vim.fn.has 'mac' == 0 and not (vim.env.WAYLAND_DISPLAY or vim.env.DISPLAY)
  if headless then
    local osc52 = require 'vim.ui.clipboard.osc52'
    -- Many terminals never answer OSC 52 paste requests, which would hang `p`.
    local function paste()
      return { vim.split(vim.fn.getreg '', '\n'), vim.fn.getregtype '' }
    end
    vim.g.clipboard = {
      name = 'osc52-copy-only',
      copy = { ['+'] = osc52.copy '+', ['*'] = osc52.copy '*' },
      paste = { ['+'] = paste, ['*'] = paste },
    }
  end
  vim.o.clipboard = 'unnamedplus'
end)
