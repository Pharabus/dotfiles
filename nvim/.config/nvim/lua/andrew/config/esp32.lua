require("snacks").setup({})
require("esp32").setup()

vim.lsp.config("clangd", require("esp32").lsp_config())
vim.lsp.enable("clangd")

vim.keymap.set("n", "<leader>Rb", require("esp32").build, {
    desc = "ESP32: Build",
})

vim.keymap.set("n", "<leader>Rf", function()
    require("esp32").pick("flash")
end, {
    desc = "ESP32: Pick & Flash",
})
