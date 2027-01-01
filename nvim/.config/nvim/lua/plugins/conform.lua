return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "v" },
			desc = "Formatear código (Conform)",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			-- python = { "ruff_format" },
			-- c = { "clang-format" },
			-- cpp = { "clang-format" },
			-- cs = { "csharpier" },
			-- -- html = { "htmlbeautifier" },
			-- -- Soporte para Astro y desarrollo web
			-- astro = { "prettier" },
			-- javascript = { "prettier" },
			-- typescript = { "prettier" },
			-- javascriptreact = { "prettier" },
			-- typescriptreact = { "prettier" },
			-- css = { "prettier" },
			-- json = { "prettier" },
		},
		-- Configuraciones específicas para respetar los espacios de cada lenguaje
		-- formatters = {
		-- 	["clang-format"] = {
		-- 		-- Nota: El comentario dice 4 espacios, pero tu regla aplica 8 con Tab
		-- 		prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 8, TabWidth: 8, UseTab: Always}" },
		-- 	},
		-- },
		format_on_save = {
			-- Subido a 1500 ms porque Prettier en proyectos Astro puede tardar más de 500 ms
			timeout_ms = 1500,
			lsp_format = "fallback",
		},
	},
}
