local M = {}

function M.setup_extra_colours()
    vim.api.nvim_create_autocmd('User', {
        pattern = 'VeryLazy',
        callback = function()
            vim.api.nvim_set_hl(0, 'BufferLineSeparator', { link = 'Comment' })
        end,
        once = true,
    })
end

M.colors = {
    gray       = '#44475a',
    lightgray  = '#5f6a8e',
    orange     = '#ffb86c',
    purple     = '#bd93f9',
    red        = '#ff5555',
    yellow     = '#f1fa8c',
    green      = '#50fa7b',
    white      = '#f8f8f2',
    black      = '#282a36',
}

M.lualinetheme = {
    normal = {
        a = { bg = M.colors.purple, fg = M.colors.black, gui = 'bold' },
        b = { bg = M.colors.lightgray, fg = M.colors.white },
        c = { link = 'Normal' },
        x = { link = 'Normal' },
    },
    insert = {
        a = { bg = M.colors.green, fg = M.colors.black, gui = 'bold' },
        b = { bg = M.colors.lightgray, fg = M.colors.white },
        c = { link = 'Normal' },
        x = { link = 'Normal' },
    },
    visual = {
        a = { bg = M.colors.yellow, fg = M.colors.black, gui = 'bold' },
        b = { bg = M.colors.lightgray, fg = M.colors.white },
        c = { link = 'Normal' },
        x = { link = 'Normal' },
    },
    replace = {
        a = { bg = M.colors.red, fg = M.colors.black, gui = 'bold' },
        b = { bg = M.colors.lightgray, fg = M.colors.white },
        c = { link = 'Normal' },
        x = { link = 'Normal' },
    },
    command = {
        a = { bg = M.colors.orange, fg = M.colors.black, gui = 'bold' },
        b = { bg = M.colors.lightgray, fg = M.colors.white },
        c = { link = 'Normal' },
        x = { link = 'Normal' },
    },
    inactive = {
        a = { bg = M.colors.gray, fg = M.colors.white, gui = 'bold' },
        b = { bg = M.colors.lightgray, fg = M.colors.white },
        c = { link = 'Normal' },
        x = { link = 'Normal' },
    },
}

return M
