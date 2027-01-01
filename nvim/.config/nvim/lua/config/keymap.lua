-- Nota: Asegúrate de tener vim.g.mapleader = " " al inicio de tu init.lua
local keymap = vim.keymap

-- Recargar archivo actual (o plugin si estás en lua/plugins/)
keymap.set("n", "<leader>so", function()
	local file = vim.fn.expand("%:t")
	if vim.fn.expand("%:p"):match("lua/plugins/") then
		vim.cmd("Lazy")
		vim.notify("Edita y usa 'r' o :Lazy reload <plugin> para: " .. file, vim.log.levels.INFO)
	else
		vim.cmd("source %")
		vim.notify("Archivo recargado: " .. file, vim.log.levels.INFO)
	end
end, { desc = "Recargar archivo actual" })

-- Quitar resaltado de búsqueda
keymap.set("n", "<leader>nh", "<Cmd>nohlsearch<CR>", { desc = "Quitar resaltado de búsqueda" })

-- Guardar y salir (usando <leader> para no romper <C-w> de las ventanas)
keymap.set("n", "<leader>w", "<Cmd>w<CR>", { desc = "Guardar archivo" })
keymap.set("n", "<leader>q", "<Cmd>q<CR>", { desc = "Salir" })
keymap.set("n", "<leader>qq", "<Cmd>qall<CR>", { desc = "Salir de todo" })
keymap.set("n", "<leader>x", "<Cmd>wq<CR>", { desc = "Guardar y salir" })

-- Moverse entre buffers
keymap.set("n", "<Tab>", "<Cmd>bnext<CR>", { desc = "Siguiente buffer" })
keymap.set("n", "<S-Tab>", "<Cmd>bprevious<CR>", { desc = "Buffer anterior" })

-- Cerrar buffer actual
keymap.set("n", "<leader>bd", function()
	if package.loaded["snacks"] and Snacks and Snacks.bufdelete then
		Snacks.bufdelete()
	else
		vim.cmd("bdelete")
	end
end, { desc = "Cerrar buffer actual" })

-- Cerrar todos los buffers excepto el actual
keymap.set("n", "<leader>bo", function()
	local current = vim.api.nvim_get_current_buf()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current and vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted then
			pcall(vim.api.nvim_buf_delete, buf, { force = false })
		end
	end
end, { desc = "Cerrar otros buffers" })

-- Mantener selección visual al tabular
keymap.set("v", ">", ">gv", { desc = "Tabular a la derecha" })
keymap.set("v", "<", "<gv", { desc = "Tabular a la izquierda" })

-- Centrar pantalla al saltar entre resultados de búsqueda (descomenta si te gusta)
-- keymap.set("n", "n", "nzzzv", { desc = "Siguiente resultado centrado" })
-- keymap.set("n", "N", "Nzzzv", { desc = "Resultado anterior centrado" })

-- Helper para ejecutar comandos en un panel inferior y volver al código con q / <Esc>
-- local function run_in_bottom_term(cmd, height)
-- 	height = height or 20
-- 	local code_win = vim.api.nvim_get_current_win()
--
-- 	vim.cmd(string.format("botright %dnew", height))
-- 	vim.fn.termopen({ "sh", "-c", cmd })
-- 	vim.cmd("startinsert")
--
-- 	local close_and_focus_code = function()
-- 		if vim.api.nvim_win_is_valid(vim.api.nvim_get_current_win()) then
-- 			pcall(vim.cmd, "close")
-- 		end
-- 		if vim.api.nvim_win_is_valid(code_win) then
-- 			vim.api.nvim_set_current_win(code_win)
-- 		end
-- 	end
--
-- 	local opts = { buffer = true, silent = true }
-- 	vim.keymap.set("n", "q", close_and_focus_code, opts)
-- 	vim.keymap.set("n", "<Esc>", close_and_focus_code, opts)
-- end
--
-- Ejecutar / compilar según filetype (C, C++, Python, Lua, C#, Astro/TS)
--keymap.set("n", "<leader>r", function()
--	local ft = vim.bo.filetype
--	local file = vim.fn.shellescape(vim.fn.expand("%"))
--
--	if ft == "c" then
--		vim.cmd("write")
--		local cmd = string.format(
--			"mkdir -p build && gcc -g %s -o build/programa && echo '--- SALIDA ---' && ./build/programa; echo '\n--- FIN ---'",
--			file
--		)
--		run_in_bottom_term(cmd, 20)
--	elseif ft == "cpp" then
--		vim.cmd("write")
--		local cmd = string.format(
--			"mkdir -p build && g++ -std=c++20 -g %s -o build/programa && echo '--- SALIDA ---' && ./build/programa; echo '\n--- FIN ---'",
--			file
--		)
--		run_in_bottom_term(cmd, 20)
--	elseif ft == "python" then
--		vim.cmd("write")
--		run_in_bottom_term(string.format("python3 %s", file), 16)
--	elseif ft == "lua" then
--		vim.cmd("write")
--		run_in_bottom_term(string.format("lua %s", file), 16)
--	elseif ft == "cs" then
--		vim.cmd("write")
--		run_in_bottom_term("dotnet run", 18)
--	elseif ft == "astro" or ft == "typescript" or ft == "html" or ft == "css" then
--		vim.notify("Para Astro/TS/HTML/CSS usa tu servidor dev o check (ej. npx astro check)", vim.log.levels.INFO)
--	else
--		vim.notify("Sin runner configurado para filetype: " .. ft, vim.log.levels.WARN)
--	end
--end, { desc = "Ejecutar/compilar según lenguaje" })
