return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    -- Custom Header
    dashboard.section.header.val = {
      "----------------------------",
      "      -- Welcome Railagge --",
      "----------------------------",
    }

    -- Custom Buttons (kayak VSCode start)
    dashboard.section.buttons.val = {
      dashboard.button("\\e", "📂 Explorer", ":NvimTreeToggle<CR>"),
      dashboard.button("\\p", "🗂  Projects", ":Telescope projects<CR>"),
      dashboard.button("\\f", "🔍 Find File", ":Telescope find_files<CR>"),
      dashboard.button("\\r", "📄 Recent Files", ":Telescope oldfiles<CR>"),
      dashboard.button("\\n", "📝 New File", ":ene<CR>"),
      dashboard.button("q", "❌ Quit", ":qa<CR>"),
    }

    -- Footer
    dashboard.section.footer.val = "🚀 Happy Coding, Railagge!"

    alpha.setup(dashboard.opts)
  end,
}

