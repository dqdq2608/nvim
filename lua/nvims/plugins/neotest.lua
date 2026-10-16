return {
	"nvim-neotest/neotest",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"antoinemadec/FixCursorHold.nvim",
		"nvim-treesitter/nvim-treesitter",
		"olimorris/neotest-phpunit",
	},
	config = function()
		local neotest = require("neotest")
		neotest.setup({
			adapters = {
				require("neotest-phpunit")({
					phpunit_cmd = function()
						return "vendor/bin/phpunit"
					end,
					root_files = { "phpunit.xml" },
				}),
			},

			-- Biểu tượng trạng thái test
			icons = {
				passed = "✓",
				running = "↻",
				failed = "✗",
				skipped = "⊘",
				unknown = "?",
			},

			diagnostic = {
				enabled = true,
				severity = vim.diagnostic.severity.ERROR,
			},

			status = {
				enabled = true,
				virtual_text = true,
				signs = true,
			},

			output = {
				enabled = true,
				open_on_run = true,
				short = false,
			},

			-- Cửa sổ Floating chuẩn (Căn giữa màn hình & bo tròn góc)
			floating = {
				border = "rounded",
				max_height = 0.85, -- Tỉ lệ chiều cao (85% màn hình)
				max_width = 0.85, -- Tỉ lệ chiều rộng (85% màn hình)
				options = {}, -- Để trống, neotest sẽ tự động căn giữa window
			},

			output_panel = {
				enabled = true,
				open = "botright split | resize 15",
			},

			summary = {
				enabled = true,
				expand_errors = true,
				follow = true,
				mappings = {
					attach = "a",
					expand = { "<CR>", "<2-LeftMouse>" },
					expand_all = "e",
					jumpto = "i",
					output = "o",
					short = "O",
					run = "r",
					stop = "u",
				},
			},
		})

		local keymap = vim.keymap

		-- Keymaps
		keymap.set("n", "<leader>tr", function()
			neotest.run.run()
		end, { desc = "Run nearest test" })
		keymap.set("n", "<leader>ti", function()
			neotest.output.open({ enter = true, auto_close = true, short = false })
		end, { desc = "Show full stack trace floating window" })

		keymap.set("n", "<leader>ts", function()
			neotest.summary.toggle()
		end, { desc = "Toggle test summary tree" })
	end,
}
