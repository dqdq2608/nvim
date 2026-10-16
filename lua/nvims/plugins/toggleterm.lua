return {
	"akinsho/toggleterm.nvim",
	version = "*",
	config = function()
		local toggleterm = require("toggleterm")

		toggleterm.setup({
			start_in_insert = true,
			persist_size = true,
			close_on_exit = true,
		})

		local Terminal = require("toggleterm.terminal").Terminal

		-- Helper function to spawn a *brand new* independent terminal on the fly
		local function open_new_term(direction)
			local term = Terminal:new({
				direction = direction,
				size = direction == "horizontal" and 15 or (direction == "vertical" and 50 or nil),
			})
			term:toggle()
		end

		local keymap = vim.keymap

		-- 1. <Leader>tt -> Spawns a brand new terminal in a new TAB
		keymap.set({ "n" }, "<Leader>tt", function()
			open_new_term("tab")
		end, { silent = true, noremap = true, desc = "New Terminal (Tab)" })

		-- 2. <Leader>tv -> Spawns a brand new terminal in a VERTICAL split
		keymap.set({ "n" }, "<Leader>tv", function()
			open_new_term("vertical")
		end, { silent = true, noremap = true, desc = "New Terminal (Vertical Split)" })

		-- 3. <Leader>th -> Spawns a brand new terminal in a HORIZONTAL split
		keymap.set({ "n" }, "<Leader>th", function()
			open_new_term("horizontal")
		end, { silent = true, noremap = true, desc = "New Terminal (Horizontal Split)" })

		-- 4. <Leader>ts -> Open selector menu to switch between all running term instances
		keymap.set(
			"n",
			"<Leader>ta",
			"<cmd>TermSelect<CR>",
			{ silent = true, noremap = true, desc = "Active terminal" }
		)

		-- AUTO-COMMAND: Allow Esc or jk to exit terminal mode
		vim.api.nvim_create_autocmd("TermOpen", {
			pattern = "term://*",

			callback = function()
				local opts = { buffer = 0 }
				vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)
				vim.keymap.set("t", "jk", [[<C-\><C-n>]], opts)
			end,
		})
	end,
}
