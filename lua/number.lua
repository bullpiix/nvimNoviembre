
_G.input_activo = false

function _G.toggle_input_relativo()
    local buf = vim.api.nvim_get_current_buf()
    local keys = { m= "1", n= "2", b= "3", u= "4", o= "5", p= "6", h= "7", j= "8", g= "9", l= "0" }

    if not _G.input_activo then
        for key, val in pairs(keys) do
            vim.api.nvim_buf_set_keymap(buf, "i", key, val, { noremap = true, silent = true })
        end
    else
        for key, _ in pairs(keys) do
            -- Solo eliminar si el mapeo existe
            if vim.fn.maparg(key, "i", false, true).buffer == 1 then
                vim.api.nvim_buf_del_keymap(buf, "i", key)
            end
        end
    end

    _G.input_activo = not _G.input_activo
end

vim.api.nvim_set_keymap("n", "u", ":lua _G.toggle_input_relativo()<CR>a", { noremap = true, silent = true })


_G.input_mayusculo = false

function _G.toggle_input_mayuscula()
    local buf = vim.api.nvim_get_current_buf()
    local keys = {
        a = "A", b = "B", c = "C", d = "D", e = "E", f = "F",
        g = "G", h = "H", i = "I", j = "J", k = "K", l = "L",
        m = "M", n = "N", o = "O", p = "P", q = "Q", r = "R",
        s = "S", t = "T", u = "U", v = "V", w = "W", x = "X",
        y = "Y", z = "Z"
    }

    if not _G.input_mayusculo then
        for key, val in pairs(keys) do
            vim.api.nvim_buf_set_keymap(buf, "i", key, val, { noremap = true, silent = true })
        end
    else
        for key, _ in pairs(keys) do
            local map_info = vim.fn.maparg(key, "i", false, true)
            if type(map_info) == "table" and map_info.buffer == 1 then
                vim.api.nvim_buf_del_keymap(buf, "i", key)
            end
        end
    end

    _G.input_mayusculo = not _G.input_mayusculo
end

vim.api.nvim_set_keymap("i", "=", "<Esc>:lua _G.toggle_input_mayuscula()<CR>a", { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', 'q', 'ma^v$"+y:lua CaptureIndent()<CR>`a', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'w', 'ma"+p<CR>`a', { noremap = true, silent = true })


-- Variables globales

local palabra_guardada = ""
local input_buf
local input_win

-- Función para mostrar input y guardar palabra
function _G.input_guardar_palabra()
  input_buf = vim.api.nvim_create_buf(false, true)

  local width, height = 30, 1
  local row = vim.o.lines - height - 2  -- cerca del borde inferior
  local col = 2                         -- cerca del borde izquierdo

  input_win = vim.api.nvim_open_win(input_buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })

  vim.api.nvim_buf_set_option(input_buf, "buftype", "prompt")
  vim.fn.prompt_setprompt(input_buf, "Palabra: ")

  vim.api.nvim_buf_set_keymap(input_buf, "i", "<CR>", [[<C-\><C-n>:lua _G.guardar_palabra()<CR>]], { noremap = true, silent = true })

  vim.cmd("startinsert")
end

-- Función para guardar la palabra ingresada
function _G.guardar_palabra()
  local line = vim.api.nvim_get_current_line()
  palabra_guardada = line:gsub("^Palabra:%s*", "")
  vim.api.nvim_win_close(input_win, true)
  
  -- Elimina el buffer completamente para que no quede “Palabra” abierto
  if input_buf and vim.api.nvim_buf_is_valid(input_buf) then
    vim.api.nvim_buf_delete(input_buf, { force = true })
  end
  
  print("Palabra guardada: " .. palabra_guardada)
end

-- Función para insertar la palabra al inicio de la línea actual
function _G.insertar_palabra_en_linea()
  if palabra_guardada == "" then
    print("No hay palabra guardada. Usa :lua input_guardar_palabra() primero.")
    return
  end

  local linea_actual = vim.api.nvim_get_current_line()
  vim.api.nvim_set_current_line(palabra_guardada .. " " .. linea_actual)
end


function _G.insertar_palabra_en_visual()
  if palabra_guardada == "" then
    print("No hay palabra guardada. Usa :lua input_guardar_palabra() primero.")
    return
  end

  local inicio = vim.fn.line("'<")
  local fin = vim.fn.line("'>")

  for i = inicio, fin do
    local linea = vim.fn.getline(i)
    if linea:match("%S") then  -- solo si contiene caracteres no espacios
      vim.fn.setline(i, palabra_guardada .. " " .. linea)
    end
  end
end
-- Mapeos de teclas
vim.api.nvim_set_keymap("n", "iw", ":lua input_guardar_palabra()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "ie", ":lua insertar_palabra_en_linea()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "ie", ":<C-u>lua insertar_palabra_en_visual()<CR>", { noremap = true, silent = true })


-- Mostrar input flotante para escribir una palabra
function _G.input_set_palabra()
  input_buf = vim.api.nvim_create_buf(false, true)

  local width, height = 30, 1
  local row = vim.o.lines - height - 2  -- cerca del borde inferior
  local col = 2                         -- cerca del borde izquierdo

  input_win = vim.api.nvim_open_win(input_buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })

  vim.api.nvim_buf_set_option(input_buf, "buftype", "prompt")
  vim.fn.prompt_setprompt(input_buf, "Palabra: ")

  -- Corregido: ahora llama a set_palabra()
  vim.api.nvim_buf_set_keymap(input_buf, "i", "<CR>", [[<C-\><C-n>:lua _G.set_palabra()<CR>]], { noremap = true, silent = true })

  vim.cmd("startinsert")
end

-- Guardar palabra ingresada y cerrar ventana
function _G.set_palabra()
  local line = vim.api.nvim_get_current_line()
  palabra_guardada = line:gsub("^Palabra:%s*", "")
  vim.api.nvim_win_close(input_win, true)
  
  -- Elimina el buffer completamente para que no quede “Palabra” abierto
  if input_buf and vim.api.nvim_buf_is_valid(input_buf) then
    vim.api.nvim_buf_delete(input_buf, { force = true })
  end
  
  print("f " .. palabra_guardada)

  -- Si quieres moverte al siguiente carácter de la palabra guardada:
  if palabra_guardada ~= "" then
    local cmd = "normal! f" .. palabra_guardada
    vim.cmd(cmd)
  end
end

vim.api.nvim_set_keymap("n", "v", ":lua input_set_palabra()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "n", ";", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "m", ",", { noremap = true, silent = true })



