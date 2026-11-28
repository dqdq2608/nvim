return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
		status = {
			builtin = true,
		},
		lsp = {
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
				["cmp.entry.get_documentation"] = true,
			},
		},
		presets = {
			bottom_search = false,
			command_palette = true,
			long_message_to_split = true,
			inc_rename = false,
			lsp_doc_border = false,
		},
		views = {
			cmdline_popup = {
				position = {
					row = "10%",
					col = "50%", -- Khi bỏ anchor = "SE", col = "50%" sẽ căn giữa chuẩn xác
				},
				size = {
					width = 60,
					height = "auto",
				},
				border = {
					style = "rounded",
					padding = { 0, 1 },
				},
				win_options = {
					winhighlight = {
						Normal = "NormalFloat",
						FloatBorder = "FloatBorder",
					},
				},
			},
		},
	},
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			opts = {
				top_down = false, -- Đẩy thông báo xuống góc dưới bên phải
			},
		},
	},
}
