-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear highlights' })

-- Put on Visual text without losing the current register
vim.keymap.set('x', '<leader>p', '"_dP', { desc = 'Put on Visual text without losing the current register' })

vim.keymap.set('x', '<leader>y', '"+y', { desc = 'Yank on Visual text and also pass the value to clipboard' })

vim.keymap.set('n', '<leader>u', ':update<CR>', { desc = 'Update current file' })

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
-- window management
vim.keymap.set('n', '<leader>wv', '<C-w>v', { desc = 'Split window vertically' }) -- split window vertically
vim.keymap.set('n', '<leader>wh', '<C-w>s', { desc = 'Split window horizontally' }) -- split window horizontally
vim.keymap.set('n', '<leader>we', '<C-w>=', { desc = 'Make splits equal size' }) -- make split windows equal width & height
vim.keymap.set('n', '<leader>wx', '<cmd>close<CR>', { desc = 'Close current split' }) -- close current split window
vim.keymap.set('n', '<leader>wj', '<C-w>j:close<CR>', { desc = 'Close split below' })

-- vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
-- vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
-- vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
-- vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Scroll half a page while keeping the cursor on the same *buffer* line, so the
-- line you were reading stays under the cursor and your eyes only have to
-- follow it. <C-d>/<C-u> drag the cursor along with the text, which lands it on
-- a different line at the same screen row. <C-e>/<C-y> instead scroll the
-- window and leave the cursor where it is; it only gives way once 'scrolloff'
-- would push it past the window edge, which is the "as best it can" part.
local function scroll_half_page(key)
  return function()
    -- An explicit count is still pending in the typeahead and gets prepended to
    -- whatever we return, so only supply a count when the user gave none.
    if vim.v.count > 0 then
      return key
    end
    return math.max(1, math.floor(vim.api.nvim_win_get_height(0) / 2)) .. key
  end
end

vim.keymap.set({ 'n', 'x' }, '<C-d>', scroll_half_page '<C-e>', { expr = true, desc = 'Scroll down half a page, keeping the cursor on its line' })
vim.keymap.set({ 'n', 'x' }, '<C-u>', scroll_half_page '<C-y>', { expr = true, desc = 'Scroll up half a page, keeping the cursor on its line' })

vim.keymap.set('n', '<C-Up>', '<cmd>resize +2<CR>', { desc = 'Increase bottom pane height' })
vim.keymap.set('n', '<C-Down>', '<cmd>resize -2<CR>', { desc = 'Increase top pane height' })
vim.keymap.set('n', '<C-Left>', '<cmd>vertical resize +2<CR>', { desc = 'Increase left pane width' })
vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize -2<CR>', { desc = 'Increase right pane width' })

vim.keymap.set('n', '<leader>to', '<cmd>tabnew<CR>', { desc = 'Open new tab' }) -- open new tab
vim.keymap.set('n', '<leader>o', '<cmd>tabnew<CR>', { desc = 'Open new tab' }) -- open new tab
vim.keymap.set('n', '<leader>tx', '<cmd>tabclose<CR>', { desc = 'Close current tab' }) -- close current tab
vim.keymap.set('n', '<leader>x', '<cmd>tabclose<CR>', { desc = 'Close current tab' }) -- close current tab
vim.keymap.set('n', '<leader>tn', '<cmd>tabn<CR>', { desc = 'Go to next tab' }) --  go to next tab
vim.keymap.set('n', '<leader>tp', '<cmd>tabp<CR>', { desc = 'Go to previous tab' }) --  go to previous tab
vim.keymap.set('n', '<leader>;', '<cmd>tabn<CR>', { desc = 'Go to next tab' }) --  go to next tab
vim.keymap.set('n', '<leader>a', '<cmd>tabp<CR>', { desc = 'Go to previous tab' }) --  go to previous tab
vim.keymap.set('n', '<leader>tf', '<cmd>tabnew %<CR>', { desc = 'Open current buffer in new tab' }) --  move current buffer to new tab
vim.keymap.set('n', '<leader>tw', function()
  vim.wo.wrap = not vim.wo.wrap
  vim.wo.linebreak = vim.wo.wrap
  print('Word wrap: ' .. (vim.wo.wrap and 'ON' or 'OFF'))
end, { desc = 'Toggle word wrap (break at word boundaries)' })
