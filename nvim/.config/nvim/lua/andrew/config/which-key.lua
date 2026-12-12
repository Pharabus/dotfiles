local wk = require("which-key")

wk.setup({
    delay = 400,
})

-- Groups and labels for mappings defined elsewhere. A spec without a right-hand side only
-- labels an existing mapping, so each mapping stays defined next to its plugin config.
wk.add({
    { "<leader>p", group = "project / find" },
    { "<leader>g", group = "git" },
    { "<leader>h", group = "hunks" },
    { "<leader>G", group = "GitHub" },
    { "<leader>o", group = "obsidian" },
    { "<leader>v", group = "lsp / view" },
    { "<leader>t", group = "toggle / trouble" },
    { "<leader>R", group = "esp32" },

    -- general
    { "<leader>pv", desc = "File explorer" },
    { "<leader>f", desc = "Format buffer" },
    { "<leader>s", desc = "Replace word under cursor" },
    { "<leader>x", desc = "chmod +x this file" },
    { "<leader>u", desc = "Undo tree" },
    { "<leader>k", desc = "Next location" },
    { "<leader>j", desc = "Previous location" },
    { "<leader>y", desc = "Yank to system clipboard", mode = { "n", "v" } },
    { "<leader>Y", desc = "Yank line to system clipboard" },
    { "<leader>d", desc = "Delete without yanking", mode = { "n", "v" } },
    { "<leader>p", desc = "Paste without overwriting register", mode = "x" },
    { "<C-f>", desc = "Switch tmux project" },
    { "J", desc = "Move selection down", mode = "v" },
    { "K", desc = "Move selection up", mode = "v" },

    -- find
    { "<C-p>", desc = "Git files" },
    { "<leader>pf", desc = "Find files" },
    { "<leader>ps", desc = "Grep (prompt)" },
    { "<leader>pws", desc = "Grep word under cursor" },
    { "<leader>pWs", desc = "Grep WORD under cursor" },
    { "<leader>vh", desc = "Help tags" },

    -- harpoon
    { "<leader>a", desc = "Harpoon: add file" },
    { "<C-e>", desc = "Harpoon: menu" },
    { "<M-h>", desc = "Harpoon: file 1" },
    { "<C-t>", desc = "Harpoon: file 2" },
    { "<C-n>", desc = "Harpoon: file 3" },
    { "<C-s>", desc = "Harpoon: file 4" },
    { "<C-S-P>", desc = "Harpoon: previous" },
    { "<C-S-N>", desc = "Harpoon: next" },

    -- lsp
    { "gd", desc = "Go to definition" },
    { "K", desc = "Hover" },
    { "<leader>vws", desc = "Workspace symbols" },
    { "<leader>vd", desc = "Diagnostic float" },
    { "<leader>vca", desc = "Code action" },
    { "<leader>vrr", desc = "References" },
    { "<leader>vrn", desc = "Rename" },
    { "[d", desc = "Previous diagnostic" },
    { "]d", desc = "Next diagnostic" },
    { "<C-h>", desc = "Signature help", mode = "i" },
    { "<C-s>;", desc = "Next snippet field", mode = { "i", "s" } },
    { "<C-s>,", desc = "Previous snippet field", mode = { "i", "s" } },

    -- git
    { "<leader>gs", desc = "Neogit status" },
    { "<leader>gd", desc = "Diffview: open" },
    { "<leader>gh", desc = "Diffview: file history" },
    { "<leader>gH", desc = "Diffview: repo history" },
    { "<leader>gc", desc = "Diffview: close" },
    { "<leader>gb", desc = "Blame (whole file)" },
    { "]h", desc = "Next hunk" },
    { "[h", desc = "Previous hunk" },
    { "<leader>hs", desc = "Stage hunk", mode = { "n", "v" } },
    { "<leader>hr", desc = "Reset hunk", mode = { "n", "v" } },
    { "<leader>hS", desc = "Stage buffer" },
    { "<leader>hu", desc = "Undo stage hunk" },
    { "<leader>hp", desc = "Preview hunk" },
    { "<leader>hb", desc = "Blame line" },
    { "<leader>hd", desc = "Diff this file" },
    { "<leader>hB", desc = "Hunks vs branch point (merge-base)" },
    { "<leader>hR", desc = "Hunks vs index (reset base)" },
    { "<leader>hq", desc = "All hunks to quickfix" },
    { "<leader>tb", desc = "Toggle line blame" },

    -- trouble
    { "<leader>tt", desc = "Trouble: toggle" },
    { "[t", desc = "Trouble: previous" },
    { "]t", desc = "Trouble: next" },

    -- obsidian
    { "<leader>oo", desc = "Open in Obsidian" },
    { "<leader>on", desc = "New note" },
    { "<leader>os", desc = "Quick switch" },
    { "<leader>of", desc = "Search notes" },
    { "<leader>ob", desc = "Backlinks" },
    { "<leader>ot", desc = "Today's note" },
    { "<leader>ol", desc = "Links" },
    { "<leader>or", desc = "Rename note" },

    -- debugging
    { "<leader>b", desc = "Toggle breakpoint" },
    { "<leader>B", desc = "Debug: run to cursor" },
    { "<leader>?", desc = "Evaluate expression" },
    { "<F1>", desc = "Debug: continue" },
    { "<F2>", desc = "Debug: step into" },
    { "<F3>", desc = "Debug: step over" },
    { "<F4>", desc = "Debug: step out" },
    { "<F5>", desc = "Debug: step back" },
    { "<F12>", desc = "Debug: restart" },
})
