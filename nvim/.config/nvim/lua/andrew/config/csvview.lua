require("csvview").setup({
    parser = { comments = { "#", "//" } },
    view = { display_mode = "border" },
})

vim.keymap.set("n", "<leader>tc", "<cmd>CsvViewToggle<CR>", { desc = "Toggle CSV table view" })
