vim.opt.sessionoptions:remove("blank")

require("no-neck-pain").setup({
	width = 108,
	buffers = { wo = { statusline = " " } },
})

vim.api.nvim_create_autocmd("BufEnter", {
	callback = function(event)
		if vim.bo[event.buf].buftype == "" and event.file ~= "" then
			vim.cmd.NoNeckPain()
			return true
		end
	end,
})
