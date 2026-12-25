local group = vim.api.nvim_create_augroup('ColorOverrides', { clear = true })

vim.api.nvim_create_autocmd('ColorScheme', {
  group = group,
  pattern = '*',
  callback = function()
    vim.api.nvim_set_hl(0, '@lsp.type.string', {})
  end,
})

vim.api.nvim_create_autocmd('ColorScheme', {
  group = group,
  pattern = 'nord',
  callback = function()
    vim.api.nvim_set_hl(0, '@string.escape', { link = 'Comment' })
    vim.api.nvim_set_hl(0, '@character.printf', { link = 'Special' })
  end,
})

return {
  {
    'shaunsingh/nord.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.nord_italic = false
      vim.g.nord_bold = false
    end,
  },
  {
    'folke/tokyonight.nvim',
    priority = 1001,
    config = function()
      require('tokyonight').setup {
        styles = {
          keywords = {
            -- italic = false,
            -- bold = true,
          },
          functions = {
            bold = true,
          },
          variables = {},
          floats = 'normal',
          sidebars = 'dark',
        },
      }
    end,
  },
  {
    'rebelot/kanagawa.nvim',
    lazy = false,
    priority = 1002,
  },
  {
    'tahayvr/matteblack.nvim',
    lazy = false,
    priority = 1003,
  },
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1004,
    config = function()
      require('catppuccin').setup {
        flavour = 'mocha',
      }
    end,
  },
  {
    'tjdevries/colorbuddy.nvim',
    priority = 1005,
    config = function()
      require 'colorbuddy'
      -- styles = {
      --   keywords = {
      --     -- italic = false,
      --     -- bold = true,
      --   },
      --   functions = {
      --     bold = true,
      --   },
      --   variables = {},
      --   floats = 'normal',
      --   sidebars = 'dark',
      -- },
    end,
  },
}
