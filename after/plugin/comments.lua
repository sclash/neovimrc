if not pcall(require, "Comment") then
	return
end

require("Comment").setup {

	-- LHS of operator-pending mapping in NORMAL + VISUAL mode
	opleader = {
		-- line-comment keymap
		line = "gc",
		-- block-comment keymap
		block = "gb",
	},

	-- Create basic (operator-pending) and extended mappings for NORMAL + VISUAL mode
	mappings = {

		-- operator-pending mapping
		-- Includes:
		--  `gcc`               -> line-comment  the current line
		--  `gcb`               -> block-comment the current line
		--  `gc[count]{motion}` -> line-comment  the region contained in {motion}
		--  `gb[count]{motion}` -> block-comment the region contained in {motion}
		basic = true,

		-- extra mapping
		-- Includes `gco`, `gcO`, `gcA`
		extra = true,
	},

	-- LHS of toggle mapping in NORMAL + VISUAL mode
	toggler = {
		-- line-comment keymap
		--  Makes sense to be related to your opleader.line
		line = "gcc",

		-- block-comment keymap
		--  Make sense to be related to your opleader.block
		block = "gbc",
	},

	-- Pre-hook, called before commenting the line
	--    Can be used to determine the commentstring value
	-- Resolve from Comment's built-in ft table by filetype instead of the
	-- treesitter path: on Neovim 0.12 `vim.treesitter.get_parser(0)` returns
	-- nil when no parser is installed (e.g. lean), which crashes
	-- `Comment.ft.calculate`.
	pre_hook = function(ctx)
		local cstr = require("Comment.ft").get(vim.bo.filetype, ctx.ctype)
		if cstr then
			return cstr
		end
		-- Only fall back to the native commentstring for linewise comments.
		-- Returning nil for blockwise keeps Comment.nvim's
		-- "doesn't support block comments" error.
		if ctx.ctype == require("Comment.utils").ctype.linewise then
			return vim.bo.commentstring
		end
	end,

	-- Post-hook, called after commenting is done
	--    Can be used to alter any formatting / newlines / etc. after commenting
	post_hook = nil,

	-- Can be used to ignore certain lines when doing linewise motions.
	--    Can be string (lua regex)
	--    Or function (that returns lua regex)
	ignore = nil,
}

local comment_ft = require "Comment.ft"
comment_ft.set("lua", { "--%s", "--[[%s]]" })
comment_ft.set("lean", { "--%s", "/-%s-/" })
