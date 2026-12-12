-- Merge-base of HEAD and the remote default branch, so hunks show everything changed on this branch.
local function branch_base()
    local ref = vim.trim(vim.fn.system({ "git", "symbolic-ref", "--short", "refs/remotes/origin/HEAD" }))
    if vim.v.shell_error ~= 0 or ref == "" then
        ref = "origin/main"
    end
    local base = vim.trim(vim.fn.system({ "git", "merge-base", "HEAD", ref }))
    if vim.v.shell_error ~= 0 or base == "" then
        vim.notify("No merge-base with " .. ref, vim.log.levels.WARN)
        return nil
    end
    return base
end

require('gitsigns').setup({
    on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local opts = { buffer = bufnr }

        vim.keymap.set('n', ']h', gs.next_hunk, opts)
        vim.keymap.set('n', '[h', gs.prev_hunk, opts)
        vim.keymap.set('n', '<leader>hs', gs.stage_hunk, opts)
        vim.keymap.set('n', '<leader>hr', gs.reset_hunk, opts)
        vim.keymap.set('v', '<leader>hs', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, opts)
        vim.keymap.set('v', '<leader>hr', function() gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, opts)
        vim.keymap.set('n', '<leader>hS', gs.stage_buffer, opts)
        vim.keymap.set('n', '<leader>hu', gs.undo_stage_hunk, opts)
        vim.keymap.set('n', '<leader>hp', gs.preview_hunk, opts)
        vim.keymap.set('n', '<leader>hb', function() gs.blame_line({ full = true }) end, opts)
        vim.keymap.set('n', '<leader>gb', gs.blame, opts)
        vim.keymap.set('n', '<leader>tb', gs.toggle_current_line_blame, opts)
        vim.keymap.set('n', '<leader>hd', gs.diffthis, opts)
        vim.keymap.set('n', '<leader>hB', function()
            local base = branch_base()
            if base then gs.change_base(base, true) end
        end, opts)
        vim.keymap.set('n', '<leader>hR', function() gs.reset_base(true) end, opts)
        vim.keymap.set('n', '<leader>hq', function() gs.setqflist('all') end, opts)
    end,
})
