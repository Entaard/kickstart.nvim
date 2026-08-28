-- Marks the line sitting on the middle screen row of the current window, so you
-- can see how far the cursor is from it before scrolling half a page with
-- <C-d>/<C-u> and pick a position that survives 'scrolloff'.

local namespace = vim.api.nvim_create_namespace 'xubi.middle-line'

local function define_highlight()
  vim.api.nvim_set_hl(0, 'MiddleLineNr', { link = 'Special', default = true })
end

local function line_on_middle_screen_row(win)
  local rows_above_middle = math.floor(vim.api.nvim_win_get_height(win) / 2)
  local last_visible = vim.fn.line 'w$'
  local lnum = vim.fn.line 'w0'
  local rows = 0
  while lnum < last_visible do
    local fold_end = vim.fn.foldclosedend(lnum)
    local height = 1
    if fold_end == -1 then
      height = vim.api.nvim_win_text_height(win, { start_row = lnum - 1, end_row = lnum - 1 }).all
    end
    if rows + height > rows_above_middle then
      break
    end
    rows = rows + height
    lnum = (fold_end == -1 and lnum or fold_end) + 1
  end
  return math.min(lnum, last_visible)
end

local function mark_middle_line()
  local win = vim.api.nvim_get_current_win()
  local buf = vim.api.nvim_win_get_buf(win)
  vim.api.nvim_buf_clear_namespace(buf, namespace, 0, -1)
  if not vim.wo[win].number and not vim.wo[win].relativenumber then
    return
  end
  local lnum = line_on_middle_screen_row(win)
  -- The cursor line keeps CursorLineNr to itself; two marks on one number would
  -- only hide the one you navigate by.
  if lnum == vim.fn.line '.' then
    return
  end
  vim.api.nvim_buf_set_extmark(buf, namespace, lnum - 1, 0, { number_hl_group = 'MiddleLineNr' })
end

define_highlight()

vim.api.nvim_create_autocmd('ColorScheme', {
  desc = 'Redefine the middle-line highlight, which `:colorscheme` clears',
  group = vim.api.nvim_create_augroup('xubi-middle-line-highlight', { clear = true }),
  callback = define_highlight,
})

vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI', 'WinScrolled', 'WinResized', 'WinEnter', 'BufWinEnter' }, {
  desc = 'Mark the line on the middle screen row',
  group = vim.api.nvim_create_augroup('xubi-middle-line', { clear = true }),
  callback = mark_middle_line,
})
