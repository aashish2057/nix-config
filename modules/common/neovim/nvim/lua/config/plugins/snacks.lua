require("snacks").setup({
	picker = {
		prompt = "› ",
		matcher = {
			frecency = true,
		},
		sources = {
			files = {
				hidden = true,
				no_ignore = false,
			},
		},
	},
})
