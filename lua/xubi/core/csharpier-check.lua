-- CSharpier only formats, so diff its output against the buffer and report changed lines as diagnostics.
-- Set `vim.b.csharpier_check_disable = true` to turn this off for one buffer.
local namespace = vim.api.nvim_create_namespace 'csharpier_check'
local group = vim.api.nvim_create_augroup('csharpier-check', { clear = true })

local function contents(buf)
  return table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), '\n') .. '\n'
end

local function to_diagnostics(current, formatted)
  local diagnostics = {}
  local function add(lnum, message)
    table.insert(diagnostics, { lnum = lnum, col = 0, severity = vim.diagnostic.severity.WARN, source = 'csharpier', message = message })
  end
  for _, hunk in ipairs(vim.text.diff(current, formatted, { result_type = 'indices' })) do
    local start, count = hunk[1], hunk[2]
    if count == 0 then
      add(math.max(start - 1, 0), 'CSharpier would add formatting here')
    end
    for line = start, start + count - 1 do
      add(line - 1, 'Not CSharpier-formatted')
    end
  end
  return diagnostics
end

local function check(buf)
  if vim.g.csharpier_check_disable or vim.b[buf].csharpier_check_disable then
    return
  end
  if vim.bo[buf].filetype ~= 'cs' or vim.fn.executable 'csharpier' == 0 then
    return
  end

  local path = vim.api.nvim_buf_get_name(buf)
  local current = contents(buf)

  -- A stale CSharpier cache can report an unformatted file as already formatted.
  local cmd = { 'csharpier', 'format', '--write-stdout', '--no-cache' }
  local cwd
  if path ~= '' then
    vim.list_extend(cmd, { '--stdin-path', path })
    cwd = vim.fs.dirname(path)
  end

  vim.system(cmd, { stdin = current, text = true, cwd = cwd }, function(result)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      if result.code ~= 0 or not result.stdout or result.stdout == '' then
        vim.diagnostic.reset(namespace, buf)
      elseif contents(buf) == current then
        vim.diagnostic.set(namespace, buf, to_diagnostics(current, result.stdout))
      end
    end)
  end)
end

vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = 'cs',
  desc = 'Check CSharpier formatting on open',
  callback = function(args)
    check(args.buf)
  end,
})

vim.api.nvim_create_autocmd('BufWritePost', {
  group = group,
  pattern = '*.cs',
  desc = 'Re-check CSharpier formatting after save',
  callback = function(args)
    check(args.buf)
  end,
})

vim.api.nvim_create_user_command('CsharpierCheck', function()
  check(vim.api.nvim_get_current_buf())
end, { desc = 'Check current buffer against CSharpier formatting' })

vim.api.nvim_create_user_command('CsharpierCheckToggle', function()
  vim.g.csharpier_check_disable = not vim.g.csharpier_check_disable
  if vim.g.csharpier_check_disable then
    vim.diagnostic.reset(namespace)
    vim.notify 'CSharpier check: OFF'
  else
    vim.notify 'CSharpier check: ON'
    check(vim.api.nvim_get_current_buf())
  end
end, { desc = 'Toggle CSharpier formatting highlights' })
