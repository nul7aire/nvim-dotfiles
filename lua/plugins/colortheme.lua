return {
  {
    'EdenEast/nightfox.nvim',
    lazy = false,
    priority = 1000,
    opts = {
      options = {
        transparent = false,
        dim_inactive = false,
        styles = {
          comments = 'italic',
          keywords = 'bold',
        },
      },
      palettes = {
        carbonfox = {
          bg0 = '#11161d',
          bg1 = '#171e27',
          bg2 = '#202a35',
          bg3 = '#2a3642',
          bg4 = '#354450',
          fg0 = '#e0e7ec',
          fg1 = '#cbd5dc',
          fg2 = '#aab8c2',
          fg3 = '#8797a3',
          sel0 = '#2b3a47',
          sel1 = '#3a4d5c',
          red = { base = '#d98288', bright = '#e8a0a4', dim = '#b96d75' },
          orange = { base = '#d9a276', bright = '#e9b88e', dim = '#b8845f' },
          yellow = { base = '#d5c181', bright = '#e5d39a', dim = '#b7a56c' },
          green = { base = '#a2c391', bright = '#b8d5a5', dim = '#87a979' },
          cyan = { base = '#83c4b8', bright = '#a0d8cc', dim = '#6ba69d' },
          blue = { base = '#8da9d1', bright = '#a8bee0', dim = '#718bb3' },
          magenta = { base = '#b89ac8', bright = '#cfb1db', dim = '#997cad' },
          pink = { base = '#cd9cac', bright = '#deb1bf', dim = '#ad7e8e' },
          comment = '#8797a3',
        },
      },
    },
    config = function(_, opts) require('nightfox').setup(opts) end,
  },
  {
    'Shatur/neovim-ayu',
    lazy = false,
    priority = 1001,
    config = function()
      require('ayu').setup({})
      vim.cmd.colorscheme('ayu')
    end,
  },
}
