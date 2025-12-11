return {
  {
    "folke/tokyonight.nvim",
    -- 确保 lazy=false 以便直接加载
    lazy = false,
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  {
    "linux-cultist/venv-selector.nvim",
    cmd = "VenvSelect",
    opts = {
      settings = {
        notify_user_on_venv_activation = true,
        search = {
          uv_envs = {
            command = "fd -I -H -p 'bin/python$' --max-depth 5 " .. vim.fn.expand("~") .. "/workspace",
          },
        },
      },
    },
    --  Call config for Python files and load the cached venv automatically
    ft = "python",
    keys = { { "<leader>cv", "<cmd>:VenvSelect<cr>", desc = "Select VirtualEnv", ft = "python" } },
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      -- 定义一个获取 Python 环境的函数
      local function python_env()
        local venv = vim.env.VIRTUAL_ENV
        if not venv then
          return ""
        end

        -- 获取 venv 的文件夹名称
        local venv_name = vim.fn.fnamemodify(venv, ":t")

        -- 如果是标准的 .venv，显示它的父目录名以免搞混
        if venv_name == ".venv" then
          local project_name = vim.fn.fnamemodify(venv, ":h:t")
          return string.format(" %s (.venv)", project_name)
        end

        -- 如果是自定义名字，直接显示
        return string.format(" %s", venv_name)
      end

      -- 将这个组件插入到 lualine_x 部分的最左边
      table.insert(opts.sections.lualine_x, 1, {
        python_env,
        color = { fg = "#9ece6a" }, -- 设置颜色 (绿色)
        cond = function()
          return vim.env.VIRTUAL_ENV ~= nil
        end, -- 只有在有环境时才显示
      })
    end,
  },

  -- 禁用mini.indentscope和indent-blankline.nvin
  {
    "nvim-mini/mini.indentscope",
    enabled = false,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    enabled = false,
  },

  {
    "folke/snacks.nvim",
    opts = {
      indent = { enabled = false },
      scope = { enabled = false },
    },
  },

  -- 安装并配置 hlchunk.nvim
  {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("hlchunk").setup({
        chunk = {
          enable = true,
          -- 关键配置：定义圆角字符
          chars = {
            horizontal_line = "─",
            vertical_line = "│",
            left_top = "╭",
            left_bottom = "╰",
            right_arrow = ">",
          },
          style = "#806d9c", -- 你可以改颜色，比如 "#ff00ff"
        },
        indent = {
          enable = true, -- 如果你只想要当前作用域高亮，把这个关了
        },
        line_num = {
          enable = false,
        },
      })
    end,
  },
}
