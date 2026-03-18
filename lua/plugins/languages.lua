local IS_NIXOS = os.getenv('NIX_NEOVIM') == '1'

return {
    {
        'neovim/nvim-lspconfig',
        dependencies = {
            {
                'hrsh7th/nvim-cmp',
                'hrsh7th/cmp-nvim-lsp',
                'hrsh7th/cmp-buffer',
                'hrsh7th/cmp-path',
                'hrsh7th/cmp-cmdline',
                'L3MON4D3/LuaSnip',
                'windwp/nvim-autopairs',
            },
        },
        init = function()
            local cmp = require'cmp'
            local luasnip = require'luasnip'
            cmp.setup{
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-c>'] = cmp.mapping.abort(),
                    ['<Esc>'] = cmp.mapping.abort(),
                    ['<C-j>'] = cmp.mapping.scroll_docs(4),
                    ['<C-k>'] = cmp.mapping.scroll_docs(-4),
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                    ['<C-Space>'] = cmp.mapping.complete(),
                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.locally_jumpable(1) then
                            luasnip.jump(1)
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),
                    ['<S-Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.locally_jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),
                }),
                sources = cmp.config.sources({
                    { name = 'nvim_lsp' },
                    { name = 'luasnip' },
                }, {
                    { name = 'buffer' },
                }),
                enabled = function()
                    local disabled = false
                    disabled = disabled or (vim.api.nvim_get_option_value('buftype', { buf = 0 }) == 'prompt')
                    disabled = disabled or (vim.fn.reg_recording() ~= '')
                    disabled = disabled or (vim.fn.reg_executing() ~= '')
                    disabled = disabled or require'cmp.config.context'.in_treesitter_capture'comment'
                    return not disabled
                end,
            }
            vim.fn.sign_define('LspDiagnosticsSignWarning', { text = '⚠️' })
            vim.diagnostic.config{
                float = {
                    focusable = false,
                    style = 'minimal',
                    border = 'rounded',
                    source = 'always',
                    header = '',
                    prefix = '',
                }
            }
        end
    },
    {
        'mason-org/mason.nvim',
        enabled = not IS_NIXOS,
        opts = {},
    },
    {
        'mason-org/mason-lspconfig.nvim',
        enabled = not IS_NIXOS,
        opts = {
            ensure_installed = {
                'basedpyright',
                'clangd',
                'docker_compose_language_service',
                'lua_ls',
                'tailwindcss',
                'ts_ls',
                'yamlls',
            },
        },
    },
    {
        'someone-stole-my-name/yaml-companion.nvim',
        dependencies = {
            'neovim/nvim-lspconfig',
            'nvim-lua/plenary.nvim',
            'nvim-telescope/telescope.nvim',
        },
        config = function()
            require'telescope'.load_extension'yaml_schema'
        end,
        schemas = {
            {
                name = 'Kubernetes 1.33.2',
                uri = 'https://raw.githubusercontent.com/yanh/kubernetes-json-schema/master/v1.33.2-standalone-strict/all.json',
            },
        },
    },
    { 'mfussenegger/nvim-jdtls' },
}
