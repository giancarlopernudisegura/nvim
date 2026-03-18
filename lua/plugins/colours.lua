return {
    {
        'Mofiqul/dracula.nvim',
        opts = {
            italic_comment = true,
            transarent_bg = true,
        },
        init = function()
            vim.cmd[[colorscheme dracula]]
        end,
    },
    {
        'xiyaowong/transparent.nvim',
        lazy = false,
        config = function()
            vim.iter({'NeoTree', 'WinBar', 'BufferLine', 'TabLine', 'Trouble'}):each(require'transparent'.clear_prefix)
        end,
    },
}
