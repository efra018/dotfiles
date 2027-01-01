return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		words = { enabled = true },
		scope = { enabled = true },
		statuscolumn = { enabled = true },
		notifier = { enabled = true, top_down = false, timeout = 2500 },
		indent = { enabled = true },
		scroll = { enabled = false },
		bigfile = { enabled = true },
		input = { enabled = true },
		explorer = {
			enabled = true,
			replace_netrw = true,
		},
		picker = {
			enabled = true,
			sources = {
				explorer = {
					layout = {
						layout = {
							position = "right",
						},
					},
					hidden = true, -- Muestra los archivos ocultos por defecto
					ignored = true, -- (opcional) muestra archivos ignorados por git
					win = {
						list = {
							keys = {
								-- Abre carpetas y archivos con la tecla 'o'
								["o"] = "confirm",
							},
						},
					},
				},
			},
		},
		-- Agregado: Terminal integrada (reemplazo de toggleterm)
		terminal = {
			enabled = true,
			win = {
				position = "float",
				border = "rounded",
			},
		},
	},
	keys = {
		-- Explorador de archivos (árbol lateral)
		{
			"<leader>o",
			function()
				local explorer = Snacks.picker.get({ source = "explorer" })[1]
				if explorer then
					explorer:focus()
				else
					Snacks.explorer()
				end
			end,
			desc = "Enfocar explorador de archivos",
		},
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "Abrir/cerrar explorador de archivos",
		},

		-- Terminal integrada (agregado)
		{
			"<leader>tt",
			function()
				Snacks.terminal()
			end,
			mode = { "n", "t" },
			desc = "Terminal flotante",
		},
		{
			"<leader>th",
			function()
				Snacks.terminal(nil, { win = { position = "bottom", height = 0.3 } })
			end,
			mode = { "n", "t" },
			desc = "Terminal abajo (estilo VS Code)",
		},
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},

		-- Notificaciones
		{
			"<leader>un",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Ocultar notificaciones",
		},
		{
			"<leader>n",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Historial de notificaciones",
		},

		-- Buscador de archivos y texto (Snacks.picker)
		{
			"<leader><space>",
			function()
				Snacks.picker.smart()
			end,
			desc = "Buscar archivos (Smart)",
		},
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "Buscar archivos",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Buscar texto (Live Grep)",
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buscar buffers abiertos",
		},
		{
			"<leader>fh",
			function()
				Snacks.picker.help()
			end,
			desc = "Buscar en la ayuda",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Archivos recientes",
		},
		{
			"<leader>fc",
			function()
				Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Buscar en config de Nvim",
		},
	},
}
