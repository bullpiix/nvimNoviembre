-- Configuración base

vim.keymap.set("n", "ed", ":%bd! | e#<CR>", { desc = "Cerrar todos los buffers excepto el actual" })
vim.api.nvim_create_user_command("BOnlyVisible", function()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
      local buftype = vim.api.nvim_buf_get_option(buf, "buftype")
      -- Si el buffer NO está visible y NO es terminal → eliminar
      if vim.fn.bufwinnr(buf) == -1 and buftype ~= "terminal" then
        vim.api.nvim_buf_delete(buf, {})
      end
    end
  end
end, {})

vim.keymap.set("n", "er", ":BOnlyVisible<CR>", { desc = "Cerrar buffers no visibles" })

local base = "/home/octopus/Documents/sql"
local sql_user = "SA"
local sql_pass = "TuContraseña123!"
local sql_host = "localhost,1433"

-- Ejecutar consulta en terminal
local function sql_consulta()
  vim.cmd("vsplit | terminal")
  local job_id = vim.b.terminal_job_id
  if job_id then
    local cmd = string.format(
      "cd %s && sqlcmd -S %s -U %s -P '%s' -C -i bufer.sql\n",
      base, sql_host, sql_user, sql_pass
    )
    vim.fn.chansend(job_id, cmd)
  else
    print("No se pudo abrir terminal")
  end
end


-- Ejecutar consulta en terminal
local function sql_consulta_pyqt()
  vim.cmd("vsplit | terminal")
  local job_id = vim.b.terminal_job_id
  if job_id then
    local cmd = string.format(
      "cd /home/octopus/Documents/python_apps/sql_app && ./venv/bin/python main.py\n"
    )
    vim.fn.chansend(job_id, cmd)
  else
    print("No se pudo abrir terminal")
  end
end

-- Preparar buffer maestro
local function bufer_master()
    -- Sobrescribir bufer.sql con bufer_two.sql
  vim.system({ "cp", base .. "/bufer_two.sql", base .. "/bufer.sql" })

  -- Concatenar bufer_tres.sql al final de bufer.sql
  vim.system({ "sh", "-c", "cat " .. base .. "/bufer_tres.sql >> " .. base .. "/bufer.sql" })

end

function Set_bufer_tres()
  local clipboard = vim.fn.getreg('+')  -- contenido del portapapeles
  local file = base .. "/bufer_tres.sql"

  -- Escribir el contenido del portapapeles en el archivo
  local f = io.open(file, "w")
  if f then
    f:write(clipboard)
    f:close()
  else
    print("Error: no se pudo abrir el archivo")
  end
end


-- Keymaps
function Set_bufer_master()
  Set_bufer_tres()
  bufer_master()
  sql_consulta()
end 

function Set_bufer_master_pyqt()
  Set_bufer_tres()
  bufer_master()
  sql_consulta_pyqt()
end

vim.api.nvim_set_keymap('v', 'tl', 'ma"+y<CR>`a:lua Set_bufer_master()<CR><Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'tp', 'ma"+y<CR>`a:lua Set_bufer_master_pyqt()<CR><Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'tg', 'ma"+y<CR>`a:lua Set_bufer_two()<CR><Esc>', { noremap = true, silent = true })



function Set_bufer_two()
  local clipboard = vim.fn.getreg('+')  -- contenido del portapapeles
  local file = base .. "/bufer_two.sql"

  -- Escribir el contenido del portapapeles en el archivo
  local f = io.open(file, "w")
  if f then
    f:write(clipboard)
    f:close()
  else
    print("Error: no se pudo abrir el archivo")
  end
end

