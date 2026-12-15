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

local inline = vim.api.nvim_create_namespace("gitsigns_preview_inline")
local diff_options = { result_type = "indices", algorithm = "histogram", linematch = 40 }

local function text(lines)
	return #lines == 0 and "" or table.concat(lines, "\n") .. "\n"
end

local function texts(tokens)
	return text(vim.tbl_map(function(token)
		return token.text
	end, tokens))
end

local function words(lines, first_line, count)
	local tokens = {}
	for row = first_line, first_line + count - 1 do
		local line, col = lines[row], 1
		while col <= #line do
			local first, last = line:find("^[%w_\128-\255]+", col)
			if not first then
				first, last = line:find("^%S", col)
			end
			if first then
				table.insert(tokens, { text = line:sub(first, last), row = row - 1, first = first - 1, last = last })
			end
			col = (last or col) + 1
		end
	end
	return tokens
end

local function changes(old, new)
	local result = { removed = { words = {}, lines = {} }, added = { words = {}, lines = {} } }
	for _, lines in ipairs(vim.text.diff(text(old), text(new), diff_options)) do
		if lines[2] == 0 or lines[4] == 0 then
			for row = lines[1], lines[1] + lines[2] - 1 do
				table.insert(result.removed.lines, row - 1)
			end
			for row = lines[3], lines[3] + lines[4] - 1 do
				table.insert(result.added.lines, row - 1)
			end
		else
			local before, after = words(old, lines[1], lines[2]), words(new, lines[3], lines[4])
			for _, diff in ipairs(vim.text.diff(texts(before), texts(after), diff_options)) do
				vim.list_extend(result.removed.words, before, diff[1], diff[1] + diff[2] - 1)
				vim.list_extend(result.added.words, after, diff[3], diff[3] + diff[4] - 1)
			end
		end
	end
	return result
end

local function highlight(buf, row, marks, word_group, line_group)
	for _, mark in ipairs(vim.api.nvim_buf_get_extmarks(buf, inline, 0, -1, { details = true })) do
		if mark[4].hl_group then
			vim.api.nvim_buf_del_extmark(buf, inline, mark[1])
		end
	end
	for _, line in ipairs(marks.lines) do
		vim.api.nvim_buf_set_extmark(buf, inline, row + line, 0, { line_hl_group = line_group, priority = 1000 })
	end
	for _, token in ipairs(marks.words) do
		vim.api.nvim_buf_set_extmark(buf, inline, row + token.row, token.first, {
			end_col = token.last,
			hl_group = word_group,
			priority = 1001,
		})
	end
end

local function preview()
	local source, line = vim.api.nvim_get_current_win(), vim.fn.line(".")
	gitsigns.preview_hunk_inline(vim.schedule_wrap(function()
		local hunk = vim.iter(gitsigns.get_hunks() or {}):find(function(hunk)
			local first = hunk.added.start
			return first <= line and line <= first + math.max(hunk.added.count - 1, 0) or first == 0 and line == 1
		end)
		if not hunk then
			return
		end
		local float = vim.iter(vim.api.nvim_tabpage_list_wins(0)):find(function(win)
			return win ~= source
				and #vim.api.nvim_buf_get_extmarks(vim.api.nvim_win_get_buf(win), inline, 0, -1, { limit = 1 }) > 0
		end)
		local change = changes(hunk.removed.lines, hunk.added.lines)
		highlight(vim.api.nvim_win_get_buf(source), hunk.added.start - 1, change.added, "GitSignsAddInline", "DiffAdd")
		if float then
			local old = vim.api.nvim_win_get_buf(float)
			highlight(old, hunk.removed.start - 1, change.removed, "GitSignsDeleteVirtLnInLine", "DiffDelete")
		end
	end))
end

vim.keymap.set("n", "<leader>hd", preview, { desc = "Preview hunk" })
