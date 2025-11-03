


local input_var1
local input_win_id


function _G.input_buscador()
    input_var1 = vim.api.nvim_create_buf(false, true)
    
    local width, height = 30, 1
    local row = vim.o.lines - height - 2  -- casi abajo del todo
    local col = 1                         -- parte izquierda   
    
    
    input_win_id = vim.api.nvim_open_win(input_var1, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
    })

    vim.api.nvim_buf_set_option(input_var1, "buftype", "prompt")
    vim.fn.prompt_setprompt(input_var1, "cmd: ")
    vim.cmd("startinsert")

    vim.api.nvim_buf_set_keymap(
        input_var1,
        "i",
        "<CR>",
        [[<C-\><C-n>:lua _G.get_search_line()<CR>]],
        { noremap = true, silent = true }
    )
end

function _G.get_search_line()
    local line = vim.api.nvim_get_current_line()
    local input = line:gsub("^cmd:%s*", "")
    vim.api.nvim_win_close(input_win_id, true)

    -- Ruta del directorio del buffer actual
    local ruta = vim.fn.expand("%:p:h")
    local comando = "cd " .. ruta .. " && " .. input

    -- Crear terminal flotante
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
    vim.fn.termopen(comando)
    vim.cmd("startinsert")
end

vim.api.nvim_set_keymap("n", "tm", ":lua _G.input_buscador()<CR>" ,{ noremap = true, silent= true})


