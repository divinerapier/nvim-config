local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json"

-- 从 lockfile 读取指定插件的 commit（用于固定 bootstrap）
local function lock_commit(name)
  local f = io.open(lockfile, "r")
  if not f then
    return nil
  end
  local data = f:read("*a")
  f:close()
  -- "lazy.nvim": { "branch": "...", "commit": "abc..." }
  local pat = '"' .. name:gsub("%.", "%%.") .. '"%s*:%s*{[^}]*"commit"%s*:%s*"(%x+)"'
  return data:match(pat)
end

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

-- 始终把 lazy.nvim 固定到 lockfile 中的 commit，避免 bootstrap 漂移
local lazy_commit = lock_commit("lazy.nvim")
if lazy_commit then
  local head = vim.fn.system({ "git", "-C", lazypath, "rev-parse", "HEAD" }):gsub("%s+", "")
  if head ~= lazy_commit then
    vim.fn.system({ "git", "-C", lazypath, "fetch", "--depth", "1", "origin", lazy_commit })
    vim.fn.system({ "git", "-C", lazypath, "checkout", "--quiet", lazy_commit })
  end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- 1. LazyVim core（commit 由 lazy-lock.json 锁定）
    { "LazyVim/LazyVim",                              import = "lazyvim.plugins" },

    -- 2. LazyVim extras (must come before your own plugins)
    { import = "lazyvim.plugins.extras.editor.fzf" },
    { import = "lazyvim.plugins.extras.lang.git" },
    { import = "lazyvim.plugins.extras.lang.json" },
    { import = "lazyvim.plugins.extras.lang.markdown" },
    { import = "lazyvim.plugins.extras.lang.toml" },
    { import = "lazyvim.plugins.extras.lang.go" },
    { import = "lazyvim.plugins.extras.lang.rust" },
    { import = "lazyvim.plugins.extras.lang.clangd" },
    { import = "lazyvim.plugins.extras.lang.cmake" },
    { import = "lazyvim.plugins.extras.dap.core" },
    { import = "lazyvim.plugins.extras.test.core" },

    -- 3. Your overrides (loaded last)
    { import = "plugins" },
  },
  defaults = {
    -- 自定义插件默认不懒加载；版本由 lockfile 的 commit 锁定
    lazy = false,
    version = false,
  },
  -- 可复现性：lockfile 是唯一真相源
  lockfile = lockfile,
  install = { colorscheme = { "tokyonight", "habamax" } },
  -- 关闭自动检查更新，避免无意升级导致环境漂移
  -- 需要升级时手动执行 :Lazy update，然后提交新的 lazy-lock.json
  checker = {
    enabled = false,
  },
  change_detection = {
    enabled = true,
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
