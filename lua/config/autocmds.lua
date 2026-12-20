-- A directory launch needs an editor window, but its empty placeholder is not a file tab.
if vim.fn.argc(-1) == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
    vim.schedule(function()
        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.api.nvim_buf_get_name(buf) == ""
                and vim.bo[buf].buftype == ""
                and not vim.bo[buf].modified
                and vim.api.nvim_buf_line_count(buf) == 1
                and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == "" then
                vim.bo[buf].buflisted = false
                vim.bo[buf].buftype = "nofile"
                vim.bo[buf].bufhidden = "wipe"
                vim.bo[buf].filetype = "workspace_empty"
            end
        end
    end)
end
