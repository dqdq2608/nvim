return {
    "kdheepak/lazygit.nvim",
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    keys = {
        { "<leader>lg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
    },
    config = function()
        vim.g.lazygit_floating_window_use_plenary = 1
        vim.g.lazygit_floating_window_scaling_factor = 0.95
        vim.g.lazygit_floating_window_corner_chars = { "╭", "╮", "╰", "╯" }
    end,
}
