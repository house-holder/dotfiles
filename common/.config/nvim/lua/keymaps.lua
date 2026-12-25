--------------------------------------------------------------------------------
-- Custom keymapping file
--------------------------------------------------------------------------------
a = require 'aliases'
local vdsll = vim.diagnostic.setloclist

a.keymap('n', 'zp', 'za', { desc = 'Toggle fold' })

a.keymap('n', '<Esc>', '<cmd>nohlsearch<CR>')
a.keymap('n', '<leader>q', vdsll, { desc = 'Open diag [Q]uickfix list' })
a.keymap('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

a.keymap('n', '<left>', '<cmd>echo "h"<CR>')
a.keymap('n', '<right>', '<cmd>echo "l"<CR>')
a.keymap('n', '<up>', '<cmd>echo "k"<CR>')
a.keymap('n', '<down>', '<cmd>echo "j"<CR>')

a.keymap('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
a.keymap('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
a.keymap('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
a.keymap('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

a.keymap('n', '<C-S-h>', '<C-w>H', { desc = 'Move window to the left' })
a.keymap('n', '<C-S-l>', '<C-w>L', { desc = 'Move window to the right' })
a.keymap('n', '<C-S-j>', '<C-w>J', { desc = 'Move window to the lower' })
a.keymap('n', '<C-S-k>', '<C-w>K', { desc = 'Move window to the upper' })

a.keymap('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })

a.keymap('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diag' })

-- [count]<leader>fl{char}: fill line to column (default 80) with {char}
-- <CR> or <Space> uses '-', <Esc> cancels
a.keymap('n', '<leader>fl', function()
  local width = vim.v.count > 0 and vim.v.count or 80
  local char = vim.fn.getcharstr()
  if char == '\27' then
    return
  end
  if char == '\r' or char == ' ' then
    char = '-'
  end

  local line = vim.api.nvim_get_current_line():gsub('%s+$', '')
  if line ~= '' then
    line = line .. ' '
  end

  local fill = width - vim.fn.strdisplaywidth(line)
  if fill > 0 then
    vim.api.nvim_set_current_line(line .. char:rep(fill))
  end
end, { desc = 'Fill line with char to column' })

a.autoCmd({
  'TextYankPost',
  'TextPutPost',
}, {
  desc = 'Highlight yank and put',
  group = a.auGroup('kickstart-highlight-yank-and-put', {
    clear = true,
  }),
  callback = function()
    vim.hl.hl_op { timeout = 220 }
  end,
})
