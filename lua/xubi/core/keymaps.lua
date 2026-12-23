local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear highlights' })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

map('x', '<leader>p', '"_dP', { desc = 'Put on Visual text without losing the current register' })
map('x', '<leader>y', '"+y', { desc = 'Yank to clipboard' })
map('n', '<leader>u', '<cmd>update<CR>', { desc = 'Update current file' })
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

map('n', '<leader>wv', '<C-w>v', { desc = 'Split window vertically' })
map('n', '<leader>wh', '<C-w>s', { desc = 'Split window horizontally' })
map('n', '<leader>we', '<C-w>=', { desc = 'Make splits equal size' })
map('n', '<leader>wx', '<cmd>close<CR>', { desc = 'Close current split' })
map('n', '<leader>wj', '<C-w>j<cmd>close<CR>', { desc = 'Close split below' })

map('n', '<C-Up>', '<cmd>resize +2<CR>', { desc = 'Increase window height' })
map('n', '<C-Down>', '<cmd>resize -2<CR>', { desc = 'Decrease window height' })
map('n', '<C-Left>', '<cmd>vertical resize +2<CR>', { desc = 'Increase window width' })
map('n', '<C-Right>', '<cmd>vertical resize -2<CR>', { desc = 'Decrease window width' })

map('n', { '<leader>to', '<leader>o' }, '<cmd>tabnew<CR>', { desc = 'Open new tab' })
map('n', { '<leader>tx', '<leader>x' }, '<cmd>tabclose<CR>', { desc = 'Close current tab' })
map('n', { '<leader>tn', '<leader>;' }, '<cmd>tabnext<CR>', { desc = 'Go to next tab' })
map('n', { '<leader>tp', '<leader>a' }, '<cmd>tabprevious<CR>', { desc = 'Go to previous tab' })
map('n', '<leader>tf', '<cmd>tabnew %<CR>', { desc = 'Open current buffer in new tab' })
map('n', '<leader>tw', function()
  vim.wo.wrap = not vim.wo.wrap
  vim.wo.linebreak = vim.wo.wrap
  vim.notify('Word wrap: ' .. (vim.wo.wrap and 'ON' or 'OFF'))
end, { desc = 'Toggle word wrap (break at word boundaries)' })

-- Scroll half a page but leave the cursor on the same buffer line, unlike the built-in <C-d>/<C-u>.
local function scroll_half_page(key)
  return function()
    -- A typed count is still pending and gets prepended to whatever is returned here.
    if vim.v.count > 0 then
      return key
    end
    return math.max(1, math.floor(vim.api.nvim_win_get_height(0) / 2)) .. key
  end
end

map({ 'n', 'x' }, '<C-d>', scroll_half_page '<C-e>', { expr = true, desc = 'Scroll down half a page, keeping the cursor on its line' })
map({ 'n', 'x' }, '<C-u>', scroll_half_page '<C-y>', { expr = true, desc = 'Scroll up half a page, keeping the cursor on its line' })
