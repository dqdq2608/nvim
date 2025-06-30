return {
	"akinsho/toggleterm.nvim",
	version = "*", -- or specify a commit if you prefer
	config = function()
		require("toggleterm").setup({
			-- You can specify options here, or leave it empty for defaults.
			-- For a VSCode-like experience, you might want a floating terminal:
			direction = "horizontal",
			size = 20, -- specifies the height in lines for horizontal split
			-- open_mapping = [[<c-\>]], -- Keymap handled below
			-- Ensures terminal opens in insert mode
			start_in_insert = true,
			-- Persist terminal size
			persist_size = true,
			-- Close terminal when the process exits
			close_on_exit = true,
			float_opts = {
				border = "curved", -- 'single', 'double', 'shadow', 'curved'
			},
		})

		vim.keymap.set(
			{ "n", "i" },
			"<Leader>tt",
			"<cmd>ToggleTerm<CR>",
			{ silent = true, noremap = true, desc = "Toggle terminal" }
		)
	end,
}
