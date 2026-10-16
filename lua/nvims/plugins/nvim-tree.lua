return {
	"nvim-tree/nvim-tree.lua",
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		local nvimtree = require("nvim-tree")

		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		nvimtree.setup({
			sync_root_with_cwd = true,
			respect_buf_cwd = true,
			view = {
				width = 35,
				relativenumber = true,
			},
			renderer = {
				indent_markers = {
					enable = true,
				},
				icons = {
					glyphs = {
						folder = {
							arrow_closed = "",
							arrow_open = "",
						},
					},
				},
				-- Bật highlight file đang mở ở đây thay vì trong update_focused_file
				highlight_opened_files = "icon", -- Có thể dùng "icon", "name" hoặc "all"
			},
			actions = {
				open_file = {
					window_picker = {
						enable = false,
					},
				},
			},
			filters = {
				custom = { ".DS_Store" },
			},
			git = {
				ignore = false,
			},
			update_focused_file = {
				enable = true,
				update_root = true,
				-- ĐÃ XÓA option highlight không tồn tại
				debounce_delay = 15,
			},
		})

		-- Keymaps giữ nguyên
		local keymap = vim.keymap
		keymap.set("n", "<leader>ef", "<cmd>NvimTreeFocus<CR>", { desc = "Focus file explorer" })
		keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
		keymap.set(
			"n",
			"<leader>et",
			"<cmd>NvimTreeFindFileToggle<CR>",
			{ desc = "Toggle file explorer on current file" }
		)
		keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
		keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })

		-- Tự động reveal file khi mở (thêm vào cuối config)
		vim.api.nvim_create_autocmd("BufEnter", {
			nested = true,
			callback = function()
				local file_path = vim.fn.expand("%:p")
				if file_path ~= "" and vim.bo.filetype ~= "NvimTree" then
					require("nvim-tree.api").tree.find_file(file_path)
				end
			end,
		})
	end,
}
