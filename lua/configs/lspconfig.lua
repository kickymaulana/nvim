require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "pylsp", "vue_ls", "ts_ls" }
vim.lsp.enable(servers)

vim.lsp.config('pylsp', {
  settings = {
    pylsp = {
      plugins = {
        pycodestyle = {
          ignore = {'W391'},
          maxLineLength = 100
        }
      }
    }
  }
})


-- Tweak khusus untuk ts_ls agar mendukung Hybrid Mode Vue 3
vim.lsp.config('ts_ls', {
  init_options = {
    plugins = {
      {
        name = "@vue/typescript-plugin",
        -- Path ini mengarah ke lokasi vue-language-server yang diinstal lewat Mason (bawaan NvChad)
        location = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
        languages = { "vue" },
      },
    },
  },
  -- Beritahu ts_ls untuk mau berjalan di file ber-ekstensi .vue
  filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
})
