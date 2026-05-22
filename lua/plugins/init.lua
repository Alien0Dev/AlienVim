return {
  {
  "jwalton512/vim-blade",
  ft = { "blade", "php", "html" },
  },
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },
  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      dashboard.section.header.val =  {
        [[                      █████████████████╗                      ]],
        [[                  █████████████████████████╗                 ]],
        [[                ███████               ███████║               ]],
        [[              ██████     ████   ████╗   ██████╗             ]],
        [[             ██████     ██████ ██████║   ██████║            ]],
        [[            ██████      ██████ ██████║     ██████║           ]],
        [[            ██████      ██████ ██████║     ██████║           ]],
        [[            ██████      ██████ ██████║     ██████║           ]],
        [[             ██████     ██████ ██████║    ██████║            ]],
        [[              ██████     ████   ████╔╝   ██████╔╝            ]],
        [[                ███████         ╚═══╝ ███████╔╝               ]],
        [[                  ███████           ███████╔╝                ]],
        [[                    ███████       ███████╔═╝                 ]],
        [[                     ██████       ██████╔╝                    ]],
        [[                      ██████     ██████╔╝                     ]],
        [[                        █████   █████╔╝                      ]],
        [[                         ███████████╔╝                       ]],
        [[                          █████████╔╝                        ]],
        [[                          ╚════════╝                        ]],
         [[                                                            ]],
        [[ █████╗ ██╗     ██╗███████╗███╗   ██╗██╗   ██║██╗███╗   ███╗ ]],
        [[██╔══██╗██║     ██║██╔════╝████╗  ██║██║   ██║██║████╗ ████║ ]],
        [[███████║██║     ██║█████╗  ██╔██╗ ██║██║   ██║██║██╔████╔╝██║ ]],
        [[██╔══██║██║     ██║██╔══╝  ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║ ]],
        [[██║  ██║███████╗██║███████╗██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║ ]],
        [[╚═╝  ╚═╝╚══════╝╚═╝╚══════╝╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝ ]],
      }     
      dashboard.section.header.opts.hl = "Function"


      -- 1. Creamos un color personalizado (puedes cambiar el código HEX del 'fg')
      vim.api.nvim_set_hl(0, "AlienDashboardColor", { fg = "#78C458", bold = true }) -- Verde neón

      -- 2. Vinculamos tu arte ASCII al nuevo grupo de color
      dashboard.section.header.opts.hl = "AlienDashboardColor"


      dashboard.section.buttons.val = {
        dashboard.button("e", "  Nuevo archivo", ":ene <BAR> startinsert<CR>"),
        dashboard.button("f", "󰱼  Buscar archivos", ":Telescope find_files<CR>"),
        dashboard.button("r", "  Recientes", ":Telescope oldfiles<CR>"),
        dashboard.button("q", "  Salir", ":qa<CR>"),
      }

      dashboard.section.footer.val = "Debian + Neovim"

      alpha.setup(dashboard.opts)
    end
  },

  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require("cmp")

      opts.mapping = vim.tbl_extend("force", opts.mapping, {
        ["<CR>"] = function(fallback)
          fallback() -- Enter normal
        end,

        ["<C-Space>"] = cmp.mapping.confirm({
          select = true,
          behavior = cmp.ConfirmBehavior.Replace,
        }),
      })

      return opts
    end,
  },
  {
    "akinsho/toggleterm.nvim",
    enabled = false,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      on_attach = function(bufnr)
        local api = require "nvim-tree.api"

        api.config.mappings.default_on_attach(bufnr)

        local opts = { buffer = bufnr, noremap = true, silent = true, nowait = true, desc = "Open" }
        vim.keymap.set("n", "l", api.node.open.edit, opts)
        vim.keymap.set("n", " ", api.node.open.edit, opts)
      end,
      actions = {
        open_file = {
          quit_on_open = true,
        },
      },
    },
  },

  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
