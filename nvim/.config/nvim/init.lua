require("andrew")

-- Godot: expose an nvim server socket so Godot can open files in this instance.
-- The project root is the cwd or its parent (the dir containing project.godot).
local cwd = vim.fn.getcwd()
for _, root in ipairs({ cwd, vim.fs.dirname(cwd) }) do
    if vim.uv.fs_stat(root .. '/project.godot') then
        local pipe = root .. '/server.pipe'
        if not vim.uv.fs_stat(pipe) then
            vim.fn.serverstart(pipe)
        end
        break
    end
end
