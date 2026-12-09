return {
  'akinsho/bufferline.nvim',
  dependencies = { 'moll/vim-bbye', 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('bufferline').setup {
      options = {
        mode = 'buffers',
        themable = true,
        numbers = 'none',
        close_command = 'Bdelete! %d',
        buffer_close_icon = '󰅙',
        modified_icon = 'M',
        max_name_length = 18,
        tab_size = 20,
        truncate_names = true,
        diagnostics = false,
        name_formatter = function(buffer)
          local status = vim.b[buffer.bufnr].gitsigns_status_dict
          if not status then return buffer.name end

          local changes = {}
          for _, change in ipairs({
            { key = 'added', icon = '+' },
            { key = 'changed', icon = '~' },
            { key = 'removed', icon = '-' },
          }) do
            local count = status[change.key]
            if count and count > 0 then
              table.insert(changes, change.icon .. count)
            end
          end
          return buffer.name .. (#changes > 0 and ' ' .. table.concat(changes) or '')
        end,
        color_icons = true,
        show_buffer_icons = true,
        show_buffer_close_icons = true,
        show_close_icon = false,
        show_tab_indicators = false,
        show_duplicate_prefix = true,
        separator_style = 'slant',
        indicator = { style = 'underline', underline_hover = true },
        always_show_bufferline = true,
        persist_buffer_sort = true,
        sort_by = 'insert_at_end',
        custom_filter = function(bufnr)
          return vim.fn.isdirectory(vim.api.nvim_buf_get_name(bufnr)) == 0
        end,
        offsets = {
          {
            filetype = 'neo-tree',
            text = 'EXPLORER',
            highlight = 'Directory',
            text_align = 'left',
            separator = true,
          },
        },
      },
      highlights = {
        fill = { fg = '#5c6773', bg = '#0a0e14' },
        background = { fg = '#5c6773', bg = '#0a0e14' },
        buffer = { fg = '#707a8c', bg = '#0d1017' },
        buffer_visible = { fg = '#9da5b4', bg = '#131721' },
        buffer_selected = { fg = '#b3b1ad', bg = '#1f2430', bold = true, italic = false },
        close_button = { fg = '#5c6773', bg = '#0a0e14' },
        close_button_visible = { fg = '#9da5b4', bg = '#131721' },
        close_button_selected = { fg = '#b3b1ad', bg = '#1f2430' },
        modified = { fg = '#e6b450', bg = '#0a0e14' },
        modified_visible = { fg = '#e6b450', bg = '#131721' },
        modified_selected = { fg = '#ffd580', bg = '#1f2430', bold = true },
        duplicate = { fg = '#5c6773', bg = '#0a0e14', italic = true },
        duplicate_visible = { fg = '#9da5b4', bg = '#131721', italic = true },
        duplicate_selected = { fg = '#d2a6ff', bg = '#1f2430', bold = true },
        separator = { fg = '#0a0e14', bg = '#0a0e14' },
        separator_visible = { fg = '#0a0e14', bg = '#131721' },
        separator_selected = { fg = '#0d1017', bg = '#1f2430' },
        indicator_selected = { fg = '#59c2ff', bg = '#1f2430', underline = true, sp = '#59c2ff' },
        indicator_visible = { fg = '#131721', bg = '#131721' },
      },
    }

    vim.api.nvim_create_autocmd('User', {
      pattern = 'GitSignsUpdate',
      callback = function() vim.cmd.redrawtabline() end,
    })
  end,
}