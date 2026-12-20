local palette = function() require("config.toolbar").commands() end
local files = function() require("config.toolbar").files() end

-- F13/F14 are transport keys sent by WezTerm for macOS shortcuts.
for _, key in ipairs({ "<C-M-S-p>", "<F13>" }) do
    vim.keymap.set({ "n", "i", "v", "t" }, key, palette, { desc = "Command Palette" })
end
vim.keymap.set("n", "<leader>P", palette, { desc = "Command Palette" })
for _, key in ipairs({ "<D-p>", "<F14>" }) do
    vim.keymap.set({ "n", "i", "v", "t" }, key, files, { desc = "Quick Open" })
end
vim.keymap.set("n", "<leader>fp", function() Snacks.picker.projects() end, { desc = "Projects" })
vim.keymap.set({ "n", "i", "v" }, "<D-s>", "<cmd>write<cr>", { desc = "Save File" })
vim.keymap.set("n", "<D-b>", function() Snacks.explorer() end, { desc = "Toggle Explorer" })

-- Named editor actions are discoverable from the command palette.
vim.api.nvim_create_user_command("Explorer", function() Snacks.explorer() end, { desc = "View: Explorer" })
vim.api.nvim_create_user_command("SearchInFiles", function() Snacks.picker.grep() end, { desc = "Search: Find in Files" })
vim.api.nvim_create_user_command("CodexChat", function()
    require("config.toolbar").codex()
end, { desc = "Codex: Open Current Project" })
