return {
    {
        'nvim-telescope/telescope.nvim',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'nvim-telescope/telescope-fzf-native.nvim',
        },
        opts = {
            defaults = {
                layout_config = {
                    width = 0.9,
                    preview_cutoff = 128,
                }
            }
        }
    },
    {
        'stevearc/overseer.nvim',
        config = function ()
            require'overseer'.setup()
        end
    },
    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        branch = 'main',
    },
    {
        'folke/trouble.nvim',
        opts = {},
        cmd = 'Trouble',
    },
    {
        'linux-cultist/venv-selector.nvim',
        opts = {
            auto_refresh = true,
            stay_on_this_version = true,
            parents = 1,
            search = {
                cwd = {
                    command = "fd '/bin/python$' $CWD --full-path -E /proc -I -a -L",
                },
            },
        },
        dependencies = { 'mfussenegger/nvim-dap-python' },
        event = 'VeryLazy',
    },
    {
        'mfussenegger/nvim-dap',
        config = function()
            vim.fn.sign_define('DapBreakpoint', { text = '🛑' })
        end,
    },
    { 'tpope/vim-sleuth' },
    {
        'nvim-neotest/neotest',
        dependencies = {
            'nvim-neotest/nvim-nio',
            'nvim-lua/plenary.nvim',
            'antoinemadec/FixCursorHold.nvim',
            'nvim-treesitter/nvim-treesitter',
        },
        config = function()
            require'neotest'.setup{
                consumers = {
                    overseer = require'neotest.consumers.overseer',
                },
            }
        end,
    },
    { 'Bekaboo/dropbar.nvim' },
}
