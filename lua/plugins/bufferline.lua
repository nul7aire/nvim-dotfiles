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
        fill = { fg = '#8797a3', bg = '#171e27' },
        background = { fg = '#8797a3', bg = '#171e27' },
        buffer = { fg = '#aab8c2', bg = '#202a35' },
        buffer_visible = { fg = '#cbd5dc', bg = '#202a35' },
        buffer_selected = { fg = '#e0e7ec', bg = '#354450', bold = true, italic = false },
        close_button = { fg = '#8797a3', bg = '#171e27' },
        close_button_visible = { fg = '#aab8c2', bg = '#202a35' },
        close_button_selected = { fg = '#cbd5dc', bg = '#354450' },
        modified = { fg = '#d5c181', bg = '#171e27' },
        modified_visible = { fg = '#d5c181', bg = '#202a35' },
        modified_selected = { fg = '#e5d39a', bg = '#354450', bold = true },
        duplicate = { fg = '#8797a3', bg = '#171e27', italic = true },
        duplicate_visible = { fg = '#aab8c2', bg = '#202a35', italic = true },
        duplicate_selected = { fg = '#b89ac8', bg = '#354450', bold = true },
        separator = { fg = '#171e27', bg = '#171e27' },
        separator_visible = { fg = '#171e27', bg = '#202a35' },
        separator_selected = { fg = '#202a35', bg = '#354450' },
        indicator_selected = { fg = '#83c4b8', bg = '#354450', underline = true, sp = '#83c4b8' },
        indicator_visible = { fg = '#202a35', bg = '#202a35' },
      },
    }

    vim.api.nvim_create_autocmd('User', {
      pattern = 'GitSignsUpdate',
      callback = function() vim.cmd.redrawtabline() end,
    })
  end,
}