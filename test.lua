-- test.lua: LSP mapping + attach diagnostics

print("=== LSP DEBUG START ===")

-- 1. Check active clients
local clients = vim.lsp.get_clients({ bufnr = 0 })

print("Active LSP clients:", #clients)
for _, c in ipairs(clients) do
    print(" -", c.name)
end

-- 2. Check if LspAttach already happened
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        print("LSP ATTACHED:", client and client.name or "unknown")

        -- 3. Check if mappings exist in this buffer
        local buf = args.buf

        local keys = vim.api.nvim_buf_get_keymap(buf, "n")

        local targets = { gd = true, gi = true, gr = true }

        print("Checking LSP mappings:")
        for _, m in ipairs(keys) do
            if targets[m.lhs] then
                print(" ✔", m.lhs, "->", m.rhs)
            end
        end

        -- 4. Explicit check for gi
        local gi = vim.fn.maparg("gi", "n", false, true)
        print("gi mapping raw:", vim.inspect(gi))
    end,
})

-- 5. Immediate snapshot of mappings (in case LSP already attached)
vim.schedule(function()
    print("=== SNAPSHOT CHECK ===")

    local gi = vim.fn.maparg("gi", "n", false, true)
    if vim.tbl_isempty(gi) then
        print("gi: NOT MAPPED")
    else
        print("gi: MAPPED →", gi.rhs or gi.callback)
    end

    local gd = vim.fn.maparg("gd", "n", false, true)
    if vim.tbl_isempty(gd) then
        print("gd: NOT MAPPED")
    else
        print("gd: MAPPED →", gd.rhs or gd.callback)
    end
end)

print("=== LOADED TEST SCRIPT ===")
