return {
    {
        "folke/snacks.nvim",
        opts = {
            -- Snacks otherwise shows its dashboard alongside a directory explorer.
            dashboard = { enabled = vim.fn.argc(-1) == 0 },
            picker = {
                sources = {
                    explorer = {
                        title = "EXPLORER",
                        layout = {
                            hidden = { "input" },
                            layout = { width = 32, min_width = 24 },
                        },
                        win = { list = { keys = { ["/"] = "toggle_input" } } },
                    },
                },
                layouts = {
                    vscode = {
                        preview = false,
                        layout = {
                            box = "vertical",
                            row = 1,
                            width = 0.6,
                            min_width = 40,
                            height = 0.45,
                            border = "single",
                            title = "{title}",
                            { win = "input", height = 1, border = "bottom" },
                            { win = "list", border = "none" },
                        },
                    },
                },
            },
        },
    },
    {
        "akinsho/bufferline.nvim",
        opts = {
            options = {
                separator_style = "thin",
                always_show_bufferline = true,
                show_buffer_close_icons = true,
                show_close_icon = false,
                custom_areas = { right = function() return require("config.toolbar").render() end },
                offsets = {
                    {
                        filetype = "snacks_layout_box",
                        text = "EXPLORER",
                        text_align = "left",
                        separator = true,
                    },
                },
            },
        },
    },
    {
        "nvim-lualine/lualine.nvim",
        opts = function(_, opts)
            opts.options.disabled_filetypes.winbar = {
                "workspace_empty", "snacks_dashboard", "snacks_picker_list", "snacks_layout_box",
            }
            opts.options.component_separators = ""
            opts.options.section_separators = ""
            opts.sections.lualine_y = { "encoding", "fileformat", "filetype" }
            opts.sections.lualine_z = { "location" }
            opts.winbar = {
                lualine_c = { { "filename", path = 1, symbols = { modified = "●", readonly = "" } } },
            }
            opts.inactive_winbar = opts.winbar
        end,
    },
}
