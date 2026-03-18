require'nvim-treesitter.configs'.setup {
    ensure_installed = {
        "bash",
        "dockerfile",
        "git_rebase",
        "gitattributes",
        "gitignore",
        "javascript",
        "json",
        "lua",
        "python",
        "rust",
        "sql",
        "ssh_config",
        "tsx",
        "typescript",
        "vim",
        "yaml",
    },
    highlight = {
        enable = true,
    },
}

vim.opt.foldlevelstart = 50
-- Open folds by default
local fold_group = vim.api.nvim_create_augroup("OpenAllFolds", { clear = true })
vim.api.nvim_create_autocmd({ "BufReadPost", "FileReadPost" }, {
  pattern = "*",
  callback = function()
      vim.schedule(function()
        vim.opt.foldmethod = "expr"
        vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.cmd("normal! zR")
      end)
  end,
  group = fold_group,
})
