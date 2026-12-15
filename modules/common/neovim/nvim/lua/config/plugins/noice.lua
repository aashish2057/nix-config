require("noice").setup({
	presets = { command_palette = true, lsp_doc_border = true },
	lsp = { progress = { enabled = false } },
	views = {
		hover = { size = { max_width = 76, max_height = 16 } },
	},
})
