return {{
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
        close_if_last_window = true,
        popup_border_style = "rounded",
        enable_git_status = true,
        enable_diagnostics = true,
        open_files_do_not_replace_types = {"terminal", "trouble", "qf"},
        window = {
            width = 35,
            mappings = {
                ["<space>"] = "none"
            }
        },
        filesystem = {
            follow_current_file = {
                enabled = true
            },
            hijack_netrw_behavior = "open_current",
            use_libuv_file_watcher = true
        }
    },
    keys = {{
        "<leader>e",
        function()
            require("neo-tree.command").execute({
                toggle = true
            })
        end,
        desc = "Toggle Neo-tree"
    }}
}}

