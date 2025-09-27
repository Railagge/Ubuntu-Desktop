return {
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = false,
  priority = 1000,
  config = function()
    require("catppuccin").setup({
      flavour = "mocha", -- bisa: latte, frappe, macchiato, mocha
      transparent_background = true, -- 🔥 ini bikin background nvim transparan
      integrations = {
        nvimtree = true,
        telescope = true,
        treesitter = true,
        lsp_saga = true,
        cmp = true,
        gitsigns = true,
      },
    })

    -- apply langsung
    vim.cmd.colorscheme("catppuccin")
  end,
}

