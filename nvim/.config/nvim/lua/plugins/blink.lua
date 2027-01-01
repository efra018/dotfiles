return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = {
		"rafamadriz/friendly-snippets",
	},
	opts = {
		keymap = {
			preset = "enter",
			-- Tab navega al siguiente elemento (o salta en un snippet)
			["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
			-- Shift+Tab navega al elemento anterior (o retrocede en un snippet)
			["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
		},

		appearance = {
			nerd_font_variant = "mono",
		},

		completion = {
			trigger = {
				show_on_keyword = true,
				show_on_trigger_character = true,
			},
			list = {
				selection = {
					preselect = true,
					auto_insert = false, -- Igual que VS Code: no inserta nada hasta que presionas Enter
				},
			},
			menu = {
				auto_show = true,
				border = "rounded", -- Si quieres exactamente como VS Code, puedes cambiarlo a "single" o "none"
				draw = {
					-- Orden de columnas estilo VS Code: icono | nombre | tipo (Function, Variable, etc.)
					columns = {
						{ "kind_icon" },
						{ "label", "label_description", gap = 1 },
						{ "kind" },
					},
					components = {
						kind_icon = {
							text = function(ctx)
								return ctx.kind_icon .. " "
							end,
						},
					},
				},
			},
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 200,
				window = { border = "rounded" },
			},
			-- Texto fantasma en gris mientras escribes (como Copilot / VS Code)
			ghost_text = {
				enabled = true,
			},
		},

		sources = {
			default = { "lazydev", "lsp", "path", "snippets", "buffer" },
			providers = {
				lazydev = {
					name = "LazyDev",
					module = "lazydev.integrations.blink",
					score_offset = 100,
				},
			},
		},

		cmdline = {
			enabled = true,
			keymap = {
				preset = "inherit", -- Hereda Tab y Shift+Tab también en la línea de comandos
			},
			completion = {
				menu = {
					auto_show = true,
				},
			},
		},

		signature = {
			enabled = true,
			window = { border = "rounded" },
		},
	},
	opts_extend = { "sources.default" },
}
