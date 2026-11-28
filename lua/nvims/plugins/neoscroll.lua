return {
	"karb94/neoscroll.nvim",
	event = "WinScrolled",
	opts = {
		hide_cursor = true,
		stop_eof = true,
		respect_scrolloff = false,
		cursor_scrolls_alone = true,
		duration_multiplier = 1.0,
		easing = "quadratic", -- "linear", "quadratic", "cubic", "sine", "circular"
	},
	config = function(_, opts)
		local neoscroll = require("neoscroll")
		neoscroll.setup(opts)

		local map = {
			["<C-u>"] = function()
				neoscroll.ctrl_u({ duration = 150 })
			end,
			["<C-d>"] = function()
				neoscroll.ctrl_d({ duration = 150 })
			end,
			["<C-b>"] = function()
				neoscroll.ctrl_b({ duration = 300 })
			end,
			["<C-f>"] = function()
				neoscroll.ctrl_f({ duration = 300 })
			end,
			["<C-y>"] = function()
				neoscroll.scroll(-0.1, { move_cursor = false, duration = 80 })
			end,
			["<C-e>"] = function()
				neoscroll.scroll(0.1, { move_cursor = false, duration = 80 })
			end,
			["zt"] = function()
				neoscroll.zt({ half_win_duration = 150 })
			end,
			["zz"] = function()
				neoscroll.zz({ half_win_duration = 150 })
			end,
			["zb"] = function()
				neoscroll.zb({ half_win_duration = 150 })
			end,
		}
		local modes = { "n", "v", "x" }
		for key, func in pairs(map) do
			vim.keymap.set(modes, key, func)
		end
	end,
}
