local api = vim.api

local M = {}

M.buf = -1
M.win = -1

function M.toggle()
  if api.nvim_win_is_valid(M.win) then
    api.nvim_win_hide(M.win)
    return
  end

  vim.cmd('botright split')
  M.win = api.nvim_get_current_win()

  if M.buf == -1 or not api.nvim_buf_is_valid(M.buf) then
    M.buf = api.nvim_create_buf(false, true)
    api.nvim_win_set_buf(M.win, M.buf)
    vim.fn.termopen('claude')
  else
    api.nvim_win_set_buf(M.win, M.buf)
  end

  vim.cmd('startinsert')
end

return M
