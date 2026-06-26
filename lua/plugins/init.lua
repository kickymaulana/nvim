return {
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
    "akinsho/toggleterm.nvim",
    config = true
  },

  -- test new blink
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

  {
    "akinsho/toggleterm.nvim",
    version = "*",
    -- Menyuruh NvChad mendaftarkan perintah ini secara global sejak awal Neovim dibuka
    cmd = { "ToggleTerm", "ToggleTermToggleAll" }, 
    config = true,
  },

  {
    "shellRaining/hlchunk.nvim",
    event = "VeryLazy", -- Memastikan Neovim & Treesitter sudah siap sepenuhnya
    opts = {
      chunk = {
        enable = true,
        use_treesitter = true, 
        chars = {
          horizontal_line = "─",
          vertical_line = "│",
          left_top = "╭",
          left_bottom = "╰", 
        },
        style = {
          { fg = "#E06C75" }, 
        },
      },
      indent = {
        enable = true, 
        chars = { "│" }, 
        style = {
          { fg = "#2e3440" }, -- Pastikan warna ini tidak terlalu gelap di temamu
        },
      },
      blank = {
        enable = true, 
      }
    }
  },



  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "LspAttach", -- Plugin hanya di-load saat LSP aktif mendeteksi file
    priority = 1000,     -- Memastikan plugin ini di-load lebih awal setelah LSP aktif
    config = function()
      -- 1. WAJIB: Matikan virtual text bawaan Neovim agar tidak tumpang tindih
      vim.diagnostic.config({
        virtual_text = false,
      })

      -- 2. Jalankan setup tiny-inline-diagnostic
      require("tiny-inline-diagnostic").setup({
        -- Kamu bisa membiarkan tabel ini kosong jika ingin menggunakan style default.
        -- Namun, konfigurasi di bawah ini adalah rekomendasi yang sangat rapi:
        preset = "modern", -- Pilihan gaya tampilan: "modern", "classic", atau "minimal"
        hi_groups = {
          error = "DiagnosticError",
          warn = "DiagnosticWarn",
          info = "DiagnosticInfo",
          hint = "DiagnosticHint",
        },
        options = {
          -- Menampilkan tanda panah penunjuk (guide) dari posisi error ke teks diagnostic
          show_source = true, -- Menampilkan asal error (misal: dari Pyright, Lua_ls)
          use_icons_from_diagnostic = true, -- Menggunakan icon bawaan NvChad kamu
          add_message_area = true, -- Memberikan space kosong tipis agar teks nyaman dibaca
        }
      })
    end,
  },

}

