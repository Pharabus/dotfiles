local ts = require("nvim-treesitter")
ts.setup({})

-- The rewritten nvim-treesitter ignores `ensure_installed` and `auto_install`, so install the parsers
-- explicitly. Parsers are built with the `tree-sitter` CLI, so install that first (pacman or brew
-- `tree-sitter-cli`). Already installed parsers are skipped, so this is cheap on later starts.
local wanted = {
    "vimdoc", "javascript", "typescript", "tsx", "c", "lua", "rust",
    "jsdoc", "bash", "c_sharp", "razor", "html", "toml", "python",
    "go", "json", "yaml", "markdown", "markdown_inline",
    "query", "gitcommit", "diff", "css", "dockerfile",
}

local installed = ts.get_installed("parsers")
local missing = vim.tbl_filter(function(lang)
    return not vim.tbl_contains(installed, lang)
end, wanted)

if #missing > 0 then
    if vim.fn.executable("tree-sitter") == 1 then
        ts.install(missing)
    else
        vim.notify_once(
            "tree-sitter CLI not found, so these parsers cannot be installed: " .. table.concat(missing, ", "),
            vim.log.levels.WARN,
            { title = "treesitter" }
        )
    end
end

vim.treesitter.language.register("templ", "templ")

-- Plain text has no parser, so trouble.nvim warns "parser missing `text`" when it shows items from
-- .txt files. Map it to an installed parser instead (trouble only uses it to colour result lines).
vim.treesitter.language.register("markdown_inline", "text")

-- The new nvim-treesitter no longer enables highlighting/folding/indent
-- via setup(), so start it manually for any buffer with an installed parser.
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        -- Leave plain text buffers alone, they are not markdown.
        if args.match == "text" then
            return
        end
        pcall(vim.treesitter.start)
    end,
})

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = false
