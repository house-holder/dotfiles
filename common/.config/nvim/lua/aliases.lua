-- define common func aliases to clean up other files
return {
  userCmd = vim.api.nvim_create_user_command,
  autoCmd = vim.api.nvim_create_autocmd,
  auGroup = vim.api.nvim_create_augroup,
  findFile = vim.fn.findfile,
  keymap = vim.keymap.set,
}
