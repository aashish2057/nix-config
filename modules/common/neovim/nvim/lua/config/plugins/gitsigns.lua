local gitsigns = require("gitsigns")

gitsigns.setup({
	signs = {
		add = { text = "│" },
		change = { text = "┊" },
		delete = { text = "▁" },
		topdelete = { text = "▔" },
		changedelete = { text = "┊" },
		untracked = { text = "┆" },
	},
	sign_priority = 5,
	diff_opts = { internal = true, algorithm = "histogram" },
})

vim.keymap.set("n", "<leader>hd", gitsigns.preview_hunk_inline, { desc = "Preview hunk" })
