return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("nvim-tree").setup {
      actions = {
        open_file = {
          quit_on_open = true, -- auto close tree kalau buka file
        },
      },
      view = {
        width = 35,
        side = "left",
      },
      on_attach = function(bufnr)
        local api = require("nvim-tree.api")

        local function opts(desc)
          return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
        end

        -- Mirip VSCode Explorer
        vim.keymap.set("n", "<CR>", api.node.open.edit, opts("Open File"))     -- Enter = open
        vim.keymap.set("n", "o", api.node.open.edit, opts("Open File"))       -- o = open
        vim.keymap.set("n", "v", api.node.open.vertical, opts("Open Vertical Split"))
        vim.keymap.set("n", "s", api.node.open.horizontal, opts("Open Horizontal Split"))

        vim.keymap.set("n", "r", api.fs.rename, opts("Rename"))               -- r = rename
        vim.keymap.set("n", "a", api.fs.create, opts("New File/Dir"))         -- a = new file/folder
        vim.keymap.set("n", "d", api.fs.remove, opts("Delete"))               -- d = delete
        vim.keymap.set("n", "x", api.fs.cut, opts("Cut"))                     -- x = cut
        vim.keymap.set("n", "c", api.fs.copy.node, opts("Copy"))              -- c = copy
        vim.keymap.set("n", "p", api.fs.paste, opts("Paste"))                 -- p = paste

        vim.keymap.set("n", "yy", api.fs.copy.filename, opts("Copy Name"))    -- yy = copy filename
        vim.keymap.set("n", "yf", api.fs.copy.relative_path, opts("Copy Path")) -- yf = copy relative path
        vim.keymap.set("n", "ya", api.fs.copy.absolute_path, opts("Copy Abs Path"))

        vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close Dir")) -- h = close dir
        vim.keymap.set("n", "l", api.node.open.edit, opts("Open File/Dir"))         -- l = open dir/file

        vim.keymap.set("n", "<Tab>", api.node.open.preview, opts("Preview File"))  -- tab = preview file
        vim.keymap.set("n", "R", api.tree.reload, opts("Refresh"))                 -- R = refresh tree
      end,
    }

    -- Global toggle (biar gampang buka/close explorer)
    vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })
  end,
}

