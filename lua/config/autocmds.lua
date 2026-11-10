local function open_neo_tree()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[buf].filetype == "alpha" then
            pcall(vim.api.nvim_buf_delete, buf, {
                force = true
            })
        end
    end

    vim.schedule(function()
        local ok, neo_tree = pcall(require, "neo-tree.command")
        if ok then
            neo_tree.execute({
                action = "show",
                dir = vim.fn.getcwd()
            })
        end
    end)
end

local last_cwd = vim.fn.getcwd()
local alpha_visible = false
local neo_tree_opened = false

vim.api.nvim_create_autocmd({"DirChanged", "DirChangedPre"}, {
    callback = function()
        local new_cwd = vim.fn.getcwd()
        if new_cwd ~= last_cwd then
            last_cwd = new_cwd
            neo_tree_opened = false
            vim.defer_fn(function()
                open_neo_tree()
                neo_tree_opened = true
            end, 50)
        end
    end
})

vim.api.nvim_create_autocmd({"BufEnter", "BufWinEnter", "BufReadPost"}, {
    callback = function(args)
        local ft = vim.bo[args.buf].filetype
        local bufname = vim.api.nvim_buf_get_name(args.buf)

        if ft == "alpha" then
            alpha_visible = true
            neo_tree_opened = false
            return
        end

        if ft == "neo-tree" or ft == "" or bufname == "" then
            return
        end

        if (alpha_visible or not neo_tree_opened) and ft ~= "alpha" then
            alpha_visible = false
            vim.defer_fn(function()
                if not neo_tree_opened then
                    open_neo_tree()
                    neo_tree_opened = true
                end
            end, 150)
        end
    end
})

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function(data)
        local is_dir = vim.fn.isdirectory(data.file) == 1
        if is_dir then
            vim.cmd.cd(data.file)
            vim.schedule(function()
                open_neo_tree()
                neo_tree_opened = true
            end)
        end
    end
})

vim.api.nvim_create_user_command("NeoTreeOpen", function()
    open_neo_tree()
    neo_tree_opened = true
end, {
    desc = "Open Neo-tree and close alpha"
})
