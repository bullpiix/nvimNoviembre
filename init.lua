-- Estilo y tema
vim.o.background = "light"
vim.cmd.colorscheme("retrobox")

-- Fuente para Neovide (condicional)
if vim.g.neovide then
  vim.o.guifont = "DejaVu Sans Mono:h24"
end

-- Carga de módulos personalizados (asegúrate de que existan en lua/)
require('uimenu')
require('manuel')
require('number')
require('lua_setup')
require('autocompletado')
require('cmd_nvim')
require('git_master')
require('relative_number')


-- Configuración de plugins con packer
require('packer').startup(function(use)
  use 'wbthomason/packer.nvim'     -- Packer se gestiona a sí mismo

  -- Árbol de sintaxis con Tree-sitter
  use {
    'nvim-treesitter/nvim-treesitter',
    run = ':TSUpdate',
    config = function()
      require('nvim-treesitter.configs').setup {
        ensure_installed = { "python","java" ,"css", "html","javascript"},
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
      }
    end
  }
  -- Autocompletado
  use 'hrsh7th/nvim-cmp'
  use 'hrsh7th/cmp-buffer'

  -- Indentación visual
  use {
    "lukas-reineke/indent-blankline.nvim",
    config = function()
      require("ibl").setup({
        indent = { char = "│" },
        scope = { enabled = false },
        exclude = {
          filetypes = { "help", "terminal", "dashboard", "lazy" },
        },
      })
    end
  }

  -- FZF con Lua
  use {
    "ibhagwan/fzf-lua",
    requires = { "nvim-tree/nvim-web-devicons" }
  }
  -- Explorador de archivos
  use {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        filesystem = {
          window = {
            mappings = {
              ["o"] = "open",
            }
          }
        }
      })
    end
  }
end)

