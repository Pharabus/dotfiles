-- Roslyn reports each Razor diagnostic once per diagnostic namespace (enc, syntax, NonLocal, ...).
-- After each pull-diagnostic response, collapse identical diagnostics across the roslyn namespaces
-- of a razor buffer so each one shows once. Lowest namespace id wins.
local M = {}

local function key(d)
    return table.concat({ d.lnum, d.col, d.end_lnum or "", d.end_col or "", d.severity or "", tostring(d.code), d.message }, "\0")
end

local function roslyn_namespaces()
    local ids = {}
    for id, ns in pairs(vim.diagnostic.get_namespaces()) do
        if ns.name:find("^nvim%.lsp%.roslyn%.") then ids[#ids + 1] = id end
    end
    table.sort(ids)
    return ids
end

function M.dedupe(bufnr)
    local seen = {}
    for _, id in ipairs(roslyn_namespaces()) do
        local all = vim.diagnostic.get(bufnr, { namespace = id })
        local keep, added = {}, {}
        for _, d in ipairs(all) do
            local k = key(d)
            if not seen[k] then
                keep[#keep + 1] = d
                added[#added + 1] = k
            end
        end
        for _, k in ipairs(added) do seen[k] = true end
        if #keep < #all then vim.diagnostic.set(id, bufnr, keep) end
    end
end

function M.setup()
    local default = vim.lsp.diagnostic.on_diagnostic
    vim.lsp.config("roslyn", {
        handlers = {
            ["textDocument/diagnostic"] = function(err, result, ctx, config)
                default(err, result, ctx, config)
                local bufnr = ctx.bufnr
                if bufnr and vim.api.nvim_buf_is_valid(bufnr) and vim.bo[bufnr].filetype == "razor" then
                    M.dedupe(bufnr)
                end
            end,
        },
    })
end

return M
