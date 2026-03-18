local wk = require'which-key'
local snacks = require'snacks'

local function open_edgy_group_func(key)
    return function()
        local edgy_group = require'edgy-group'
        -- if vim.iter(vim.g.multi_position_edgy_keys):find(key) then
        --     vim.g.in_multi_edgy_mode = true
        -- else
        --     vim.iter(vim.g.multi_position_edgy_keys)
        --         :map(edgy_group.get_groups_by_key)
        --         :each(function(edgy_group_indexed)
        --         end)
        --     vim.g.in_multi_edgy_mode = false
        -- end
        vim.schedule(function()
            edgy_group.open_groups_by_key(key)
        end)
    end
end

vim.g.mapleader = ' '
-- vim.g.in_multi_edgy_mode = false
-- vim.g.multi_position_edgy_keys = { 't', 'd' }

vim.keymap.set('', '<Leader>q', '<cmd>qa', { noremap = true })
vim.keymap.set('v', '<', '<gv', { noremap = true })
vim.keymap.set('v', '>', '>gv', { noremap = true })
vim.keymap.set('n', '<Esc><Esc>', '<cmd>w<CR>')
vim.keymap.set('n', '<Leader><Leader>', '<cmd>Telescope find_files<CR>', { desc = 'Fuzzy find files' })
vim.keymap.set('n', '<Leader>f', '<cmd>Telescope live_grep<CR>')
vim.keymap.set('n', '<C-Space>', '<cmd>Telescope<CR>')
vim.keymap.set('v', '<C-/>', 'gc', { remap = true })
vim.keymap.set('n', '<C-/>', 'gcc', { remap = true })
vim.keymap.set({ 'n', 't' }, '<C-,>', open_edgy_group_func('s'))
vim.keymap.set('n', '<Leader>q', '<cmd>qa<CR>')
vim.keymap.set('n', '<A-k>', function() vim.diagnostic.open_float({bufnr = 0, scope = "line"}) end, { desc = 'See full diagnostics' })
vim.keymap.set('n', '<Leader>r', vim.lsp.buf.rename, { desc = 'Rename variable' })
vim.keymap.set('v', '<Leader>r', vim.lsp.buf.rename)
vim.keymap.set('n', '<Leader>gr', vim.lsp.buf.references)
vim.keymap.set('n', '<A-p>', '<cmd>BufferLineTogglePin<CR>')
vim.keymap.set('n', '<A-,>', '<cmd>BufferLineCyclePrev<CR>')
vim.keymap.set('n', '<A-.>', '<cmd>BufferLineCycleNext<CR>')
vim.keymap.set('n', '<A-S-,>', '<cmd>BufferLineMovePrev<CR>')
vim.keymap.set('n', '<A-S-.>', '<cmd>BufferLineMoveNext<CR>')
vim.keymap.set('n', '<A-/>', '<cmd>BufferLinePick<CR>')
vim.keymap.set('n', '<A-x>', '<cmd>bdelete<CR>')
vim.keymap.set('n', '<Leader>vs', '<cmd>VenvSelect<CR>', { desc = 'Select python environment' })
vim.keymap.set('n', 'gd', '<cmd>Telescope lsp_definitions<CR>')
vim.keymap.set('n', 'gr', '<cmd>Telescope lsp_references<CR>')
vim.keymap.set('n', '<C-b>', '<cmd>DapToggleBreakpoint<CR>', { desc = 'Toggle breakpoint' })
vim.keymap.set('n', '<Leader>d', open_edgy_group_func('d'), { desc = 'Toggle debugger suite' })
vim.keymap.set('n', '<Leader>D', snacks.dashboard.open)
vim.keymap.set('n', '<Leader>?', function() require'which-key'.show{ global = true } end, { desc = 'See global key bindings' })
vim.keymap.set('n', '<Leader>/', require'edgy-group.stl'.pick)
-- for setting keymappings with associated icon
wk.add({
    { '<Leader>k', open_edgy_group_func('k'), desc = 'Toggle fileviewer', icon = '󰙅' },
    { '<Leader>t', open_edgy_group_func('t'), desc = 'Toggle tests window', icon = '󰙨' },
    { '<Leader>o', open_edgy_group_func('o'), desc = 'Toggle Overseer tasks window', icon = '' },
    { '<Leader>g', snacks.lazygit.open, desc = 'Toggle LazyGit', icon = '', mode = { 'n', 't' } },
})

-- Right-click menu
vim.cmd.aunmenu([[PopUp.How-to\ disable\ mouse]])
vim.cmd.amenu([[PopUp.Toggle\ breakpoint <cmd>DapToggleBreakpoint<CR>]])
vim.cmd.amenu([[PopUp.-2- :]])
vim.cmd.amenu([[PopUp.Rename <cmd>lua vim.lsp.buf.rename()<CR>]])
vim.cmd.amenu([[PopUp.See\ definition <cmd>Telescope lsp_definitions<CR>]])
vim.cmd.amenu([[PopUp.See\ references <cmd>Telescope lsp_references<CR>]])
vim.cmd.amenu([[PopUp.-3- :]])
vim.cmd.amenu([[PopUp.Search\ DuckDuckGo <cmd>WitSearchVisual<CR>]])
vim.cmd.amenu([[PopUp.Open\ Git\ in\ Browser <cmd>lua require'snacks'.gitbrowse.open()<CR>]])
