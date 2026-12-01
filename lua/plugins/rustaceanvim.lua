vim.g.rustaceanvim = {
	tools = { enable_clippy = false, enable_nextest = false },
	dap = { autoload_configurations = false },
}

vim.pack.add({
	{ src = "https://github.com/mrcjkb/rustaceanvim", version = vim.version.range("9.x") },
})
