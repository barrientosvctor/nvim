return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufEnter" },
    cmd = { "TSInstall", "TSpdate" },
    main = "nvim-treesitter",
    opts = {
        highlight = { enable = true },
        indent = { enable = true },
    },
    config = function(_, opts)
      local treesitter = require "nvim-treesitter"
      treesitter.setup(opts)
      treesitter.install({ "vimdoc", "markdown" })

      -- vim.api.nvim_create_autocmd("FileType", {
      --     group = vim.api.nvim_create_augroup("TreesitterAutoInstall", { clear = true }),
      --     callback = function(args)
      --         local ft = vim.bo[args.buf].filetype
      --         local lang = vim.treesitter.language.get_lang(ft)
      --
      --         if not lang then
      --             return
      --         end
      --
      --         -- Skip unsupported languages.
      --         if not vim.list_contains(treesitter.get_available(), lang) then
      --             return
      --         end
      --
      --         local function start()
      --             -- Load the parser (returns false if unavailable).
      --             if vim.treesitter.language.add(lang) then
      --                 vim.treesitter.start(args.buf, lang)
      --
      --                 -- indentation, provided by nvim-treesitter
      --                 vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      --
      --                 -- folds, provided by Neovim
      --                 -- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      --                 -- vim.wo[0][0].foldmethod = 'expr'
      --             end
      --         end
      --
      --         if vim.list_contains(treesitter.get_installed(), lang) then
      --             start()
      --             return
      --         end
      --
      --         vim.notify(("Installing Tree-sitter parser for %s…"):format(lang))
      --
      --         treesitter.install(lang):await(function(err)
      --             if err then
      --                 vim.schedule(function()
      --                     vim.notify(
      --                         ("Failed to install parser for %s:\n%s"):format(lang, err),
      --                         vim.log.levels.ERROR
      --                     )
      --                 end)
      --                 return
      --             end
      --
      --             vim.schedule(function()
      --                 -- Buffer may have been closed while installation was running.
      --                 if vim.api.nvim_buf_is_valid(args.buf) then
      --                     start()
      --                 end
      --             end)
      --         end)
      --     end,
      -- })
    end,
}
