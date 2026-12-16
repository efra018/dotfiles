return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "LspAttach", -- Se activa justo cuando el LSP conecta, no después
	priority = 1000,
	config = function()
		require("tiny-inline-diagnostic").setup({
			preset = "modern",
			options = {
				throttle = 0, -- Muestra el diagnóstico sin retraso (por defecto es 20ms)
				show_source = true,
				multilines = true,
				show_all_diags_on_cursorline = true,
			},
		})
		vim.diagnostic.config({ virtual_text = false })
	end,
}

--return {
--	"rachartier/tiny-inline-diagnostic.nvim",
--	event = "VeryLazy",
--	priority = 1000,
--	config = function()
--		require("tiny-inline-diagnostic").setup({
--			preset = "modern", -- Otras opciones: "classic", "minimal", "powerline", "ghost", "simple", "nonerdfont"
--			options = {
--				show_source = true, -- Muestra de dónde viene el error (ej. lua_ls, eslint)
--				multilines = true, -- Muestra errores de varias líneas
--				show_all_diags_on_cursorline = true, -- Muestra todos los errores si hay más de uno en la línea
--			},
--		})
--
--		-- Desactiva el virtual_text nativo para evitar mensajes duplicados
--		vim.diagnostic.config({ virtual_text = false })
--	end,
--}
