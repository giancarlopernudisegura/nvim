return {
    {
        'folke/snacks.nvim',
          lazy = false,
        opts = {
            dashboard = {
                enabled = true,
                    sections = {
                        { section = 'header' },
                        { section = 'keys', gap = 1, padding = 1 },
                        { pane = 2, icon = ' ', title = 'Recent Files', section = 'recent_files', indent = 2, padding = 1 },
                        { pane = 2, icon = ' ', title = 'Projects', section = 'projects', indent = 2, padding = 1 },
                        {
                            pane = 2,
                            icon = ' ',
                            title = 'Git Status',
                            section = 'terminal',
                            enabled = function()
                                return require'snacks'.git.get_root() ~= nil
                            end,
                            cmd = 'git status --short --branch --renames',
                            height = 5,
                            padding = 1,
                            ttl = 5 * 60,
                            indent = 3,
                        },
                        { section = 'startup' },
                  },
            },
            indent = {
                enabled = true,
                indent = {
                    priority = 1,
                    hl = {
                        "SnacksIndent1",
                        "SnacksIndent2",
                        "SnacksIndent3",
                        "SnacksIndent4",
                        "SnacksIndent5",
                        "SnacksIndent6",
                        "SnacksIndent7",
                        "SnacksIndent8",
                    },
                },
            },
            input = {
                enabled = true,
                icon = ' ',
                icon_hl = 'SnacksInputIcon',
                icon_pos = 'left',
                prompt_pos = 'title',
                win = { style = 'input' },
                expand = true,
            },
            notifier = {
                enabled = true,
                timeout = 10000,
            },
            picker = { enabled = true },
            quickfile = { enabled = true },
            lazygit = {
                enabled = true,
                win = {
                    bo = {
                        filetype = 'lazygit',
                    },
                    backdrop = false,
                },
            },
            gitbrowse = { enabled = true },
            bufdelete = { enabled = true },
            scroll = { enabled = true },
            statuscolumn = {
                enabled = true,
                left = { 'mark', 'sign' }, -- priority of signs on the left (high to low)
                right = { 'fold', 'git' }, -- priority of signs on the right (high to low)
                folds = {
                    open = true,
                    git_hl = true,
                },
                git = {
                    patterns = { 'GitSign', 'MiniDiffSign' },
                },
            },
            terminal = { enabled = true },
        },
    },
    { 'nvim-lua/plenary.nvim' },
    { 'tpope/vim-obsession' },
    {
        'olimorris/persisted.nvim',
        event = 'BufReadPre',
        opts = {
            autoload = false,
            sessionoptions = 'buffers,curdir,globals,tabpages,winpos,winsize',
        }
    },
    {
        'Aliqyan-21/wit.nvim',
        opts = {
            engine = 'duckduckgo',
        },
    },
}
