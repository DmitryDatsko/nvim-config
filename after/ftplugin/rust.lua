vim.keymap.set("n", "<leader>tn", "<cmd>Neotest run<CR>", { buffer = true, desc = "Run nearest test" })
vim.keymap.set("n", "<leader>ta", function()
	local crate = vim.fs.root(0, "Cargo.toml")
	if not crate then
		vim.notify("No Cargo.toml found for this buffer", vim.log.levels.WARN)
		return
	end
	require("neotest").run.run({ crate, concurrent = false })
end, { buffer = true, desc = "Run crate tests" })
