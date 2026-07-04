return {
  -- Snacks 终端：终端内用 Ctrl+Shift+` 隐藏（替代默认 Ctrl+/）
  {
    "snacks.nvim",
    opts = function(_, opts)
      opts.terminal = opts.terminal or {}
      opts.terminal.win = opts.terminal.win or {}
      local keys = opts.terminal.win.keys or {}
      keys.hide_slash = nil
      keys.hide_underscore = nil
      keys.hide_terminal = { "<C-S-`>", "hide", desc = "隐藏终端", mode = "t" }
      opts.terminal.win.keys = keys
    end,
  },

  -- 文件树（LazyVim 默认用 Snacks Explorer，这里保留 nvim-tree）
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = "nvim-tree/nvim-web-devicons",
    keys = {
      { "<C-n>", "<cmd>NvimTreeToggle<CR>", desc = "切换文件树" },
    },
    opts = {
      view = { side = "left", width = 30 },
      renderer = { icons = { show = { file = true, folder = true } } },
    },
  },

  -- DAP 面板布局 + VSCode 风格快捷键（dap.core 已提供插件本体）
  {
    "mfussenegger/nvim-dap",
    keys = {
      { "<F5>", "<cmd>dap.continue()<CR>", desc = "启动/继续调试" },
      { "<F9>", "<cmd>dap.toggle_breakpoint()<CR>", desc = "切换断点" },
      { "<F10>", "<cmd>dap.step_over()<CR>", desc = "单步跳过" },
      { "<F11>", "<cmd>dap.step_into()<CR>", desc = "步入函数" },
      { "<F12>", "<cmd>dap.step_out()<CR>", desc = "跳出函数" },
    },
  },
  {
    "rcarriga/nvim-dap-ui",
    keys = {
      { "<leader>db", "<cmd>lua require('dapui').toggle()<CR>", desc = "切换调试面板" },
    },
    opts = {
      layouts = {
        {
          elements = {
            { id = "scopes", size = 0.3 },
            { id = "breakpoints", size = 0.2 },
            { id = "stacks", size = 0.3 },
            { id = "watches", size = 0.2 },
          },
          size = 40,
          position = "right",
        },
        {
          elements = { { id = "console", size = 1 } },
          size = 12,
          position = "bottom",
        },
      },
    },
  },
}
