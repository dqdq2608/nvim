return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	ft = { "markdown" },
	opts = {
		enable = false,
	},
	keys = {
		{ "<leader>mt", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown: toggle render" },
		{ "<leader>me", "<cmd>RenderMarkdown enable<cr>", desc = "Markdown: enable render" },
		{ "<leader>md", "<cmd>RenderMarkdown disable<cr>", desc = "Markdown: disable render" },
	},
}
