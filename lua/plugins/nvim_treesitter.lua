-- Provides advanced syntax highlighting, indentation, and code-aware features via nvim-treesitter (like incremental selection, folding, etc.)
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,          -- main does not support lazy-loading
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    ts.setup()           -- optional; defaults are fine

    -- replaces ensure_installed
    local langs = { "lua", "vim", "vimdoc", "python", "c", "cpp", "bash", "markdown", "json", "yaml" }
    ts.install(langs)

    -- replaces highlight = { enable = true } and indent = { enable = true }
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
