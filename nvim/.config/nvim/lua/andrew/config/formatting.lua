local conform = require("conform")
conform.setup({
    formatters_by_ft = {
        lua = { "stylua" },
        cs = { "csharpier" },
        json = { "jq" },
        python = { "ruff_fix", "ruff_format" },
        -- prettier only runs in projects that have their own prettier config (see `formatters`),
        -- and the language server never formats these, so a project's style is never overridden.
        javascript = { "prettier", lsp_format = "never" },
        javascriptreact = { "prettier", lsp_format = "never" },
        typescript = { "prettier", lsp_format = "never" },
        typescriptreact = { "prettier", lsp_format = "never" },
    },
    formatters = {
        prettier = { require_cwd = true },
    },
    -- Use the language server when no formatter is configured. A filetype can opt out with its own
    -- `lsp_format`, as the JavaScript and TypeScript entries above do.
    default_format_opts = {
        lsp_format = "fallback",
    },
    -- Razor formats through the Roslyn language server, which cannot answer a formatting request made
    -- from inside BufWritePre (it times out), so Razor is formatted after the save instead.
    format_on_save = function(bufnr)
        if vim.bo[bufnr].filetype == "razor" then
            return nil
        end
        return { timeout_ms = 500 }
    end,
    format_after_save = function(bufnr)
        if vim.bo[bufnr].filetype ~= "razor" then
            return nil
        end
        return { lsp_format = "fallback" }
    end,
})
