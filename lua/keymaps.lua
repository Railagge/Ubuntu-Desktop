-- Explorer
vim.keymap.set("n", "\\e", ":NvimTreeToggle<CR>", { desc = "Toggle Explorer" })
-- Project Picker
vim.keymap.set("n", "\\p", ":Telescope projects<CR>", { desc = "Projects" })
-- Find File
vim.keymap.set("n", "\\f", ":Telescope find_files<CR>", { desc = "Find File" })
-- Recent Files
vim.keymap.set("n", "\\r", ":Telescope oldfiles<CR>", { desc = "Recent Files" })
-- New File
vim.keymap.set("n", "\\n", ":ene<CR>", { desc = "New File" })

