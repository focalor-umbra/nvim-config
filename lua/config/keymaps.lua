vim.keymap.set("n", "<D-P>", "<cmd>Telescope commands<cr>", {
    desc = "Command Palette"
})
vim.keymap.set("n", "<leader>P", "<cmd>Telescope commands<cr>", {
    desc = "Command Palette"
})

vim.keymap.set("n", "<leader>fp", function()
    require("telescope").extensions.projects.projects({
        attach_mappings = function(_, map)
            local actions = require("telescope.actions")
            local action_state = require("telescope.actions.state")

            map("i", "<CR>", function(prompt_bufnr)
                actions.select_default(prompt_bufnr)
                vim.defer_fn(function()
                    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                        if vim.bo[buf].filetype == "alpha" then
                            vim.api.nvim_buf_delete(buf, {
                                force = true
                            })
                        end
                    end

                    local ok, neo_tree = pcall(require, "neo-tree.command")
                    if ok then
                        neo_tree.execute({
                            action = "show",
                            dir = vim.fn.getcwd()
                        })
                    end
                end, 100)
            end)

            return true
        end
    })
end, {
    desc = "Projects (with Neo-tree)"
})
