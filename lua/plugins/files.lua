return {
    { 'mong8se/actually.nvim' },
    { 'mateuszwieloch/automkdir.nvim' },
    {
        'nvim-neo-tree/neo-tree.nvim',
        branch = 'v3.x',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons',
            'MunifTanjim/nui.nvim',
        },
        lazy = false,
        opts = {
            filesystem = {
                follow_current_file = { enabled = true },
            },
            sources = {
                'filesystem',
            },
        }
    },
    {
        'ahmedkhalf/project.nvim',
        config = function()
            require'project_nvim'.setup{
                sync_root_with_cwd = true,
                respect_buf_cwd = true,
                update_focused_file = {
                    enable = true,
                    update_root = true,
                },
            }
        end
    },
}
