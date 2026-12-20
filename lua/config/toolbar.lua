local M = {}

function M.codex()
    if vim.fn.executable("codex") ~= 1 then
        vim.notify("Codex CLI is not available on PATH", vim.log.levels.WARN)
        return
    end
    vim.system({ "codex", "app", LazyVim.root() }, { text = true }, function(result)
        if result.code ~= 0 then
            vim.schedule(function()
                vim.notify(result.stderr or "Could not open Codex", vim.log.levels.ERROR)
            end)
        end
    end)
end

function M.commands()
    Snacks.picker.commands({ title = "Command Palette", layout = { preset = "vscode" } })
end

function M.files()
    Snacks.picker.files({ cwd = LazyVim.root(), title = "Quick Open", layout = { preset = "vscode" } })
end

local actions = {
    { icon = "", run = function() vim.cmd.BufferLineCyclePrev() end },
    { icon = "", run = function() vim.cmd.BufferLineCycleNext() end },
    { icon = "", run = function() Snacks.explorer() end },
    { icon = "", run = M.files },
    { icon = "", run = function() Snacks.picker.grep() end },
    { icon = "", run = M.commands },
    { icon = "", run = function() vim.cmd.vsplit() end },
    { icon = "󰭹 Codex", run = M.codex },
}

function M.click(id, _, button)
    if button ~= "l" or not actions[id] then
        return
    end
    -- Tabline callbacks run under textlock; perform window changes afterwards.
    vim.schedule(actions[id].run)
end

function M.render()
    local items = {}
    for id, action in ipairs(actions) do
        -- Preserve tab space in narrow terminal windows.
        if vim.o.columns >= 100 or id == 1 or id == 2 or id == 6 or id == 8 then
            items[#items + 1] = {
                text = ("%%%d@v:lua.WorkspaceToolbar.click@ %s %%T"):format(id, action.icon),
                link = id == 8 and "Special" or "Comment",
            }
        end
    end
    return items
end

_G.WorkspaceToolbar = M
return M
