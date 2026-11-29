return {
	"goolord/alpha-nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	config = function()
		local alpha = require("alpha")
		require("alpha.term")
		local dashboard = require("alpha.themes.dashboard")

		dashboard.section.header.val = {
			[[   ███╗   ██╗██╗   ██╗██╗███╗   ███╗]],
			[[   ████╗  ██║██║   ██║██║████╗ ████║]],
			[[   ██╔██╗ ██║██║   ██║██║██╔████╔██║]],
			[[   ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
			[[   ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║]],
			[[   ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝]],
		}
		dashboard.section.header.opts.hl = "Function"

		local name = {
			type = "text",
			val = { "M R I N M O Y" },
			opts = { position = "center", hl = "String" },
		}
		local tagline = {
			type = "text",
			val = { "  CODE  ·  CREATE  ·  REPEAT  " },
			opts = { position = "center", hl = "Comment" },
		}

		dashboard.section.terminal.command = vim.fn.executable("cmatrix") == 1
				and "cmatrix -C green -u 6 -b"
			or "printf 'CMatrix is not installed\\nInstall with: sudo pacman -S cmatrix\\n'"
		dashboard.section.terminal.width = 52
		dashboard.section.terminal.height = 5
		dashboard.section.terminal.opts = {
			redraw = true,
		}

		dashboard.section.buttons.val = {
			dashboard.button("f", "󰱼  Find file", "<cmd>Telescope find_files<CR>"),
			dashboard.button("g", "󰈬  Search project", "<cmd>Telescope live_grep<CR>"),
			dashboard.button("r", "󰄉  Recent files", "<cmd>Telescope oldfiles<CR>"),
			dashboard.button("b", "󰓩  Open buffer", "<cmd>Telescope buffers<CR>"),
			dashboard.button("n", "󰝒  New file", "<cmd>enew<CR>"),
			dashboard.button("q", "󰗼  Quit Neovim", "<cmd>qa<CR>"),
		}
		dashboard.section.buttons.opts.spacing = 0
		for _, button in ipairs(dashboard.section.buttons.val) do
			button.opts.hl_shortcut = "Function"
		end

		dashboard.section.footer.val = "Make something remarkable."
		dashboard.section.footer.opts.hl = "Comment"
		dashboard.config.layout = {
			{ type = "padding", val = 1 },
			dashboard.section.header,
			name,
			tagline,
			{ type = "padding", val = 1 },
			dashboard.section.terminal,
			{ type = "padding", val = 1 },
			dashboard.section.buttons,
			{ type = "padding", val = 1 },
			dashboard.section.footer,
		}

		alpha.setup(dashboard.config)
	end,
}
