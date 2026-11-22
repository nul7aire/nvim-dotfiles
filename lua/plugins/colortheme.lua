return {
  'rebelot/kanagawa.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    local transparent_background = false
    local current = vim.g.theme_variant or 'wave'
    local order = { 'lotus', 'dragon', 'wave' } -- cream -> black -> navy

    local apply = function(name)
      current = name
      vim.g.theme_variant = name

      require('kanagawa').setup {
        compile = false,
        undercurl = true,
        commentStyle = { italic = true },
        keywordStyle = { italic = true },
        transparent = transparent_background,
        dimInactive = false,
        terminalColors = true,
        overrides = function(colors)
          local theme = colors.theme
          return {
            -- per-window winbar (the "lib.rs" strip above each split)
            WinBar = { fg = theme.ui.fg, bg = theme.ui.bg },
            WinBarNC = { fg = theme.syn.comment, bg = theme.ui.bg },
            -- faint rust-analyzer inlay hints
            LspInlayHint = { fg = theme.syn.comment, bg = 'none', italic = true },
            -- subtle indent guides
            IblIndent = { fg = theme.ui.bg_p1, nocombine = true },
            -- plain file names in neo-tree
            NeoTreeFileName = { fg = theme.ui.fg },
          }
        end,
      }
      require('kanagawa').load(name) -- sets background light/dark for lotus automatically
    end

    apply(current)

    -- cycle lotus (cream) -> dragon (black) -> wave (navy)
    vim.keymap.set('n', '<leader>uv', function()
      for i, n in ipairs(order) do
        if n == current then
          apply(order[i % #order + 1])
          return
        end
      end
    end, { desc = 'Cycle theme variant', silent = true })

    -- your existing transparency toggle, kept
    vim.keymap.set('n', '<leader>bg', function()
      transparent_background = not transparent_background
      apply(current)
    end, { desc = 'Toggle transparent background', silent = true })
  end,
}