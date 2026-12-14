return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = false,
    priority = 1000,
    opts = {
      flavour = 'mocha',
      transparent_background = false,
      term_colors = true,
      styles = {
        comments = { 'italic' },
        keywords = { 'bold' },
      },
      custom_highlights = function(colors)
        return {
          CursorLine = { bg = colors.surface0 },
          CursorLineNr = { fg = colors.sapphire, bold = true },
          MatchParen = { fg = colors.sapphire, bold = true },
          Search = { bg = colors.sapphire, fg = colors.base, bold = true },
          IncSearch = { bg = colors.sky, fg = colors.base, bold = true },
          TelescopeSelection = { bg = colors.surface1, fg = colors.sapphire, bold = true },
        }
      end,
      integrations = {
        cmp = true,
        gitsigns = true,
        indent_blankline = { enabled = true },
        native_lsp = { enabled = true },
        neotree = true,
        telescope = { enabled = true },
        treesitter = true,
      },
    },
    config = function(_, opts)
      require('catppuccin').setup(opts)

      local themes = {
        { name = 'Catppuccin Mocha Sapphire', colorscheme = 'catppuccin-mocha' },
        { name = 'VS Code Dark', colorscheme = 'vscode' },
        { name = 'Tokyo Night Storm', colorscheme = 'tokyonight-storm' },
      }
      local state_file = vim.fn.stdpath('state') .. '/selected-colorscheme'
      local current = 1

      local function read_theme()
        local file = io.open(state_file, 'r')
        if not file then
          return nil
        end
        local value = file:read('*l')
        file:close()
        return value
      end

      local function write_theme(colorscheme)
        vim.fn.mkdir(vim.fn.stdpath('state'), 'p')
        local file = io.open(state_file, 'w')
        if file then
          file:write(colorscheme)
          file:close()
        end
      end

      local function apply_theme(index, announce)
        current = index
        local theme = themes[current]
        vim.cmd.colorscheme(theme.colorscheme)
        write_theme(theme.colorscheme)
        if announce then
          vim.notify('Theme: ' .. theme.name, vim.log.levels.INFO)
        end
      end

      local saved = read_theme()
      local found_saved_theme = false
      if saved then
        for index, theme in ipairs(themes) do
          if theme.colorscheme == saved then
            apply_theme(index, false)
            found_saved_theme = true
            break
          end
        end
      end
      if not found_saved_theme then
        apply_theme(1, false)
      end

      vim.keymap.set('n', '<leader>bg', function()
        apply_theme(current % #themes + 1, true)
      end, { desc = 'Cycle background colorscheme' })

      vim.api.nvim_create_user_command('ThemeCycle', function()
        apply_theme(current % #themes + 1, true)
      end, { desc = 'Cycle to the next colorscheme' })
    end,
  },
  {
    'Mofiqul/vscode.nvim',
    lazy = false,
    priority = 999,
    opts = {
      style = 'dark',
      transparent = false,
      italic_comments = true,
    },
    config = function(_, opts)
      require('vscode').setup(opts)
    end,
  },
  {
    'folke/tokyonight.nvim',
    lazy = false,
    priority = 998,
  },
}
