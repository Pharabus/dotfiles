-- GitHub from inside nvim. Uses the gh CLI for auth.
-- For GitHub Enterprise, log in with `gh auth login --hostname <host>` and set GH_HOST for the repo
-- (for example in ~/.zshrc.local or with direnv).
require("octo").setup({
    picker = "telescope",
})

vim.keymap.set("n", "<leader>Gl", "<cmd>Octo pr list<CR>", { desc = "PR list" })
vim.keymap.set("n", "<leader>Gp", "<cmd>Octo pr<CR>", { desc = "PR for this branch" })
vim.keymap.set("n", "<leader>Gr", "<cmd>Octo review start<CR>", { desc = "Start PR review" })
vim.keymap.set("n", "<leader>Gc", "<cmd>Octo pr checks<CR>", { desc = "PR checks" })
vim.keymap.set("n", "<leader>Gi", "<cmd>Octo issue list<CR>", { desc = "Issue list" })
