-- author: Giancarlo Pernudi Segura
-- see https://giancarlopernudi.com
--        _
--       (_)
-- __   ___ _ __ ____
-- \ \ / / | '_ ` _  \
--  \ V /| | | | | | |
--   \_/ |_|_| |_| |_|


require'options'
require'plugins'
require'lsp'
require'keymap'
require'treesitter'
require'colours'.setup_extra_colours()

-- Manual file associations
vim.api.nvim_create_autocmd({'BufNewFile', 'BufRead'}, {
  pattern = {'docker-compose.yaml', 'docker-compose.yml'},
  command = 'set filetype=yaml.docker-compose',
})
