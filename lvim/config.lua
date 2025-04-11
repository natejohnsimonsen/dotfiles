lvim.plugins = {
  {
    "towolf/vim-helm",
    ft = 'helm'
  },
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({})
    end
  },
  {
    'projekt0n/github-nvim-theme',
    name = 'github-theme'
  },
}

vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.wo.relativenumber = true
lvim.format_on_save.enabled = true
lvim.colorscheme = "github_dark"
vim.opt.clipboard = ""
vim.opt.mouse = ""

-- for a transparent bg
lvim.transparent_window = true
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  command = [[
    highlight TelescopeNormal guibg=none
    highlight TelescopeBorder guibg=none
    highlight TelescopePromptNormal guibg=none
    highlight TelescopeResultsNormal guibg=none
    highlight TelescopePreviewNormal guibg=none
  ]]
})

lvim.builtin.telescope.defaults = {
  display_type = "full",
  shorten_path = false,
}

-- setup helm
local lspconfig = require('lspconfig')
lspconfig.helm_ls.setup {
  settings = {
    ['helm-ls'] = {
      yamlls = {
        path = "yaml-language-server",
        diagnosticsLimit = 0,
      }
    }
  }
}
lspconfig.yamlls.setup {}
