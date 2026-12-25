return {
  'zaldih/themery.nvim',
  lazy = false,
  config = function()
    require('themery').setup {
      themes = {
        'nord',
        'tokyonight-night',
        'kanagawa',
        'matteblack',
        'catppuccin',
        'gruvbuddy',
      },
      livePreview = true,
    }
  end,
}
