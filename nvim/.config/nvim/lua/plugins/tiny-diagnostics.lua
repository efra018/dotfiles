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
