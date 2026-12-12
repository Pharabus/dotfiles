local dap = require "dap"
local ui = require "dapui"

require("dapui").setup()
require("dap-go").setup()
require("nvim-dap-virtual-text").setup()

require("mason-nvim-dap").setup({
    ensure_installed = { "python", "codelldb", "js" },
    automatic_installation = true,
})
require("dap-python").setup(vim.fn.expand("~/.local/share/nvim/mason/packages/debugpy/venv/bin/python"))

require('dap-cs').setup({
    dap_configurations = {
        {
            type = "coreclr",
            name = "Attach remote",
            mode = "remote",
            request = "attach",
        },
    },
    netcoredbg = {
        path = vim.fn.stdpath("data") .. "/mason/packages/netcoredbg/netcoredbg"
    }
})

vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint)
vim.keymap.set("n", "<leader>B", dap.run_to_cursor)

vim.keymap.set("n", "<leader>?", function()
    require("dapui").eval(nil, { enter = true })
end)

vim.keymap.set("n", "<F1>", dap.continue)
vim.keymap.set("n", "<F2>", dap.step_into)
vim.keymap.set("n", "<F3>", dap.step_over)
vim.keymap.set("n", "<F4>", dap.step_out)
vim.keymap.set("n", "<F5>", dap.step_back)
vim.keymap.set("n", "<F12>", dap.restart)

-- Rust: codelldb. Builds with cargo and debugs the resulting binary.
local mason_path = vim.fn.stdpath("data") .. "/mason"

dap.adapters.codelldb = {
    type = "server",
    port = "${port}",
    executable = {
        command = mason_path .. "/bin/codelldb",
        args = { "--port", "${port}" },
    },
}

local function cargo_program()
    vim.notify("cargo build ...")
    local res = vim.system({ "cargo", "build", "--message-format=json" }, { text = true }):wait()
    if res.code ~= 0 then
        vim.notify("cargo build failed", vim.log.levels.ERROR)
        return dap.ABORT
    end
    local bins = {}
    for line in res.stdout:gmatch("[^\n]+") do
        local ok, msg = pcall(vim.json.decode, line)
        if ok and msg.reason == "compiler-artifact" and msg.executable and msg.executable ~= vim.NIL
            and vim.tbl_contains(msg.target.kind, "bin") then
            table.insert(bins, msg.executable)
        end
    end
    if #bins == 0 then
        vim.notify("cargo built no binary", vim.log.levels.ERROR)
        return dap.ABORT
    elseif #bins == 1 then
        return bins[1]
    end
    local choices = { "Select binary:" }
    for i, bin in ipairs(bins) do
        choices[#choices + 1] = i .. ". " .. vim.fn.fnamemodify(bin, ":t")
    end
    local pick = vim.fn.inputlist(choices)
    return bins[pick] or dap.ABORT
end

dap.configurations.rust = {
    {
        name = "Launch (cargo build)",
        type = "codelldb",
        request = "launch",
        program = cargo_program,
        cwd = "${workspaceFolder}",
        args = {},
    },
}

-- JavaScript and TypeScript: Microsoft's js-debug (pwa-node).
dap.adapters["pwa-node"] = {
    type = "server",
    host = "localhost",
    port = "${port}",
    executable = {
        command = "node",
        args = { mason_path .. "/packages/js-debug-adapter/js-debug/src/dapDebugServer.js", "${port}" },
    },
}

-- "Launch file" also runs .ts files directly on a Node that can strip types (22.18 or newer).
local node_configs = {
    {
        name = "Launch file (node)",
        type = "pwa-node",
        request = "launch",
        program = "${file}",
        cwd = "${workspaceFolder}",
        skipFiles = { "<node_internals>/**" },
    },
    {
        name = "Attach to process",
        type = "pwa-node",
        request = "attach",
        processId = require("dap.utils").pick_process,
        cwd = "${workspaceFolder}",
    },
}
for _, ft in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
    dap.configurations[ft] = node_configs
end

dap.listeners.before.attach.dapui_config = function()
    ui.open()
end
dap.listeners.before.launch.dapui_config = function()
    ui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
    ui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
    ui.close()
end
