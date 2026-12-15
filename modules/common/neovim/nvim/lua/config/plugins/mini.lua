require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

local status = require("mini.statusline")

local function active()
	local mode, highlight = status.section_mode({ trunc_width = 60 })
	local diagnostics = status.section_diagnostics({ trunc_width = 55, icon = "" })
	local search = status.section_searchcount({ trunc_width = 45 })
	return status.combine_groups({
		{ hl = highlight, strings = { mode } },
		"%<",
		{ hl = "MiniStatuslineFilename", strings = { "%f%m%r" } },
		"%=",
		{ hl = "StatusLine", strings = { vim.b.gitsigns_status or "", diagnostics, search } },
		{ hl = "MiniStatuslineFilename", strings = { "%l:%v" } },
	})
end

status.setup({ content = { active = active } })
