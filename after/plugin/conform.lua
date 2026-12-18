-- Format with external tools from PATH (nixos/programs/nvim-lsp.nix).
-- Lua is intentionally absent: no stylua, so <leader>f falls back to lua_ls
-- through lsp_format = "fallback" in lua/asergi/remaps.lua.
require("conform").setup({
	format_on_save = {
		timeout_ms = 1000,
		lsp_format = "fallback",
	},
	formatters_by_ft = {
		nix = { "nixfmt" },
		python = { "black" },
		c = { "clang_format" },
		cpp = { "clang_format" },
		cuda = { "clang_format" },
		rust = { "rustfmt" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		tex = { "latexindent" },
		nu = { "nufmt" },
		markdown = { "prettier" },
		yaml = { "prettier" },
		["yaml.docker-compose"] = { "prettier" },
	},
	formatters = {
		-- latexindent otherwise writes indent.log into the working directory
		latexindent = {
			prepend_args = { "-g=/dev/null" },
		},
		-- match `zig fmt`/zls indentation (4 spaces) instead of LLVM's 2
		clang_format = {
			prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4}" },
		},
	},
})
