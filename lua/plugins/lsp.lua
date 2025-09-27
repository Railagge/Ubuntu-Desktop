return	{
	"neovim/nvim-lspconfig",
	config = function()

	vim.lsp.config["lua_ls"] = {
	settings = {
	lua = {
	diagnostics = {
	globals = {"vim"},
	},
	},
	},
	},

	vim.lsp.enable("lua_ls")
	end,
}


