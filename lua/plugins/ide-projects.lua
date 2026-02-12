-- IDE-like Projects Setup: nvim-tree, project.nvim, telescope
return { -- File tree
{
    "nvim-tree/nvim-tree.lua",
    dependencies = {"nvim-tree/nvim-web-devicons"},
    config = function()
        require("nvim-tree").setup {
            view = {
                width = 35
            },
            renderer = {
                group_empty = true
            },
            update_focused_file = {
                enable = true
            },
            filters = {
                dotfiles = false
            },
            actions = {
                open_file = {
                    quit_on_open = false
                }
            }
        }
        local function open_nvim_tree(data)
            local directory = vim.fn.isdirectory(data.file) == 1
            if directory then
                vim.cmd.cd(data.file)
                require("nvim-tree.api").tree.open()
            end
        end
        vim.api.nvim_create_autocmd({"VimEnter"}, {
            callback = open_nvim_tree
        })
        vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", {
            desc = "Toggle File Tree"
        })
    end
}, -- Project management
{
    "ahmedkhalf/project.nvim",
    config = function()
        require("project_nvim").setup {
            detection_methods = {"pattern"},
            patterns = {".git", "Makefile", "package.json", "pyproject.toml"}
        }
        require("telescope").load_extension("projects")
    end
}, {
    "nvim-telescope/telescope.nvim",
    dependencies = {"nvim-lua/plenary.nvim"},
    config = function()
        require("telescope").setup {}
        vim.keymap.set("n", "<leader>p", require("telescope").extensions.projects.projects, {
            desc = "Projects"
        })
    end
}}
