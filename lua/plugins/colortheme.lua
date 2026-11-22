return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    local transparent_background = false

    local setup_theme = function()
      require('tokyonight').setup {
        style = 'night',
        transparent = transparent_background,
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          functions = {},
          variables = {},
          floats = 'dark',
        },
      }
      vim.cmd.colorscheme 'tokyonight-night'
    end

    setup_theme()

    vim.keymap.set('n', '<leader>bg', function()
      transparent_background = not transparent_background
      setup_theme()
    end, { desc = 'Toggle transparent background', silent = true })
  end,
}
