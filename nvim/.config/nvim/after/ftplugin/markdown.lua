-- Prose settings for markdown: soft wrap at word boundaries, keeping the indent of wrapped lines.
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.colorcolumn = ""

-- British English spelling. Treesitter limits checking to prose, so code blocks are skipped.
vim.opt_local.spell = true
vim.opt_local.spelllang = "en_gb"

-- Move by screen line, not file line, so j/k work on wrapped paragraphs.
local opts = { buffer = true }
vim.keymap.set({ "n", "v" }, "j", "gj", opts)
vim.keymap.set({ "n", "v" }, "k", "gk", opts)
