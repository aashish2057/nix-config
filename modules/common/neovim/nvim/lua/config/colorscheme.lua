require("material").setup({
	disable = { background = true },
	plugins = { "blink", "mini", "noice" },
})

local styles = { dark = "deep ocean", light = "lighter" }

local function apply_material(background)
	if vim.g.material_style == styles[background] and vim.g.colors_name == "material" then
		return
	end
	vim.g.material_style = styles[background]
	vim.cmd.colorscheme("material")
end

local function hex_intensity(hex)
	return tonumber(hex, 16) / (16 ^ #hex - 1)
end

local function background_from_osc11(sequence)
	local r, g, b = sequence:match("^\027%]11;rgba?:(%x+)/(%x+)/(%x+)")
	if not r then
		return nil
	end
	local luma = 0.299 * hex_intensity(r) + 0.587 * hex_intensity(g) + 0.114 * hex_intensity(b)
	return luma < 0.5 and "dark" or "light"
end

vim.api.nvim_create_autocmd("TermResponse", {
	group = vim.api.nvim_create_augroup("config.colorscheme", {}),
	callback = function(event)
		local background = background_from_osc11(event.data.sequence or "")
		if background then
			apply_material(background)
		end
	end,
})

apply_material(vim.o.background == "light" and "light" or "dark")
