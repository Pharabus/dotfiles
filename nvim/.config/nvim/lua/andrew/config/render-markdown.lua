require("render-markdown").setup({
    -- tables are rendered by markdown-table-wrap so wide tables wrap correctly
    pipe_table = { enabled = false },
})
