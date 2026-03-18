local function get_edgy_group_icons(position)
  local result = {}
  local statusline = require'edgy-group.stl'.get_statusline(position)
  vim.iter(statusline):each(function(item)
    table.insert(result, { text = item })
  end)
  return result
end

local function open_dapui()
    vim.schedule(function()
        require'dapui'.open()
    end)
end

return {
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        event = 'VeryLazy',
        opts = {
            options = {
                icons_enabled = true,
                theme = require'colours'.lualinetheme,
            },
            sections = {
                lualine_b = {
                    'branch',
                    'diff'
                },
                lualine_c = {
                    {
                        'filename',
                        icon = '',
                    },
                    {
                        '%=',
                        separator = '',
                    },
                    {
                        function()
                            local statusline = require'edgy-group.stl'.get_statusline'bottom'
                            return table.concat(statusline)
                        end,
                    },
                },
                lualine_x = {
                    {
                        'encoding',
                    },
                    'fileformat',
                    'filetype',
                },
                lualine_y = {
                    'diagnostics'
                },
            },
        }
    },
    {
        'akinsho/bufferline.nvim',
        version = '*',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
        },
        opts = {
            options = {
                themable = true,
                tab_size = 0,
                indicator = {
                    icon = '',
                    style = 'icon',
                },
                separator_style = { '|', '|' },
                hover = {
                    enabled = true,
                    delay = 0,
                    reveal = { 'close' },
                },
                custom_areas = {
                    right = function() return get_edgy_group_icons'right' end,
                }
            },
        },
    },
    {
        'rcarriga/nvim-dap-ui',
        dependencies = {'mfussenegger/nvim-dap', 'nvim-neotest/nvim-nio'},
        opts = {},
    },
    {
        'folke/which-key.nvim',
        event = 'VeryLazy',
        opts = {
            preset = 'classic',
        },
    },
    {
        'folke/edgy.nvim',
        event = 'VeryLazy',
        opts = {
            right = {
                {
                    ft = 'neo-tree',
                    title = 'Files',
                    filter = function(buf)
                        return vim.b[buf].neo_tree_source == 'filesystem'
                    end,
                    open = 'Neotree filesystem',
                },
                {
                    ft = 'neotest-summary',
                    title = 'Tests',
                    open = 'Neotest summary open',
                },
                {
                    ft = 'trouble',
                    title = 'Symbols',
                    filter = function(_, win)
                        return vim.w[win].trouble
                            and vim.w[win].trouble.mode == 'symbols'
                    end,
                    open = 'Trouble symbols open'
                },
                {
                    ft = 'dapui_scopes',
                    title = 'Variable Scopes',
                    open = open_dapui,
                },
                {
                    ft = 'dapui_breakpoints',
                    title = 'Breakpoints',
                    open = open_dapui,
                },
                {
                    ft = 'dapui_stacks',
                    title = 'Threads and Stack Frames',
                    open = open_dapui,
                },
                {
                    ft = 'dapui_watches',
                    title = 'Watch Expressions',
                    open = open_dapui,
                },
            },
            bottom = {
                {
                    ft = 'OverseerList',
                    title = 'Tasks',
                    size = { width = .25 },
                    open = 'OverseerOpen',
                },
                {
                    ft = '',
                    title = 'Task Output',
                    filter = function(buf)
                        return type(vim.b[buf].overseer_task) == 'number'
                    end,
                },
                {
                    ft = 'snacks_terminal',
                    title = 'Terminal',
                    filter = function(_, win)
                        return vim.w[win].snacks_win
                            and vim.w[win].snacks_win.relative == "editor"
                            and not vim.w[win].trouble_preview
                    end,
                    open = function() require'snacks'.terminal.toggle(nil, { auto_insert = false }) end,
                },
                {
                    ft = 'trouble',
                    title = 'Diagnostics',
                    filter = function(_, win)
                        return vim.w[win].trouble
                            and vim.w[win].trouble.mode == 'diagnostics'
                    end,
                    open = 'Trouble diagnostics open filter.buf=0'
                },
                {
                    ft = 'trouble',
                    title = 'Quickfix',
                    filter = function(_, win)
                        return vim.w[win].trouble
                            and vim.w[win].trouble.mode == 'qflist'
                            and vim.w[win].trouble.mode == 'quickfix'
                    end,
                    open = 'Trouble quickfix open'
                },
                {
                    ft = 'neotest-output-panel',
                    title = 'Tests Panel',
                    open = 'Neotest output-panel open',
                },
                {
                    ft = 'dap-repl',
                    title = 'Debug REPL',
                    open = open_dapui,
                },
                {
                    ft = 'dapui_console',
                    title = 'Debug Console',
                    open = open_dapui,
                },
            },
            options = {
                right = { size = 50 },
                bottom = { size = 15 },
            },
            animate = {
                on_end = function ()
                    vim.g.minianimate_disable = true
                end
            },
            wo = {
                winhighlight = 'WinBar:EdgyWinBar,WinBarNC:EdgyWinBarNC',
            },
            exit_when_last = true,
        },
    },
    {
        'lucobellic/edgy-group.nvim',
        dependencies = {'folke/edgy.nvim'},
        event = 'VeryLazy',
        opts = {
            groups = {
                right = {
                    {
                        icon = '🗃️',
                        titles = { 'Files' },
                        pick_key = 'k',
                    },
                    {
                        icon = '🧪',
                        titles = { 'Tests' },
                        pick_key = 't'
                    },
                    {
                        icon = '',
                        titles = { 'Variable Scopes', 'Breakpoints', 'Threads and Stack Frames', 'Watch Expressions' },
                        pick_key = 'd',
                    },
                },
                bottom = {
                    {
                        icon = '',
                        titles = { 'Tasks', 'Task Output', },
                        pick_key = 'o',
                    },
                    {
                        icon = '',
                        titles = { 'Terminal' },
                        pick_key = 's',
                    },
                    {
                        icon = '',
                        titles = { 'Diagnostics', 'Quickfix' },
                        pick_key = 'x'
                    },
                    -- { icon = '', titles = { 'trouble-lsp-references', 'trouble-lsp-definitions' }, pick_key = 'r' },
                    -- { icon = '', titles = { 'trouble-lsp-references', 'trouble-in-out', 'trouble-lsp' }, pick_key = 'l' },
                    {
                        icon = '󰙨',
                        titles = { 'Tests Panel' },
                        pick_key = 't',
                    },
                    {
                        icon = '',
                        titles = { 'Debug REPL', 'Debug Console' },
                        pick_key = 'd',
                    },
                },
            },
            statusline = {
                clickable = true,
                colored = true,
                colors = {
                    active = 'Identifier',
                    inactive = 'Directory',
                    pick_active = 'FlashLabel',
                    pick_inactive = 'FlashLabel',
                    separator_active = 'StatusLine',
                    separator_inactive = 'StatusLine',
                },
                ---@param key string
                pick_function = function(key)
                    vim.notify(key)
                end,
            },
            toggle = true,
        },
    },
    {
        'lewis6991/satellite.nvim',
        opts = {
            winblend = 0,
            excluded_filetypes = {
                'neo-tree',
                'snacks_terminal',
                'dapui_scopes',
                'dapui_breakpoints',
                'dapui_stacks',
                'dapui_watches',
                'dapui_console',
                'dapui_hover',
                'OverseerList',
            },
        },
    },
    {
        'nvim-zh/colorful-winsep.nvim',
        event = { 'WinEnter' },
        opts = {
            hi = {
                link = 'DiagnosticInfo',
            },
            symbols = { '─', '│', '╭', '╮', '╰', '╯' },
        },
    },
}
