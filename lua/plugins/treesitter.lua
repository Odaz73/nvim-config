return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",

  config = function()
    local ts = require("nvim-treesitter")

    -- Optional: override install directory
    ts.setup()

	-- Install parsers
	ts.install({
	    "lua",
	    "c",
	    "zig",
	    "rust",
	    "cpp",
	    "csv",
	    "python",
	    "markdown",
	})

	vim.api.nvim_create_autocmd("FileType", {
	    pattern = {
		"lua",
		"c",
		"cpp",
		"rust",
		"zig",
		"python",
		"csv",
		"markdown",
		"odin",
	    },
	    callback = function(args)
		vim.treesitter.start(args.buf)
		vim.bo[args.buf].indentexpr =
		"v:lua.require'nvim-treesitter'.indentexpr()"
	    end,
	})
    end,
}
