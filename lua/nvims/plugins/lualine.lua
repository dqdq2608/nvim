return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

		local colors = {
			blue = "#A5D8FF",
			green = "#A7C080",
			violet = "#D699B6",
			yellow = "#DBBC7F",
			red = "#E67E80",
			orange = "#E69875",
			fg = "#D3C6AA",
			bg = "#1E2326",
			inactive_bg = "#2E383C",
			inactive_fg = "#859289",
			fade1 = "#6F9FC0",
			fade2 = "#3D5A6E",
			fade3 = "#2E383C",
		}

		local function mode_theme(accent, fade1)
			return {
				a = { bg = accent, fg = colors.bg, gui = "bold" },
				b = { bg = fade1, fg = colors.bg },
				c = { bg = colors.bg, fg = colors.fg },
				x = { bg = colors.bg, fg = colors.fg },
				y = { bg = fade1, fg = colors.bg },
				z = { bg = accent, fg = colors.bg, gui = "bold" },
			}
		end

		local my_lualine_theme = {
			normal = mode_theme(colors.blue, colors.fade1),
			insert = mode_theme(colors.yellow, "#B09A68"),
			visual = mode_theme(colors.violet, "#A87A92"),
			command = mode_theme(colors.yellow, "#B09A68"),
			replace = mode_theme(colors.red, "#B86466"),
			inactive = {
				a = { bg = colors.inactive_bg, fg = colors.inactive_fg },
				b = { bg = colors.inactive_bg, fg = colors.inactive_fg },
				c = { bg = colors.inactive_bg, fg = colors.inactive_fg },
			},
		}

		local left_sep = vim.fn.nr2char(0xe0b0)
		local right_sep = vim.fn.nr2char(0xe0b2)
		local block = { bg = colors.fade2, fg = colors.fg }
		-- configure lualine with modified theme
		lualine.setup({
			options = {
				theme = my_lualine_theme,
				section_separators = { left = left_sep, right = right_sep },
				component_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(str)
							return " " .. str
						end,
					},
				},
				lualine_b = { "branch" },
				lualine_c = { { "filename", path = 1 } },
				lualine_x = {
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.orange },
					},
					{ "encoding" },
					{ "fileformat" },
					{ "filetype" },
				},
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
		})
	end,
}
