return {
	"nvim-lua/plenary.nvim", -- lua functions that many plugins use
	"christoomey/vim-tmux-navigator", -- tmux & split window navigation

	--[[ {
		"akinsho/bufferline.nvim",
		version = "*", -- Phiên bản ổn định
		dependencies = "nvim-tree/nvim-web-devicons", -- Để hiển thị icon
		config = function()
			require("bufferline").setup({
				options = {
					numbers = "ordinal", -- Hiển thị số thứ tự tab
					show_buffer_close_icons = false, -- Ẩn nút đóng tab
					diagnostics = "nvim_lsp", -- Hiển thị lỗi (nếu có)
				},
			})
		end,
	}, ]]
}
