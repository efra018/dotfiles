return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		lazy = false,
		config = function()
			local ts = require("nvim-treesitter")

			-- Instala solo los parsers de tu stack
			ts.install({
				"lua",
				-- "vim",
				-- "vimdoc",
				-- "query",
				-- "markdown",
				-- "markdown_inline",
				-- "python",
				-- "c",
				-- "cpp",
				-- "c_sharp",
				-- "astro",
				-- "html",
				-- "css",
				-- "javascript",
				-- "typescript",
				-- "tsx",
				-- "json",
			})

			-- Activa el resaltado nativo de Treesitter al abrir archivos
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
				end,
			})
		end,
	},
	-- Sticky Scroll estilo VS Code
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			enable = true,
			max_lines = 3, -- Máximo de líneas fijas arriba
			trim_scope = "outer", -- Prioriza el bloque más cercano al cursor
			mode = "cursor",
		},
	},
}
