
vim.opt.foldmethod = 'indent'
vim.opt.fillchars = "fold: "
vim.opt.foldtext = "getline(v:foldstart)"
--vim.api.nvim_set_hl(0, "Folded", { fg = "#a83250", bg = "#a83250", italic = true })
vim.opt.wrap = false
vim.g.loaded_matchparen = 1
local indent_cache = ""
function CaptureIndent()
  local line = vim.api.nvim_get_current_line()
  indent_cache = line:match("^%s*") or ""
  print("Indentation captured")
end

-- Aplica la indentación capturada a la línea actual
function ApplyIndent()
  local line = vim.api.nvim_get_current_line()
  local new_line = indent_cache .. line:gsub("^%s*", "")
  vim.api.nvim_set_current_line(new_line)
  print("Indentation applied")
end

vim.api.nvim_set_keymap('v', 'q', 'ma"+y<CR>`a', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<Space>', 'v', { noremap = true, silent = true })
vim.keymap.set('n', 'ti', ':Neotree toggle<CR>', { noremap = true, silent = true })

vim.opt.expandtab = true          -- Convertir las pestañas en espacios
vim.opt.shiftwidth = 4            -- El tamaño de la indentación
vim.opt.softtabstop = 4           -- Tabulación suave (en modo de inserción)
vim.opt.tabstop = 4               -- El tamaño real de un tabulador
-- Mapeos en modo visual para mover las líneas seleccionadas
vim.api.nvim_set_keymap('n', 'tg', ':tabnew<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'tu', ':Ex<CR>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', 'c', ':tabnext<CR>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', 'f', ':q!<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 's', ':w!<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'd', 'u', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'a', '<C-r>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'e', '"+d', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'r', '"+dd', { noremap = true, silent = true })

vim.api.nvim_set_keymap('n',';', 'a', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i',';', '<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v',';', '<Esc>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('i',"<Tab><BackSpace>", '<Right><Esc>:lua CaptureIndent()<CR>i<CR><Esc>:lua ApplyIndent()<CR><Up>o', { noremap = true, silent = true })

vim.keymap.set("n", "it", "viw", { noremap = true, silent = true })
vim.keymap.set("n", "<BackSpace>", ":call append(line('.'), repeat(' ', indent('.')))<CR>j", { noremap = true, silent = true })
vim.api.nvim_set_keymap('v',"<BackSpace>", '<Del>h', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','o', 'b', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','p', 'e', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','p', 'e', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','o', 'b', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','ip', '$', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','io', '0i', { noremap = true, silent = true })

vim.api.nvim_set_keymap('v','ip', '$', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','io', '^', { noremap = true, silent = true })

vim.api.nvim_set_keymap('i','<Tab>d', '=', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>u', '``<Left>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('i','<Tab>s', '.', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>a', ':', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>q', ',', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>w', ';', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>e', '_', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>z', '-', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>x', '/', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>c', '<', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>f', '>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>v', '|', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>t', '?', { noremap = true, silent = true })

vim.api.nvim_set_keymap('i','<Tab>p', '()<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>o', '{}<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>i', '[]<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>l', '""<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>k', "''<Left>", { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>j', '+', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>n', '*', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>m', '!', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>b', '#', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>h', '%', { noremap = true, silent= true })
vim.api.nvim_set_keymap('i','<Tab>y', '\\', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab><Space>','@', { noremap = true, silent = true })


vim.api.nvim_set_keymap('n', 'tp', '<C-w>h', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'tl', '<C-w>l', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'to', 'ggVG', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'b', 'za', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'tb', 'zR', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'tn', 'zM', { noremap = true, silent = true })



-- Lista de letras mayúsculas (A-Z)
for i = string.byte("A"), string.byte("Z") do
  local key = string.char(i)
  vim.keymap.set("n", key, "<Nop>", { noremap = true, silent = true })
end

vim.keymap.set("v", "<Tab>", ">gv", { noremap = true, silent = true })
vim.keymap.set("v", "<Space>", "<gv", { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'tj', 'G', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'tk', 'gg', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'z', '<C-f>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'x', '<C-b>', { noremap = true, silent = true })


vim.keymap.set('n', 'tv', function()
  local current_file = vim.fn.expand('%:p') -- ruta completa del archivo actual
  if current_file == '' then
    current_file = vim.fn.getcwd()
  end
  local parent_dir = vim.fn.fnamemodify(current_file, ':h:h') -- un nivel arriba
  vim.cmd('Neotree reveal dir=' .. parent_dir)
end, { desc = 'Abrir Neo-tree un nivel arriba', silent = true })


-- Función: alterna entre minúsculas, MAYÚSCULAS y Capitalizada
function _G.ToggleCase()
  -- Obtiene la palabra bajo el cursor
  local word = vim.fn.expand("<cword>")
  if word == "" then return end

  local new_word

  -- Detecta el estado actual y cambia
  if word:match("^%l+$") then
    -- Todo minúscula → MAYÚSCULA
    new_word = string.upper(word)
  elseif word:match("^%u+$") then
    -- Todo MAYÚSCULA → Capitalizada
    new_word = word:lower()
    new_word = new_word:sub(1,1):upper() .. new_word:sub(2)
  else
    -- Capitalizada o mixta → minúscula
    new_word = word:lower()
  end

  -- Reemplaza la palabra bajo el cursor
  vim.cmd('normal! ciw' .. new_word)
end

-- Asigna el atajo solo para modo normal (Shift + F3)
vim.keymap.set('n', 'te', ToggleCase, { noremap = true, silent = true })
