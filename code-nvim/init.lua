vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.breakindent = true
vim.o.wrap = false
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true

vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight yanked text',
  group = vim.api.nvim_create_augroup('xubi-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

local function map(mode, lhs, rhs)
  vim.keymap.set(mode, lhs, rhs, { silent = true })
end

map('n', '<Space>', '')
map('n', '<Esc>', '<Esc>:noh<CR>')
map({ 'n', 'x' }, '<leader>y', '"+y')
map({ 'n', 'x' }, '<leader>p', '"+p')
map('x', 'p', '"_dP')
map('x', '<', '<gv')
map('x', '>', '>gv')
map('x', 'J', ":move '>+1<CR>gv-gv")
map('x', 'K', ":move '<-2<CR>gv-gv")

local function map_action(mode, lhs, ...)
  local actions = { ... }
  map(mode, lhs, function()
    for _, action in ipairs(actions) do
      require('vscode').action(action)
    end
  end)
end

local nx = { 'n', 'x' }
map_action(nx, '<leader>sf', 'workbench.action.quickOpen')
map_action(nx, '<leader>sg', 'workbench.action.findInFiles')
map_action(nx, '<leader>ss', 'workbench.action.quickTextSearch')
map_action(nx, '<leader>/', 'actions.find')
map_action(nx, '<leader>ds', 'workbench.action.gotoSymbol')
map_action(nx, '<leader>ws', 'workbench.action.showAllSymbols')

map_action(nx, '<leader>ef', 'workbench.view.explorer')
map_action(nx, '<leader>b', 'workbench.action.toggleSidebarVisibility')
map_action(nx, '<leader>z', 'workbench.action.closeSidebar', 'workbench.action.closePanel')
map_action(nx, '<leader>o', 'workbench.action.files.newUntitledFile')
map_action(nx, '<leader>x', 'workbench.action.closeActiveEditor')
map_action(nx, '<leader>u', 'workbench.action.files.save')
map_action('n', '<leader>a', 'workbench.action.previousEditor')
map_action('n', '<leader>;', 'workbench.action.nextEditor')
map_action(nx, '<C-o>', 'workbench.action.navigateBack')
map_action(nx, '<C-i>', 'workbench.action.navigateForward')

map_action(nx, 'gd', 'editor.action.revealDefinition')
map_action(nx, 'gD', 'editor.action.peekDefinition')
map_action(nx, 'gI', 'editor.action.goToImplementation')
map_action(nx, 'gi', 'editor.action.peekImplementation')
map_action(nx, 'gr', 'editor.action.goToReferences')
map_action(nx, 'gR', 'references-view.findReferences')
map_action(nx, '<leader>gr', 'references-view.tree.focus')
map_action(nx, '<leader>rn', 'editor.action.rename')
map_action(nx, '<leader>ca', 'editor.action.quickFix')
map_action(nx, '<leader>sd', 'editor.action.marker.next')
map_action(nx, '<leader>sD', 'editor.action.marker.prev')

map_action(nx, 'zc', 'editor.fold')
map_action(nx, 'zo', 'editor.unfold')
