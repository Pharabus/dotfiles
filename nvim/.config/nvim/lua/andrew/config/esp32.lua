-- idf.py defaults to 460800 baud, which fails on this CP2102 board
-- ("Failed to start stub flasher"). Inherited by the plugin's terminal.
vim.env.ESPBAUD = "115200"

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
