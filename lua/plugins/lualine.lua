return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons', 'SmiteshP/nvim-navic' },
  config = function()
    local icon = function(code) return vim.fn.nr2char(code) end
    local hex = function(n) return n and string.format('#%06x', n) or nil end
    local hl = function(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
    local fg_of = function(group, fallback) return hex(hl(group).fg) or fallback end
    local wide = function() return vim.fn.winwidth(0) > 100 end

    local cap_l, cap_r = icon(0xe0b6), icon(0xe0b4) -- rounded pill ends

    -- ── distro logo, detected once ─────────────────────────────────────
    local distro_icons = {
      fedora = 0xf30a, ubuntu = 0xf31b, debian = 0xf306, arch = 0xf303,
      endeavouros = 0xf322, manjaro = 0xf312, nixos = 0xf313,
      opensuse = 0xf314, ['opensuse-tumbleweed'] = 0xf314, ['opensuse-leap'] = 0xf314,
      linuxmint = 0xf30e, pop = 0xf32a, gentoo = 0xf30d, alpine = 0xf300,
      kali = 0xf327, rocky = 0xf32b, elementary = 0xf309,
    }

    local function detect_distro_icon()
      if (vim.uv or vim.loop).os_uname().sysname == 'Darwin' then return icon(0xf179) end
      local f = io.open('/etc/os-release', 'r')
      if f then
        local text = '\n' .. f:read '*a'
        f:close()
        local function field(key)
          local v = text:match('\n' .. key .. '=([^\n]*)')
          return v and (v:gsub('["\']', '')):lower()
        end
        local id = field 'ID'
        if id and distro_icons[id] then return icon(distro_icons[id]) end
        for like in (field 'ID_LIKE' or ''):gmatch '%S+' do
          if distro_icons[like] then return icon(distro_icons[like]) end
        end
      end
      return icon(0xf17c) -- Tux
    end
    local distro = detect_distro_icon()

    -- ── theme: dark bar, lighter pills, mode-coloured end caps ──────────
    local function build_theme()
      local dark = hex(hl('Normal').bg) or '#1f1f28'
      local bar = hex(hl('StatusLine').bg) or hex(hl('Normal').bg) or 'NONE'
      local pill_bg = hex(hl('CursorLine').bg) or hex(hl('Visual').bg) or bar
      local text = fg_of('Normal', '#dcd7ba')

      local mid = { fg = text, bg = bar }
      local pill = { fg = text, bg = pill_bg }
      local function for_mode(group)
        local c = fg_of(group, '#7e9cd8')
        return { a = { fg = dark, bg = c, gui = 'bold' }, b = pill, c = mid }
      end

      return {
        normal = for_mode 'Function',
        insert = for_mode 'String',
        visual = for_mode 'Statement',
        replace = for_mode 'DiagnosticError',
        command = for_mode 'Constant',
        inactive = { a = mid, b = mid, c = mid },
      }
    end

    require('nvim-navic').setup {
      separator = ' → ',
      highlight = true,
      depth_limit = 3,
      icons = {
        Namespace = '{} ', Module = '{} ', Class = '{} ', Struct = '{} ',
        Object = '{} ', Interface = '{} ', Method = 'ƒ ', Function = 'ƒ ',
      },
    }

    -- ── a: mode pill (distro logo + letter) ────────────────────────────
    local short = {
      NORMAL = 'N', INSERT = 'I', VISUAL = 'V', ['V-LINE'] = 'VL', ['V-BLOCK'] = 'VB',
      REPLACE = 'R', ['V-REPLACE'] = 'R', COMMAND = 'C', TERMINAL = 'T', SELECT = 'S',
    }
    local mode = {
      'mode',
      fmt = function(s) return distro .. ' ' .. (short[s] or s:sub(1, 1)) end,
      separator = { left = cap_l },
      padding = { left = 1, right = 2 },
    }

    -- ── b: path + file pill ────────────────────────────────────────────
    local cwd = {
      function()
        local dir = vim.fn.fnamemodify(vim.fn.expand '%:p:h', ':~')
        if not wide() then dir = vim.fn.pathshorten(dir) end
        return icon(0xf07b) .. ' ' .. dir .. '/'
      end,
      cond = function() return vim.bo.buftype == '' and vim.fn.expand '%' ~= '' end,
      color = function() return { fg = fg_of('Directory', '#7e9cd8') } end,
    }
    local file_icon = { 'filetype', icon_only = true, padding = { left = 1, right = 0 } }
    local filename = {
      'filename',
      file_status = true,
      path = 0,
      symbols = { modified = icon(0xf111), readonly = icon(0xf023) },
    }
    local breadcrumb = {
      function()
        if vim.bo.buftype ~= '' or vim.fn.expand '%' == '' then return '' end
        local dir = vim.fn.fnamemodify(vim.fn.expand '%:p:h', ':.')
        if dir == '.' then return '' end
        return dir:gsub(package.config:sub(1, 1), ' › ') .. ' › '
      end,
      color = function() return { fg = fg_of('Comment', '#8797a3') } end,
      cond = function() return vim.bo.buftype == '' and vim.fn.expand '%' ~= '' end,
    }

    -- ── c: git ──────────────────────────────────────────────────────────
    local branch = { 'branch', icon = icon(0xe725) }
    local diff = {
      'diff',
      source = function()
        local g = vim.b.gitsigns_status_dict
        if g then return { added = g.added, modified = g.changed, removed = g.removed } end
      end,
      symbols = { added = '+', modified = '~', removed = '-' },
      colored = true,
      cond = wide,
    }

    -- ── x: macro, search, breadcrumbs, diagnostics ─────────────────────
    local recording = {
      function()
        local r = vim.fn.reg_recording()
        return r ~= '' and (icon(0xf111) .. ' rec @' .. r) or ''
      end,
      color = function() return { fg = fg_of('DiagnosticError', '#e82424'), gui = 'bold' } end,
    }
    local navic = {
      function() return require('nvim-navic').get_location() end,
      cond = function()
        return wide() and package.loaded['nvim-navic'] and require('nvim-navic').is_available()
      end,
    }
    local diagnostics = {
      'diagnostics',
      sources = { 'nvim_diagnostic' },
      symbols = {
        error = icon(0xf057) .. ' ', warn = icon(0xf071) .. ' ',
        info = icon(0xf05a) .. ' ', hint = icon(0xf0eb) .. ' ',
      },
      colored = true,
      update_in_insert = false,
      always_visible = false,
    }

    -- ── y: LSP pill, z: position pill ──────────────────────────────────
    local lsp = {
      function()
        if #vim.lsp.get_clients { bufnr = 0 } == 0 then return '' end
        return icon(0xf013) .. ' [LSP] ' .. vim.bo.filetype:upper()
      end,
    }
    local position = {
      function()
        local l, c, total = vim.fn.line '.', vim.fn.col '.', vim.fn.line '$'
        return string.format('%d/%d: %d %d%%%%', l, total, c, math.floor(l / total * 100))
      end,
      separator = { right = cap_r },
      padding = { left = 2, right = 1 },
    }

    local setup = function()
      require('lualine').setup {
        options = {
          theme = build_theme(),
          icons_enabled = true,
          section_separators = { left = cap_r, right = cap_l },
          component_separators = '',
          globalstatus = true,
          disabled_filetypes = {
            statusline = { 'alpha' },
            winbar = { 'alpha', 'neo-tree', 'toggleterm', 'Trouble' },
          },
        },
        sections = {
          lualine_a = { mode },
          lualine_b = { cwd, file_icon, filename },
          lualine_c = { branch, diff },
          lualine_x = { recording, 'searchcount', navic, diagnostics },
          lualine_y = { lsp },
          lualine_z = { position },
        },
        winbar = { lualine_c = { breadcrumb, file_icon, filename } },
        inactive_winbar = { lualine_c = { breadcrumb, file_icon, filename } },
        extensions = { 'fugitive' },
      }
    end

    setup()
    vim.api.nvim_create_autocmd('ColorScheme', { callback = setup })
    vim.api.nvim_create_autocmd({ 'RecordingEnter', 'RecordingLeave' }, {
      callback = function() require('lualine').refresh() end,
    })
  end,
}