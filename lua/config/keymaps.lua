-- VSCode 风格快捷键

-- 取消 LazyVim 默认：Ctrl+/ 打开终端
vim.keymap.del({ "n", "t" }, "<C-/>")
vim.keymap.del({ "n", "t" }, "<C-_>")

-- 终端：Ctrl+Shift+`
local function toggle_terminal()
  Snacks.terminal.focus(nil, { cwd = LazyVim.root() })
end
vim.keymap.set({ "n", "t" }, "<C-S-`>", toggle_terminal, { desc = "终端" })

-- 注释：Ctrl+/（部分终端会把 Ctrl+/ 编码为 Ctrl+_，两个都绑）
local function toggle_comment()
  require("Comment.api").toggle.linewise.current()
end
local function toggle_comment_visual()
  require("Comment.api").toggle.linewise(vim.fn.visualmode())
end

vim.keymap.set("n", "<C-/>", toggle_comment, { desc = "切换注释" })
vim.keymap.set("n", "<C-_>", toggle_comment, { desc = "切换注释" })
vim.keymap.set("x", "<C-/>", toggle_comment_visual, { desc = "切换注释" })
vim.keymap.set("x", "<C-_>", toggle_comment_visual, { desc = "切换注释" })
