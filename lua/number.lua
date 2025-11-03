
_G.input_activo = false

function _G.toggle_input_relativo()
    local buf = vim.api.nvim_get_current_buf()
    local keys = { m= "1", n= "2", b= "3", u= "4", p= "5", o= "6", k= "7", j= "8", g= "9", l= "0" }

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
