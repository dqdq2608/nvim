return {
	{
		"github/copilot.vim", -- run :Copilot setup
		config = function()
			-- Disable Copilot ghost text / inline suggestions automatically
			vim.g.copilot_no_tab_map = true
			vim.g.copilot_enabled = false
		end,
	},
}
