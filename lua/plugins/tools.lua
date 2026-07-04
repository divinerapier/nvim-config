-- Mason 工具清单：新机器上会自动安装同一套 CLI 工具
-- 注意：Mason 包本身没有 commit 锁，只能保证「装哪些」，不能保证「装哪一版」
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- Lua
        "stylua",
        "shfmt",

        -- Go
        "gopls",
        "goimports",
        "gofumpt",
        "golangci-lint",
        "delve",
        "gomodifytags",
        "impl",

        -- Rust / C++ 调试
        "codelldb",

        -- C/C++
        "clangd",
        "cmakelang",
        "cmakelint",

        -- Markdown / JSON（extras 依赖）
        "markdownlint-cli2",
        "markdown-toc",
      },
    },
  },
}
