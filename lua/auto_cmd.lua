function _G.autoCmd1()
    local json_path = "/home/octopus/.config/nvim/lua/data.json"

    -- Leer el contenido del archivo
    local file = io.open(json_path, "r")
    if not file then
      print("No se pudo abrir el archivo: " .. json_path)
      return
    end

    local content = file:read("*a")
    file:close()

    -- Decodificar JSON (usando vim.fn.json_decode)
    local data = vim.fn.json_decode(content)

    -- Imprimir el valor de cmd1
    if data and data.cmd1 then
        local term_buf = vim.api.nvim_create_buf(false, true)
        local term_win = vim.api.nvim_open_win(term_buf, true, {
            relative = "editor",
            width = vim.o.columns,
            height = math.floor(vim.o.lines * 0.4),
            row = vim.o.lines - math.floor(vim.o.lines * 0.4),
            col = 0,
            style = "minimal",
            border = "rounded",
        })

        -- Ejecutar comando en terminal
        vim.fn.termopen(data.cmd1)
        vim.cmd("startinsert")
    
    else
      print("La clave 'cmd1' no existe en el archivo JSON.")
    end
end  
function _G.autoCmd2()
    local json_path = "/home/octopus/.config/nvim/lua/data.json"

    -- Leer el contenido del archivo
    local file = io.open(json_path, "r")
    if not file then
      print("No se pudo abrir el archivo: " .. json_path)
      return
    end

    local content = file:read("*a")
    file:close()

    -- Decodificar JSON (usando vim.fn.json_decode)
    local data = vim.fn.json_decode(content)

    -- Imprimir el valor de cmd1
    if data and data.cmd2 then
        local term_buf = vim.api.nvim_create_buf(false, true)
        local term_win = vim.api.nvim_open_win(term_buf, true, {
            relative = "editor",
            width = vim.o.columns,
            height = math.floor(vim.o.lines * 0.4),
            row = vim.o.lines - math.floor(vim.o.lines * 0.4),
            col = 0,
            style = "minimal",
            border = "rounded",
        })

        -- Ejecutar comando en terminal
        vim.fn.termopen(data.cmd2)
        vim.cmd("startinsert")
    
    else
      print("La clave 'cmd2' no existe en el archivo JSON.")
    end
end
vim.api.nvim_set_keymap("n", "ij", ":lua _G.autoCmd1()<CR>" ,{ noremap = true, silent= true})
vim.api.nvim_set_keymap("n", "ig", ":lua _G.autoCmd2()<CR>" ,{ noremap = true, silent= true})


