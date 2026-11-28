return {
	"selimacerbas/mdkite.nvim",
	dependencies = { "selimacerbas/kitehost.nvim" },
	ft = { "markdown", "mermaid" },
	cmd = { "MdKite" },
	keys = {
		{ "<leader>mps", "<cmd>MdKite start<cr>", desc = "Markdown: Start preview" },
		{ "<leader>mpS", "<cmd>MdKite stop<cr>", desc = "Markdown: Stop preview" },
		{ "<leader>mpr", "<cmd>MdKite refresh<cr>", desc = "Markdown: Refresh preview" },
	},
	opts = {
		instance_mode = "takeover", -- "takeover" (one tab) or "multi" (tab per instance)
		port = 0, -- 0 = auto (8421 for takeover, OS-assigned for multi)
		open_browser = true,
		default_theme = "dark", -- "dark" or "light"; initial preview theme
		debounce_ms = 300,
	},
}
