return {
	"neovim/nvim-lspconfig",
	--event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"mason-org/mason.nvim",
		"saghen/blink.cmp",
		{
			"folke/lazydev.nvim",
			ft = "lua",
			opts = {
				library = {
					{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				},
			},
		},
	},
	config = function()
		--vim.diagnostic.config({
		--	virtual_text = {
		--		prefix = "● ", -- Puedes cambiarlo por "■ ", "▎ ", o ""
		--		spacing = 4,
		--		source = "if_many", -- Muestra qué servidor (astro, lua_ls) generó el error
		--	},
		--	signs = {
		--		line_hl = {
		--			[vim.diagnostic.severity.ERROR] = "DiagnosticVirtualTextError",
		--			[vim.diagnostic.severity.WARN] = "DiagnosticVirtualTextWarn",
		--		},
		--	},
		--	severity_sort = true, -- Muestra primero los errores antes que las advertencias
		--	update_in_insert = false, -- No molesta mientras escribes hasta salir a modo Normal
		--})
		---- Atajos globales de diagnósticos (<leader>d para ver el error flotante)
		--vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Mostrar diagnóstico flotante" })
		--vim.keymap.set("n", "[d", function()
		--	vim.diagnostic.jump({ count = -1, float = true })
		--end, { desc = "Diagnóstico anterior" })
		--vim.keymap.set("n", "]d", function()
		--	vim.diagnostic.jump({ count = 1, float = true })
		--end, { desc = "Siguiente diagnóstico" })
		--vim.keymap.set("n", "<space>lq", vim.diagnostic.setloclist, { desc = "Lista de diagnósticos" })

		-- Atajos locales cuando un LSP se conecta al buffer
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
			callback = function(ev)
				vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

				local opts = { buffer = ev.buf }
				vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
				vim.keymap.set("n", "K", function()
					vim.lsp.buf.hover({ border = "rounded" })
				end, opts)
				vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
				vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
			end,
		})

		-- Conectar capacidades de blink.cmp de forma segura con todos los LSP
		local has_blink, blink = pcall(require, "blink.cmp")
		local capabilities = has_blink and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()

		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		-- 1. Configuración de Clangd
		vim.lsp.config("clangd", {
			cmd = { "clangd" },
		})

		vim.lsp.config("vtsls", {
			settings = {
				typescript = {
					updateImportsOnFileMove = { enabled = "always" },
					suggest = { completeFunctionCalls = true },
				},
				vtsls = {
					enableMoveToFileCodeAction = true,
					autoUseWorkspaceTsdk = true, -- Usa la versión de TS de tu proyecto (más rápido)
				},
			},
		})

		-- vim.lsp.enable("vtsls")
		-- 2. Configuración de Lua
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					workspace = {
						checkThridParty = false,
					},
					telemetry = { enable = false },
					diagnostics = {
						globals = { "vim" },
					},
				},
			},
		})

		-- Si usas Neovim 0.11+ (vim.lsp.config)
		vim.lsp.config("astro", {
			init_options = {
				typescript = {
					-- Busca primero en el proyecto local; si no, usa el de Mason
					tsdk = vim.fn.getcwd() .. "/node_modules/typescript/lib",
				},
			},
		})
		-- vim.lsp.config("astro", {
		-- 	init_options = {
		-- 		typescript = {
		-- 			tsdk = vim.fn.stdpath("data")
		-- 				.. "/mason/packages/typescript-language-server/node_modules/typescript/lib",
		-- 		},
		-- 	},
		-- })
		-- 3. Configuración de Dart
		-- vim.lsp.config("dartls", {
		-- 	cmd = { "dart", "language-server", "--protocol=lsp" },
		-- })

		-- Habilitar los servidores activos
		vim.lsp.enable({ "vtsls", "clangd", "lua_ls", "basedpyright", "astro" })

		-- Configuración unificada de diagnósticos
		vim.diagnostic.config({
			underline = true,
			virtual_text = false,
			update_in_insert = false,
			severity_sort = true,
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "", -- O prueba: "✘ ", "● ", "▌ ", " "
					[vim.diagnostic.severity.WARN] = "", -- O prueba: "▲ ", "● ", "▌ ", " "
					[vim.diagnostic.severity.HINT] = "", -- O prueba: "◆ ", "● ", "▌ ", " "
					[vim.diagnostic.severity.INFO] = "", -- O prueba: "■ ", "● ", "▌ ", " "
				},
			},
			float = {
				style = "minimal",
				border = "rounded",
				source = true,
			},
		})
	end,
}
