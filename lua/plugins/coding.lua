return {
  {
    "L3MON4D3/LuaSnip",
    -- 不要直接用 config = function() ... end 覆盖，这样会丢失 LazyVim 的默认设置
    -- 我们使用 config 来扩展它
    config = function(_, opts)
      -- 1. 先运行 LuaSnip 的标准 setup (保留 LazyVim 的默认行为)
      require("luasnip").setup(opts)

      -- 2. 加载 friendly-snippets (标准库)
      require("luasnip.loaders.from_vscode").lazy_load()

      -- 3. 加载你的自定义 snippets (关键修复：使用绝对路径)
      require("luasnip.loaders.from_vscode").lazy_load({
        paths = { vim.fn.stdpath("config") .. "/snippets" },
      })
    end,
  },
}
