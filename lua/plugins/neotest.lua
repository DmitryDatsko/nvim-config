vim.pack.add({
	{ src = "https://github.com/nvim-neotest/neotest", version = vim.version.range("5.x") },
})

require("neotest").setup({
	adapters = { require("rustaceanvim.neotest") },
	output = { open_on_run = false },
})

vim.keymap.set("n", "<leader>ts", "<cmd>Neotest summary toggle<CR>", { desc = "Toggle test sidebar" })
vim.keymap.set("n", "<leader>tc", function()
	local run = require("neotest").run
	if not run.get_last_run() then
		vim.notify("No test run to cancel")
		return
	end
	run.stop({ interactive = true })
end, { desc = "Cancel running test" })
require("which-key").add({ { "<leader>t", group = "Tests" } })
