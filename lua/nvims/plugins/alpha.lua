return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		-- Set header
		dashboard.section.header.val = {
			"███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
			"████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
			"██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
			"██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
			"██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
			"╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
		}

		-- Set menu
		dashboard.section.buttons.val = {
			dashboard.button("e", "  > New File", "<cmd>ene<CR>"),
			dashboard.button("SPC ee", "  > Toggle file explorer", "<cmd>NvimTreeToggle<CR>"),
			dashboard.button("SPC ff", "󰱼  > Find File", "<cmd>Telescope find_files<CR>"),
			dashboard.button("SPC fs", "  > Find Word", "<cmd>Telescope live_grep<CR>"),
			dashboard.button("SPC wr", "󰁯  > Restore Session For Current Directory", "<cmd>AutoSession restore<CR>"),
			dashboard.button("q", "  > Quit NVIM", "<cmd>qa<CR>"),
		}

		-- Set custom highlight for header
		vim.cmd([[highlight AlphaHeader guifg=#A5D8FF]])
		dashboard.section.header.opts.hl = "AlphaHeader"
		dashboard.section.header.opts.position = "center"

		-- Set shortcut color
		vim.cmd([[highlight AlphaShortcut guifg=#A5D8FF gui=bold]])

		for _, button in ipairs(dashboard.section.buttons.val) do
			button.opts.hl_shortcut = "AlphaShortcut"
		end

		-- Vertical + horizontal centering layout
		local header_height = #dashboard.section.header.val
		local buttons_height = #dashboard.section.buttons.val * 2
		local total_content_height = header_height + buttons_height + 2
		local top_padding = math.max(2, math.floor((vim.fn.winheight(0) - total_content_height) / 2))

		dashboard.opts.layout = {
			{ type = "padding", val = top_padding },
			dashboard.section.header,
			{ type = "padding", val = 2 },
			dashboard.section.buttons,
		}

		-- Send config to alpha
		alpha.setup(dashboard.opts)

		-- Disable folding on alpha buffer
		vim.cmd([[autocmd FileType alpha setlocal nofoldenable]])
	end,
}
