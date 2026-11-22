return {
  'akinsho/bufferline.nvim',
  dependencies = { 'moll/vim-bbye', 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('bufferline').setup {
      options = {
        mode = 'buffers',
        themable = true,
        numbers = function(o) return o.id .. '.' end,
        close_command = 'Bdelete! %d',
        buffer_close_icon = '󰅙',
        modified_icon = '●',
        max_name_length = 24,
        tab_size = 18,
        diagnostics = false,
        color_icons = true,
        show_buffer_icons = true,
        show_buffer_close_icons = true,
        show_close_icon = false,
        show_tab_indicators = false,
        separator_style = 'slant',
        indicator = { style = 'none' },
        always_show_bufferline = true,
        persist_buffer_sort = true,
        sort_by = 'insert_at_end',
        offsets = {
          {
            filetype = 'neo-tree',
            text = 'NeoTree',
            highlight = 'Directory',
            text_align = 'center',
            separator = true,
          },
        },
      },
      highlights = {
        buffer_selected = { bold = true, italic = false },
        numbers_selected = { bold = true, italic = false },
        buffer_visible = { italic = true },
        numbers_visible = { italic = true },
        numbers = { italic = true },
        background = { italic = true },
      },
    }
  end,
}